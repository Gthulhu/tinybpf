; ModuleID = 'main'
source_filename = "main"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx11.0.0"

%"internal/task.Task" = type { ptr, ptr, i64, %"sync/atomic.noCopy", %"sync/atomic.noCopy", i8, i1, i8, i1, i1, %"sync/atomic.noCopy", ptr, ptr }
%"sync/atomic.noCopy" = type {}
%runtime._string = type { ptr, i64 }
%"internal/futex.Futex" = type { %"sync/atomic.Bool" }
%"sync/atomic.Bool" = type { %"sync/atomic.noCopy", i32 }
%main.bpfMapDef = type { i32, i32, i32, i32, i32 }
%runtime._interface = type { ptr, ptr }
%runtime.deferFrame = type { ptr, ptr, [0 x ptr], ptr, i8, %runtime._interface, ptr }
%"runtime/interrupt.Checkpoint" = type { i64, i64 }
%runtime.rela64 = type { i64, i64, i64 }
%main.connectEvent = type { i32, i32, i16, i8, i8, [4 x i8] }
%main.tpConnectArgs = type { [24 x i8], i64 }
%main.sockaddrIn = type { i16, i16, i32, [8 x i8] }

@"internal/task.mainTask" = internal global %"internal/task.Task" zeroinitializer, align 8, !dbg !0
@runtime.xorshift32State = internal global i32 1, align 4, !dbg !29
@runtime.xorshift64State = internal global i64 1, align 8, !dbg !33
@runtime.heapSize = internal global i64 131072, align 8, !dbg !35
@"reflect/types.type.pkgpath:runtime" = internal unnamed_addr constant [8 x i8] c"runtime\00", align 1
@"reflect/types.type:basic:string" = internal constant { i8, ptr } { i8 81, ptr @"reflect/types.type:pointer:basic:string" }, align 8, !dbg !39
@"reflect/types.type:pointer:basic:string" = internal constant { i8, i16, ptr } { i8 -43, i16 0, ptr @"reflect/types.type:basic:string" }, align 8, !dbg !47
@"runtime$string.20" = internal unnamed_addr constant [11 x i8] c"ASLR Base: ", align 1, !dbg !54
@"runtime$string.21" = internal unnamed_addr constant [9 x i8] c"bad reloc", align 1, !dbg !60
@"runtime$string.22" = internal unnamed_addr constant [18 x i8] c"Sections to load: ", align 1, !dbg !65
@"runtime$string.23" = internal unnamed_addr constant [11 x i8] c"relocating ", align 1, !dbg !70
@"runtime$string.24" = internal unnamed_addr constant [4 x i8] c" to ", align 1, !dbg !72
@"runtime$string.25" = internal unnamed_addr constant [24 x i8] c"unknown section to load:", align 1, !dbg !77
@runtime.main_argv = internal global ptr null, align 8, !dbg !82
@runtime.main_argc = internal global i32 0, align 4, !dbg !85
@"runtime$string.39" = internal unnamed_addr constant [13 x i8] c"fatal error: ", align 1, !dbg !88
@"runtime$string.40" = internal unnamed_addr constant [7 x i8] c"panic: ", align 1, !dbg !94
@"runtime$string.41" = internal unnamed_addr constant [4 x i8] c" at ", align 1, !dbg !99
@"runtime$string.45" = internal unnamed_addr constant [64 x i8] c"runtime error: invalid memory address or nil pointer dereference", align 1, !dbg !101
@"runtime$pack.46" = internal unnamed_addr constant { %runtime._string } { %runtime._string { ptr @"runtime$string.45", i64 64 } }
@"runtime$string.83" = internal unnamed_addr constant [3 x i8] c"nil", align 1, !dbg !106
@runtime.stackTop = internal global i64 0, align 8, !dbg !112
@tinygo_caught_signal = external global i32, align 4
@"runtime$string.87" = internal unnamed_addr constant [64 x i8] c"runtime error: invalid memory address or nil pointer dereference", align 1, !dbg !114
@"runtime$pack.88" = internal unnamed_addr constant { %runtime._string } { %runtime._string { ptr @"runtime$string.87", i64 64 } }
@"runtime$string.89" = internal unnamed_addr constant [37 x i8] c"runtime error: integer divide by zero", align 1, !dbg !116
@"runtime$pack.90" = internal unnamed_addr constant { %runtime._string } { %runtime._string { ptr @"runtime$string.89", i64 37 } }
@"runtime$string.91" = internal unnamed_addr constant [6 x i8] c"signal", align 1, !dbg !121
@"runtime$string.92" = internal unnamed_addr constant [24 x i8] c"panic: runtime error at ", align 1, !dbg !126
@"runtime$string.93" = internal unnamed_addr constant [16 x i8] c": caught signal ", align 1, !dbg !128
@"runtime$string.94" = internal unnamed_addr constant [6 x i8] c"SIGBUS", align 1, !dbg !133
@"runtime$string.95" = internal unnamed_addr constant [6 x i8] c"SIGILL", align 1, !dbg !135
@"runtime$string.96" = internal unnamed_addr constant [7 x i8] c"SIGSEGV", align 1, !dbg !137
@"runtime$string.97" = internal unnamed_addr constant [20 x i8] c"panic: runtime error", align 1, !dbg !139
@runtime.signalFutex = internal global %"internal/futex.Futex" zeroinitializer, align 4, !dbg !144
@runtime.heapMaxSize = internal global i64 0, align 8, !dbg !156
@runtime.heapStart = internal global i64 0, align 8, !dbg !158
@runtime.heapEnd = internal global i64 0, align 8, !dbg !160
@"runtime$string.98" = internal unnamed_addr constant [27 x i8] c"cannot allocate heap memory", align 1, !dbg !162
@runtime.receivedSignals = internal global %"sync/atomic.Bool" zeroinitializer, align 4, !dbg !167
@runtime.mainExited = internal global i1 false, align 1, !dbg !169
@main.events = internal global %main.bpfMapDef { i32 27, i32 0, i32 0, i32 16777216, i32 0 }, align 4, !dbg !172
@"reflect/types.type:named:runtime.plainError" = internal constant { i8, i16, ptr, ptr, ptr, [19 x i8] } { i8 113, i16 2, ptr @"reflect/types.type:pointer:named:runtime.plainError", ptr @"reflect/types.type:basic:string", ptr @"reflect/types.type.pkgpath:runtime", [19 x i8] c"runtime.plainError\00" }, align 8
@"reflect/types.type:pointer:named:runtime.plainError" = internal constant { i8, i16, ptr } { i8 -43, i16 2, ptr @"reflect/types.type:named:runtime.plainError" }, align 8

; Function Attrs: nounwind
define internal i32 @"sync/atomic.SwapUint32"(ptr captures(none) dereferenceable_or_null(4) %addr, i32 %new, ptr %context) unnamed_addr #0 !dbg !1862 {
entry:
    #dbg_value(ptr %addr, !1868, !DIExpression(), !1870)
    #dbg_value(i32 %new, !1869, !DIExpression(), !1870)
  %0 = atomicrmw xchg ptr %addr, i32 %new syncscope("singlethread") seq_cst, align 4, !dbg !1870
  ret i32 %0, !dbg !1870
}

; Function Attrs: nounwind
define internal i32 @"sync/atomic.OrUint32"(ptr captures(none) dereferenceable_or_null(4) %addr, i32 %mask, ptr %context) unnamed_addr #0 !dbg !1871 {
entry:
    #dbg_value(ptr %addr, !1873, !DIExpression(), !1875)
    #dbg_value(i32 %mask, !1874, !DIExpression(), !1875)
  %0 = atomicrmw or ptr %addr, i32 %mask syncscope("singlethread") seq_cst, align 4, !dbg !1875
  ret i32 %0, !dbg !1875
}

; Function Attrs: nounwind
define internal i32 @"(*sync/atomic.Uint32).Or"(ptr dereferenceable_or_null(4) %x, i32 %mask, ptr %context) #0 !dbg !1876 {
entry:
    #dbg_value(ptr %x, !1882, !DIExpression(), !1884)
    #dbg_value(i32 %mask, !1883, !DIExpression(), !1884)
    #dbg_value(ptr %x, !1882, !DIExpression(), !1885)
  %0 = icmp eq ptr %x, null, !dbg !1886
  br i1 %0, label %gep.throw, label %gep.next, !dbg !1886

gep.next:                                         ; preds = %entry
  %1 = getelementptr inbounds %"sync/atomic.Bool", ptr %x, i32 0, i32 1, !dbg !1886
    #dbg_value(i32 %mask, !1883, !DIExpression(), !1887)
  %2 = call i32 @"sync/atomic.OrUint32"(ptr %1, i32 %mask, ptr undef), !dbg !1888
  ret i32 %2, !dbg !1889

gep.throw:                                        ; preds = %entry
  call void @runtime.nilPanic(ptr undef), !dbg !1886
  unreachable, !dbg !1886
}

; Function Attrs: nounwind
define internal i32 @"(*sync/atomic.Uint32).Swap"(ptr dereferenceable_or_null(4) %x, i32 %new, ptr %context) #0 !dbg !1890 {
entry:
    #dbg_value(ptr %x, !1892, !DIExpression(), !1894)
    #dbg_value(i32 %new, !1893, !DIExpression(), !1894)
    #dbg_value(ptr %x, !1892, !DIExpression(), !1895)
  %0 = icmp eq ptr %x, null, !dbg !1896
  br i1 %0, label %gep.throw, label %gep.next, !dbg !1896

gep.next:                                         ; preds = %entry
  %1 = getelementptr inbounds %"sync/atomic.Bool", ptr %x, i32 0, i32 1, !dbg !1896
    #dbg_value(i32 %new, !1893, !DIExpression(), !1897)
  %2 = call i32 @"sync/atomic.SwapUint32"(ptr %1, i32 %new, ptr undef), !dbg !1898
  ret i32 %2, !dbg !1899

gep.throw:                                        ; preds = %entry
  call void @runtime.nilPanic(ptr undef), !dbg !1896
  unreachable, !dbg !1896
}

; Function Attrs: allockind("alloc,zeroed") allocsize(0)
declare noalias nonnull ptr @runtime.alloc(i64, ptr, ptr) #1

; Function Attrs: nounwind
define internal void @"(*internal/futex.Futex).WakeAll"(ptr dereferenceable_or_null(4) %f, ptr %context) #0 !dbg !1900 {
entry:
    #dbg_value(ptr %f, !1906, !DIExpression(), !1907)
    #dbg_value(ptr %f, !1906, !DIExpression(), !1908)
  %0 = icmp eq ptr %f, null, !dbg !1909
  br i1 %0, label %gep.throw, label %gep.next, !dbg !1909

gep.next:                                         ; preds = %entry
  %1 = getelementptr inbounds %"internal/futex.Futex", ptr %f, i32 0, i32 0, !dbg !1909
  call void @tinygo_futex_wake_all(ptr %1), !dbg !1910
  ret void, !dbg !1911

gep.throw:                                        ; preds = %entry
  call void @runtime.nilPanic(ptr undef), !dbg !1909
  unreachable, !dbg !1909
}

declare void @tinygo_futex_wake_all(ptr captures(none) dereferenceable_or_null(4)) #2

; Function Attrs: nounwind
define internal i1 @"runtime/interrupt.In"(ptr %context) #0 !dbg !1912 {
entry:
  ret i1 false, !dbg !1915
}

; Function Attrs: nounwind
define internal ptr @"internal/task.Current"(ptr %context) #0 !dbg !1916 {
entry:
  ret ptr @"internal/task.mainTask", !dbg !1917
}

; Function Attrs: nounwind
define internal void @runtime.initRand(ptr %context) unnamed_addr #0 !dbg !1918 {
entry:
  %0 = call { i64, i1 } @runtime.hardwareRand(ptr undef), !dbg !1923
  %1 = extractvalue { i64, i1 } %0, 0, !dbg !1923
    #dbg_value(i64 %1, !1920, !DIExpression(), !1924)
  %2 = extractvalue { i64, i1 } %0, 1, !dbg !1923
    #dbg_value(i64 %1, !1920, !DIExpression(), !1925)
  %3 = or i64 %1, 1, !dbg !1926
  store i64 %3, ptr @runtime.xorshift64State, align 8, !dbg !1927
    #dbg_value(i64 %3, !1921, !DIExpression(), !1927)
  %4 = load i64, ptr @runtime.xorshift64State, align 8, !dbg !1928
    #dbg_value(i64 %4, !1921, !DIExpression(), !1928)
  %5 = trunc i64 %4 to i32, !dbg !1929
  store i32 %5, ptr @runtime.xorshift32State, align 4, !dbg !1930
    #dbg_value(i32 %5, !1922, !DIExpression(), !1930)
  ret void, !dbg !1931
}

; Function Attrs: nounwind
define internal { i64, i1 } @runtime.hardwareRand(ptr %context) unnamed_addr #0 !dbg !1932 {
entry:
  %0 = call i32 @arc4random(), !dbg !1935
  %1 = zext i32 %0 to i64, !dbg !1936
  %2 = or i64 0, %1, !dbg !1937
    #dbg_value(i64 %2, !1934, !DIExpression(), !1937)
  %3 = call i32 @arc4random(), !dbg !1938
  %4 = zext i32 %3 to i64, !dbg !1939
  %5 = shl i64 %4, 32, !dbg !1940
  %shift.result = select i1 false, i64 0, i64 %5, !dbg !1940
  %6 = or i64 %2, %shift.result, !dbg !1941
    #dbg_value(i64 %6, !1934, !DIExpression(), !1941)
    #dbg_value(i64 %6, !1934, !DIExpression(), !1942)
  %7 = insertvalue { i64, i1 } zeroinitializer, i64 %6, 0, !dbg !1943
  %8 = insertvalue { i64, i1 } %7, i1 true, 1, !dbg !1943
  ret { i64, i1 } %8, !dbg !1943
}

declare i32 @arc4random() #2

; Function Attrs: nounwind
define internal i64 @runtime.getCurrentStackPointer(ptr %context) unnamed_addr #0 !dbg !1944 {
entry:
  %0 = call ptr @runtime.stacksave(ptr undef), !dbg !1946
  %1 = ptrtoint ptr %0 to i64, !dbg !1947
  ret i64 %1, !dbg !1948
}

; Function Attrs: nounwind
define internal ptr @runtime.stacksave(ptr %context) unnamed_addr #0 !dbg !1949 {
entry:
  %0 = call ptr @llvm.stacksave.p0(), !dbg !1950
  ret ptr %0, !dbg !1950
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare ptr @llvm.stacksave.p0() #3

; Function Attrs: nounwind
define internal void @runtime.nilPanic(ptr %context) #0 !dbg !1951 {
entry:
  %0 = call ptr @llvm.returnaddress(i32 0), !dbg !1952
  call void @runtime.runtimePanicAt(ptr %0, ptr @"reflect/types.type:named:runtime.plainError", ptr @"runtime$pack.46", ptr undef), !dbg !1953
  ret void, !dbg !1954
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.returnaddress(i32 immarg) #4

; Function Attrs: nounwind
define internal void @runtime.runtimePanicAt(ptr %addr, ptr %err.typecode, ptr %err.value, ptr %context) unnamed_addr #0 !dbg !1955 {
entry:
    #dbg_value(ptr %addr, !1960, !DIExpression(), !1962)
  %0 = insertvalue %runtime._interface zeroinitializer, ptr %err.typecode, 0, !dbg !1962
  %1 = insertvalue %runtime._interface %0, ptr %err.value, 1, !dbg !1962
    #dbg_value(ptr %err.typecode, !1961, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1962)
    #dbg_value(ptr %err.value, !1961, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1962)
  call void @runtime.clearPanicReplay(ptr undef), !dbg !1963
  br i1 true, label %if.then, label %if.done, !dbg !1964

if.then:                                          ; preds = %entry
  call void @llvm.trap(), !dbg !1965
  br label %if.done, !dbg !1964

if.done:                                          ; preds = %if.then, %entry
    #dbg_value(%runtime._interface %1, !1961, !DIExpression(), !1966)
  %2 = extractvalue %runtime._interface %1, 0, !dbg !1967
  %3 = extractvalue %runtime._interface %1, 1, !dbg !1967
  %4 = call i1 @runtime.startPanicUnwind(ptr %2, ptr %3, i8 1, ptr undef), !dbg !1967
  br i1 %4, label %if.then1, label %if.done2, !dbg !1964

if.then1:                                         ; preds = %if.done
  ret void, !dbg !1968

if.done2:                                         ; preds = %if.done
  call void @runtime.printstring(ptr @"runtime$string.40", i64 7, ptr undef), !dbg !1969
    #dbg_value(%runtime._interface %1, !1961, !DIExpression(), !1970)
  %invoke.func.typecode = extractvalue %runtime._interface %1, 0, !dbg !1971
  %invoke.func.value = extractvalue %runtime._interface %1, 1, !dbg !1971
  %5 = call %runtime._string @"interface:{Error:func:{}{basic:string},RuntimeError:func:{}{}}.Error$invoke"(ptr %invoke.func.value, ptr %invoke.func.typecode, ptr undef), !dbg !1971
  %6 = extractvalue %runtime._string %5, 0, !dbg !1972
  %7 = extractvalue %runtime._string %5, 1, !dbg !1972
  call void @runtime.printstring(ptr %6, i64 %7, ptr undef), !dbg !1972
  br i1 true, label %if.then3, label %if.done4, !dbg !1964

if.then3:                                         ; preds = %if.done2
  call void @runtime.printstring(ptr @"runtime$string.41", i64 4, ptr undef), !dbg !1973
    #dbg_value(ptr %addr, !1960, !DIExpression(), !1974)
  %8 = ptrtoint ptr %addr to i64, !dbg !1975
  %9 = sub i64 %8, 4, !dbg !1976
  call void @runtime.printptr(i64 %9, ptr undef), !dbg !1977
  br label %if.done4, !dbg !1964

if.done4:                                         ; preds = %if.then3, %if.done2
  call void @runtime.printnl(ptr undef), !dbg !1978
  call void @abort(), !dbg !1979
  ret void, !dbg !1980
}

; Function Attrs: nounwind
define internal void @runtime.clearPanicReplay(ptr %context) unnamed_addr #0 !dbg !1981 {
entry:
  ret void, !dbg !1983
}

; Function Attrs: cold noreturn nounwind memory(inaccessiblemem: write)
declare void @llvm.trap() #5

; Function Attrs: nounwind
define internal i1 @runtime.startPanicUnwind(ptr %message.typecode, ptr %message.value, i8 %state, ptr %context) unnamed_addr #0 !dbg !1984 {
entry:
  %0 = insertvalue %runtime._interface zeroinitializer, ptr %message.typecode, 0, !dbg !2005
  %1 = insertvalue %runtime._interface %0, ptr %message.value, 1, !dbg !2005
    #dbg_value(ptr %message.typecode, !1989, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2005)
    #dbg_value(ptr %message.value, !1989, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2005)
    #dbg_value(i8 %state, !1990, !DIExpression(), !2005)
  br i1 true, label %cond.false, label %if.then4, !dbg !2006

cond.false:                                       ; preds = %entry
  %2 = call i1 @"runtime/interrupt.In"(ptr undef), !dbg !2007
  br i1 %2, label %if.then4, label %if.done, !dbg !2006

if.done:                                          ; preds = %cond.false
  %3 = call ptr @runtime.currentDeferFrame(ptr undef), !dbg !2008
    #dbg_value(ptr %3, !1991, !DIExpression(), !2009)
    #dbg_value(ptr %3, !1991, !DIExpression(), !2010)
  %4 = icmp eq ptr %3, null, !dbg !2011
  br i1 %4, label %if.then, label %if.done1, !dbg !2006

if.then:                                          ; preds = %if.done
  ret i1 false, !dbg !2012

if.done1:                                         ; preds = %if.done
    #dbg_value(i8 %state, !1990, !DIExpression(), !2013)
  %5 = and i8 %state, 1, !dbg !2014
  %6 = icmp ne i8 %5, 0, !dbg !2015
  br i1 %6, label %if.then2, label %if.done3, !dbg !2006

if.then2:                                         ; preds = %if.done1
    #dbg_value(ptr %3, !1991, !DIExpression(), !2016)
  %7 = icmp eq ptr %3, null, !dbg !2017
  br i1 %7, label %gep.throw, label %gep.next, !dbg !2017

gep.next:                                         ; preds = %if.then2
  %8 = getelementptr inbounds %runtime.deferFrame, ptr %3, i32 0, i32 4, !dbg !2017
  %9 = icmp eq ptr %8, null, !dbg !2017
  br i1 %9, label %gep.throw, label %deref.next, !dbg !2017

deref.next:                                       ; preds = %gep.next
  %10 = load i8, ptr %8, align 1, !dbg !2017
  %11 = and i8 %10, 2, !dbg !2018
  %12 = or i8 %state, %11, !dbg !2019
    #dbg_value(i8 %12, !1990, !DIExpression(), !2019)
  br label %if.done3, !dbg !2006

if.done3:                                         ; preds = %deref.next, %if.done1
  %13 = phi i8 [ %state, %if.done1 ], [ %12, %deref.next ], !dbg !2020
    #dbg_value(ptr %3, !1991, !DIExpression(), !2021)
    #dbg_value(%runtime._interface %1, !1989, !DIExpression(), !2022)
  %14 = icmp eq ptr %3, null, !dbg !2023
  br i1 %14, label %gep.throw, label %gep.next5, !dbg !2023

gep.next5:                                        ; preds = %if.done3
  %15 = getelementptr inbounds %runtime.deferFrame, ptr %3, i32 0, i32 5, !dbg !2023
  %16 = icmp eq ptr %15, null, !dbg !2023
  br i1 %16, label %gep.throw, label %store.next, !dbg !2023

store.next:                                       ; preds = %gep.next5
  store %runtime._interface %1, ptr %15, align 8, !dbg !2023
    #dbg_value(%runtime._interface %1, !2003, !DIExpression(), !2023)
    #dbg_value(ptr %3, !1991, !DIExpression(), !2024)
    #dbg_value(i8 %13, !1990, !DIExpression(), !2025)
  %17 = icmp eq ptr %3, null, !dbg !2026
  br i1 %17, label %gep.throw, label %gep.next6, !dbg !2026

gep.next6:                                        ; preds = %store.next
  %18 = getelementptr inbounds %runtime.deferFrame, ptr %3, i32 0, i32 4, !dbg !2026
  %19 = icmp eq ptr %18, null, !dbg !2026
  br i1 %19, label %gep.throw, label %store.next7, !dbg !2026

store.next7:                                      ; preds = %gep.next6
  store i8 %13, ptr %18, align 1, !dbg !2026
    #dbg_value(i8 %13, !2004, !DIExpression(), !2026)
    #dbg_value(ptr %3, !1991, !DIExpression(), !2027)
  %20 = call i1 @runtime.startUnwind(ptr %3, ptr undef), !dbg !2028
  ret i1 %20, !dbg !2029

if.then4:                                         ; preds = %cond.false, %entry
  ret i1 false, !dbg !2030

gep.throw:                                        ; preds = %gep.next6, %store.next, %gep.next5, %if.done3, %gep.next, %if.then2
  call void @runtime.nilPanic(ptr undef), !dbg !2017
  unreachable, !dbg !2017
}

; Function Attrs: nounwind
define internal void @runtime.printstring(ptr readonly %s.data, i64 %s.len, ptr %context) unnamed_addr #0 !dbg !2031 {
entry:
  %0 = insertvalue %runtime._string zeroinitializer, ptr %s.data, 0, !dbg !2037
  %1 = insertvalue %runtime._string %0, i64 %s.len, 1, !dbg !2037
    #dbg_value(ptr %s.data, !2035, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2037)
    #dbg_value(i64 %s.len, !2035, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2037)
    #dbg_value(i64 0, !2036, !DIExpression(), !2038)
  br label %for.loop, !dbg !2039

for.loop:                                         ; preds = %for.body, %entry
  %2 = phi i64 [ 0, %entry ], [ %7, %for.body ], !dbg !2038
    #dbg_value(i64 %2, !2036, !DIExpression(), !2040)
    #dbg_value(%runtime._string %1, !2035, !DIExpression(), !2041)
  %len = extractvalue %runtime._string %1, 1, !dbg !2042
  %3 = icmp slt i64 %2, %len, !dbg !2043
  br i1 %3, label %for.body, label %for.done, !dbg !2039

for.body:                                         ; preds = %for.loop
    #dbg_value(i64 %2, !2036, !DIExpression(), !2044)
    #dbg_value(%runtime._string %1, !2035, !DIExpression(), !2045)
  %len1 = extractvalue %runtime._string %1, 1, !dbg !2046
  %4 = extractvalue %runtime._string %1, 0, !dbg !2046
  %5 = getelementptr inbounds i8, ptr %4, i64 %2, !dbg !2046
  %6 = load i8, ptr %5, align 1, !dbg !2046
  call void @runtime.putchar(i8 %6, ptr undef), !dbg !2047
  %7 = add i64 %2, 1, !dbg !2048
    #dbg_value(i64 %7, !2036, !DIExpression(), !2048)
  br label %for.loop, !dbg !2039

for.done:                                         ; preds = %for.loop
  ret void, !dbg !2049
}

define internal %runtime._string @"interface:{Error:func:{}{basic:string},RuntimeError:func:{}{}}.Error$invoke"(ptr %0, ptr %actualType, ptr %context) unnamed_addr #6 !dbg !2050 {
entry:
  %"pointer:named:runtime.plainError.icmp" = icmp eq ptr %actualType, @"reflect/types.type:pointer:named:runtime.plainError", !dbg !2052
  br i1 %"pointer:named:runtime.plainError.icmp", label %"pointer:named:runtime.plainError", label %"pointer:named:runtime.plainError.next", !dbg !2052

"pointer:named:runtime.plainError":               ; preds = %entry
  %1 = call %runtime._string @"(*runtime.plainError).Error"(ptr %0, ptr undef), !dbg !2052
  ret %runtime._string %1, !dbg !2052

"pointer:named:runtime.plainError.next":          ; preds = %entry
  %"named:runtime.plainError.icmp" = icmp eq ptr %actualType, @"reflect/types.type:named:runtime.plainError", !dbg !2052
  br i1 %"named:runtime.plainError.icmp", label %"named:runtime.plainError", label %"named:runtime.plainError.next", !dbg !2052

"named:runtime.plainError":                       ; preds = %"pointer:named:runtime.plainError.next"
  %2 = call %runtime._string @"(runtime.plainError).Error$invoke"(ptr %0, ptr undef), !dbg !2052
  ret %runtime._string %2, !dbg !2052

"named:runtime.plainError.next":                  ; preds = %"pointer:named:runtime.plainError.next"
  call void @runtime.nilPanic(ptr undef), !dbg !2052
  unreachable, !dbg !2052
}

; Function Attrs: nounwind
define internal void @runtime.printptr(i64 %ptr, ptr %context) unnamed_addr #0 !dbg !2053 {
entry:
    #dbg_value(i64 %ptr, !2057, !DIExpression(), !2060)
    #dbg_value(i64 %ptr, !2057, !DIExpression(), !2061)
  %0 = icmp eq i64 %ptr, 0, !dbg !2062
  br i1 %0, label %if.then, label %if.done, !dbg !2063

if.then:                                          ; preds = %entry
  call void @runtime.printstring(ptr @"runtime$string.83", i64 3, ptr undef), !dbg !2064
  ret void, !dbg !2065

if.done:                                          ; preds = %entry
  call void @runtime.putchar(i8 48, ptr undef), !dbg !2066
  call void @runtime.putchar(i8 120, ptr undef), !dbg !2067
    #dbg_value(i64 0, !2058, !DIExpression(), !2068)
  br label %for.loop, !dbg !2063

for.loop:                                         ; preds = %if.done2, %if.done
  %1 = phi i64 [ %ptr, %if.done ], [ %shift.result3, %if.done2 ], !dbg !2069
  %2 = phi i64 [ 0, %if.done ], [ %9, %if.done2 ], !dbg !2068
    #dbg_value(i64 %2, !2058, !DIExpression(), !2070)
  %3 = icmp slt i64 %2, 16, !dbg !2071
  br i1 %3, label %for.body, label %for.done, !dbg !2063

for.body:                                         ; preds = %for.loop
    #dbg_value(i64 %1, !2057, !DIExpression(), !2072)
  %4 = lshr i64 %1, 60, !dbg !2073
  %shift.result = select i1 false, i64 0, i64 %4, !dbg !2073
  %5 = trunc i64 %shift.result to i8, !dbg !2074
    #dbg_value(i8 %5, !2059, !DIExpression(), !2075)
    #dbg_value(i8 %5, !2059, !DIExpression(), !2076)
  %6 = icmp ult i8 %5, 10, !dbg !2077
  br i1 %6, label %if.then1, label %if.else, !dbg !2063

if.then1:                                         ; preds = %for.body
    #dbg_value(i8 %5, !2059, !DIExpression(), !2078)
  %7 = add i8 %5, 48, !dbg !2079
  call void @runtime.putchar(i8 %7, ptr undef), !dbg !2080
  br label %if.done2, !dbg !2063

if.done2:                                         ; preds = %if.else, %if.then1
  %8 = shl i64 %1, 4, !dbg !2081
  %shift.result3 = select i1 false, i64 0, i64 %8, !dbg !2081
    #dbg_value(i64 %shift.result3, !2057, !DIExpression(), !2081)
  %9 = add i64 %2, 1, !dbg !2082
    #dbg_value(i64 %9, !2058, !DIExpression(), !2082)
  br label %for.loop, !dbg !2063

if.else:                                          ; preds = %for.body
    #dbg_value(i8 %5, !2059, !DIExpression(), !2083)
  %10 = sub i8 %5, 10, !dbg !2084
  %11 = add i8 %10, 97, !dbg !2085
  call void @runtime.putchar(i8 %11, ptr undef), !dbg !2086
  br label %if.done2, !dbg !2063

for.done:                                         ; preds = %for.loop
  ret void, !dbg !2087
}

; Function Attrs: nounwind
define internal void @runtime.printnl(ptr %context) unnamed_addr #0 !dbg !2088 {
entry:
  br i1 false, label %if.then, label %if.done, !dbg !2089

if.then:                                          ; preds = %entry
  call void @runtime.putchar(i8 13, ptr undef), !dbg !2090
  br label %if.done, !dbg !2089

if.done:                                          ; preds = %if.then, %entry
  call void @runtime.putchar(i8 10, ptr undef), !dbg !2091
  ret void, !dbg !2092
}

; Function Attrs: noreturn
declare void @abort() #7

; Function Attrs: nounwind
define internal void @runtime.putchar(i8 %c, ptr %context) unnamed_addr #0 !dbg !2093 {
entry:
    #dbg_value(i8 %c, !2097, !DIExpression(), !2100)
  %complit = alloca [1 x i8], align 1, !dbg !2101
  %buf = call align 1 ptr @runtime.alloc(i64 1, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2101
  store [1 x i8] zeroinitializer, ptr %complit, align 1, !dbg !2101
  %0 = getelementptr inbounds [1 x i8], ptr %complit, i32 0, i64 0, !dbg !2102
    #dbg_value(i8 %c, !2097, !DIExpression(), !2103)
  store i8 %c, ptr %0, align 1, !dbg !2103
    #dbg_value(i8 %c, !2097, !DIExpression(), !2103)
  %1 = load [1 x i8], ptr %complit, align 1, !dbg !2102
  store [1 x i8] %1, ptr %buf, align 1, !dbg !2101
    #dbg_value([1 x i8] %1, !2098, !DIExpression(), !2101)
  %2 = getelementptr inbounds [1 x i8], ptr %buf, i32 0, i64 0, !dbg !2104
  %3 = call i64 @write(i32 1, ptr %2, i64 1), !dbg !2105
  ret void, !dbg !2106
}

declare i64 @write(i32, ptr captures(none), i64) #2

; Function Attrs: inlinehint nounwind
define internal ptr @runtime.currentDeferFrame(ptr %context) unnamed_addr #8 !dbg !2107 {
entry:
  %0 = call ptr @"internal/task.Current"(ptr undef), !dbg !2110
    #dbg_value(ptr %0, !2109, !DIExpression(), !2111)
    #dbg_value(ptr %0, !2109, !DIExpression(), !2112)
  %1 = icmp eq ptr %0, null, !dbg !2113
  br i1 %1, label %if.then, label %if.done, !dbg !2114

if.then:                                          ; preds = %entry
  ret ptr null, !dbg !2115

if.done:                                          ; preds = %entry
    #dbg_value(ptr %0, !2109, !DIExpression(), !2116)
  %2 = icmp eq ptr %0, null, !dbg !2117
  br i1 %2, label %gep.throw, label %gep.next, !dbg !2117

gep.next:                                         ; preds = %if.done
  %3 = getelementptr inbounds %"internal/task.Task", ptr %0, i32 0, i32 11, !dbg !2117
  %4 = icmp eq ptr %3, null, !dbg !2117
  br i1 %4, label %gep.throw, label %deref.next, !dbg !2117

deref.next:                                       ; preds = %gep.next
  %5 = load ptr, ptr %3, align 8, !dbg !2117
  ret ptr %5, !dbg !2118

gep.throw:                                        ; preds = %gep.next, %if.done
  call void @runtime.nilPanic(ptr undef), !dbg !2117
  unreachable, !dbg !2117
}

; Function Attrs: nounwind
define internal i1 @runtime.startUnwind(ptr dereferenceable_or_null(56) %frame, ptr %context) unnamed_addr #0 !dbg !2119 {
entry:
    #dbg_value(ptr %frame, !2123, !DIExpression(), !2124)
    #dbg_value(ptr %frame, !2123, !DIExpression(), !2125)
  call void @tinygo_longjmp(ptr %frame), !dbg !2126
  ret i1 false, !dbg !2127
}

declare void @tinygo_longjmp(ptr captures(none) dereferenceable_or_null(56)) #2

; Function Attrs: nounwind
define internal %runtime._string @"(*runtime.plainError).Error"(ptr dereferenceable_or_null(16) %e, ptr %context) unnamed_addr #0 !dbg !2128 {
entry:
  %0 = icmp eq ptr %e, null, !dbg !2133
  br i1 %0, label %deref.throw, label %deref.next, !dbg !2133

deref.next:                                       ; preds = %entry
  %1 = load %runtime._string, ptr %e, align 8, !dbg !2133
  %2 = extractvalue %runtime._string %1, 0, !dbg !2133
  %3 = extractvalue %runtime._string %1, 1, !dbg !2133
  %4 = call %runtime._string @"(runtime.plainError).Error"(ptr %2, i64 %3, ptr undef), !dbg !2133
  ret %runtime._string %4, !dbg !2133

deref.throw:                                      ; preds = %entry
  call void @runtime.nilPanic(ptr undef), !dbg !2133
  unreachable, !dbg !2133
}

; Function Attrs: nounwind
define internal %runtime._string @"(runtime.plainError).Error"(ptr readonly %e.data, i64 %e.len, ptr %context) unnamed_addr #0 !dbg !2134 {
entry:
  %0 = insertvalue %runtime._string zeroinitializer, ptr %e.data, 0, !dbg !2139
  %1 = insertvalue %runtime._string %0, i64 %e.len, 1, !dbg !2139
    #dbg_value(ptr %e.data, !2138, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2139)
    #dbg_value(i64 %e.len, !2138, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2139)
    #dbg_value(%runtime._string %1, !2138, !DIExpression(), !2140)
  ret %runtime._string %1, !dbg !2141
}

; Function Attrs: nounwind
define internal %runtime._string @"(runtime.plainError).Error$invoke"(ptr %0, ptr %1) unnamed_addr #0 !dbg !2142 {
entry:
  %2 = getelementptr inbounds { %runtime._string }, ptr %0, i32 0, i32 0, !dbg !2143
  %3 = load %runtime._string, ptr %2, align 8, !dbg !2143
  %4 = extractvalue %runtime._string %3, 0, !dbg !2143
  %5 = extractvalue %runtime._string %3, 1, !dbg !2143
  %ret = call %runtime._string @"(runtime.plainError).Error"(ptr %4, i64 %5, ptr %1), !dbg !2143
  ret %runtime._string %ret, !dbg !2143
}

; Function Attrs: nounwind
define internal void @runtime.runtimeFatal(ptr readonly %msg.data, i64 %msg.len, ptr %context) #0 !dbg !2144 {
entry:
  %0 = insertvalue %runtime._string zeroinitializer, ptr %msg.data, 0, !dbg !2147
  %1 = insertvalue %runtime._string %0, i64 %msg.len, 1, !dbg !2147
    #dbg_value(ptr %msg.data, !2146, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2147)
    #dbg_value(i64 %msg.len, !2146, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2147)
  br i1 true, label %if.then, label %if.done, !dbg !2148

if.then:                                          ; preds = %entry
  call void @llvm.trap(), !dbg !2149
  br label %if.done, !dbg !2148

if.done:                                          ; preds = %if.then, %entry
  call void @runtime.printstring(ptr @"runtime$string.39", i64 13, ptr undef), !dbg !2150
    #dbg_value(%runtime._string %1, !2146, !DIExpression(), !2151)
  %2 = extractvalue %runtime._string %1, 0, !dbg !2152
  %3 = extractvalue %runtime._string %1, 1, !dbg !2152
  call void @runtime.printstring(ptr %2, i64 %3, ptr undef), !dbg !2152
  call void @runtime.printnl(ptr undef), !dbg !2153
  call void @abort(), !dbg !2154
  ret void, !dbg !2155
}

; Function Attrs: nounwind
define internal void @runtime.runtimePanic(ptr %err.typecode, ptr %err.value, ptr %context) unnamed_addr #0 !dbg !2156 {
entry:
  %0 = insertvalue %runtime._interface zeroinitializer, ptr %err.typecode, 0, !dbg !2161
  %1 = insertvalue %runtime._interface %0, ptr %err.value, 1, !dbg !2161
    #dbg_value(ptr %err.typecode, !2160, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2161)
    #dbg_value(ptr %err.value, !2160, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2161)
  %2 = call ptr @llvm.returnaddress(i32 0), !dbg !2162
    #dbg_value(%runtime._interface %1, !2160, !DIExpression(), !2163)
  %3 = extractvalue %runtime._interface %1, 0, !dbg !2164
  %4 = extractvalue %runtime._interface %1, 1, !dbg !2164
  call void @runtime.runtimePanicAt(ptr %2, ptr %3, ptr %4, ptr undef), !dbg !2164
  ret void, !dbg !2165
}

; Function Attrs: nounwind
define internal void @runtime.printint32(i32 %n, ptr %context) unnamed_addr #0 !dbg !2166 {
entry:
    #dbg_value(i32 %n, !2170, !DIExpression(), !2171)
    #dbg_value(i32 %n, !2170, !DIExpression(), !2172)
  %0 = icmp slt i32 %n, 0, !dbg !2173
  br i1 %0, label %if.then, label %if.done, !dbg !2174

if.then:                                          ; preds = %entry
  call void @runtime.putchar(i8 45, ptr undef), !dbg !2175
    #dbg_value(i32 %n, !2170, !DIExpression(), !2176)
  %1 = sub i32 0, %n, !dbg !2177
    #dbg_value(i32 %1, !2170, !DIExpression(), !2178)
  br label %if.done, !dbg !2174

if.done:                                          ; preds = %if.then, %entry
  %2 = phi i32 [ %n, %entry ], [ %1, %if.then ], !dbg !2179
    #dbg_value(i32 %2, !2170, !DIExpression(), !2180)
  call void @runtime.printuint32(i32 %2, ptr undef), !dbg !2181
  ret void, !dbg !2182
}

; Function Attrs: nounwind
define internal void @runtime.printuint64(i64 %n, ptr %context) unnamed_addr #0 !dbg !2183 {
entry:
    #dbg_value(i64 %n, !2187, !DIExpression(), !2194)
  %digits = alloca [20 x i8], align 1, !dbg !2195
  store [20 x i8] zeroinitializer, ptr %digits, align 1, !dbg !2195
  store [20 x i8] zeroinitializer, ptr %digits, align 1, !dbg !2195
    #dbg_value([20 x i8] zeroinitializer, !2188, !DIExpression(), !2195)
    #dbg_value(i64 19, !2190, !DIExpression(), !2196)
    #dbg_value(i64 19, !2191, !DIExpression(), !2197)
  br label %for.loop, !dbg !2198

for.loop:                                         ; preds = %if.done, %entry
  %0 = phi i64 [ %n, %entry ], [ %10, %if.done ], !dbg !2199
  %1 = phi i64 [ 19, %entry ], [ %9, %if.done ], !dbg !2196
  %2 = phi i64 [ 19, %entry ], [ %11, %if.done ], !dbg !2197
    #dbg_value(i64 %2, !2191, !DIExpression(), !2200)
  %3 = icmp sge i64 %2, 0, !dbg !2201
  br i1 %3, label %for.body, label %for.done, !dbg !2198

for.body:                                         ; preds = %for.loop
    #dbg_value(i64 %0, !2187, !DIExpression(), !2202)
  %4 = urem i64 %0, 10, !dbg !2203
  %5 = add i64 %4, 48, !dbg !2204
  %6 = trunc i64 %5 to i8, !dbg !2205
    #dbg_value(i8 %6, !2192, !DIExpression(), !2206)
    #dbg_value(i64 %2, !2191, !DIExpression(), !2207)
    #dbg_value(i8 %6, !2192, !DIExpression(), !2208)
  %7 = getelementptr inbounds [20 x i8], ptr %digits, i32 0, i64 %2, !dbg !2209
  store i8 %6, ptr %7, align 1, !dbg !2209
    #dbg_value(i8 %6, !2192, !DIExpression(), !2210)
  %8 = icmp ne i8 %6, 48, !dbg !2211
  br i1 %8, label %if.then, label %if.done, !dbg !2198

if.then:                                          ; preds = %for.body
    #dbg_value(i64 %2, !2191, !DIExpression(), !2212)
    #dbg_value(i64 %2, !2190, !DIExpression(), !2213)
  br label %if.done, !dbg !2198

if.done:                                          ; preds = %if.then, %for.body
  %9 = phi i64 [ %1, %for.body ], [ %2, %if.then ], !dbg !2196
  %10 = udiv i64 %0, 10, !dbg !2214
    #dbg_value(i64 %10, !2187, !DIExpression(), !2214)
  %11 = sub i64 %2, 1, !dbg !2215
    #dbg_value(i64 %11, !2191, !DIExpression(), !2215)
  br label %for.loop, !dbg !2198

for.done:                                         ; preds = %for.loop
    #dbg_value(i64 %1, !2190, !DIExpression(), !2216)
    #dbg_value(i64 %1, !2193, !DIExpression(), !2217)
  br label %for.loop1, !dbg !2198

for.loop1:                                        ; preds = %for.body2, %for.done
  %12 = phi i64 [ %1, %for.done ], [ %16, %for.body2 ], !dbg !2217
    #dbg_value(i64 %12, !2193, !DIExpression(), !2218)
  %13 = icmp slt i64 %12, 20, !dbg !2219
  br i1 %13, label %for.body2, label %for.done3, !dbg !2198

for.body2:                                        ; preds = %for.loop1
    #dbg_value(i64 %12, !2193, !DIExpression(), !2220)
  %14 = getelementptr inbounds [20 x i8], ptr %digits, i32 0, i64 %12, !dbg !2221
  %15 = load i8, ptr %14, align 1, !dbg !2221
  call void @runtime.putchar(i8 %15, ptr undef), !dbg !2222
  %16 = add i64 %12, 1, !dbg !2223
    #dbg_value(i64 %16, !2193, !DIExpression(), !2223)
  br label %for.loop1, !dbg !2198

for.done3:                                        ; preds = %for.loop1
  ret void, !dbg !2224
}

; Function Attrs: nounwind
define internal void @runtime.printuint32(i32 %n, ptr %context) unnamed_addr #0 !dbg !2225 {
entry:
    #dbg_value(i32 %n, !2229, !DIExpression(), !2230)
    #dbg_value(i32 %n, !2229, !DIExpression(), !2231)
  %0 = zext i32 %n to i64, !dbg !2232
  call void @runtime.printuint64(i64 %0, ptr undef), !dbg !2233
  ret void, !dbg !2234
}

; Function Attrs: nounwind
define void @__dynamic_loader(i64 %base, ptr captures(none) dereferenceable_or_null(16) %dyn) #0 !dbg !2235 {
entry:
    #dbg_value(i64 %base, !2245, !DIExpression(), !2260)
    #dbg_value(ptr %dyn, !2246, !DIExpression(), !2260)
    #dbg_value(ptr null, !2247, !DIExpression(), !2261)
    #dbg_value(i64 0, !2255, !DIExpression(), !2262)
  br i1 false, label %if.then, label %for.loop, !dbg !2263

if.then:                                          ; preds = %entry
    #dbg_value(i64 %base, !2245, !DIExpression(), !2264)
  call void @runtime.printlock(ptr undef), !dbg !2265
  call void @runtime.printstring(ptr @"runtime$string.20", i64 11, ptr undef), !dbg !2265
  call void @runtime.printspace(ptr undef), !dbg !2265
  call void @runtime.printptr(i64 %base, ptr undef), !dbg !2265
  call void @runtime.printnl(ptr undef), !dbg !2265
  call void @runtime.printunlock(ptr undef), !dbg !2265
  br label %for.loop, !dbg !2263

for.loop:                                         ; preds = %switch.done, %if.then, %entry
  %0 = phi ptr [ %dyn, %entry ], [ %21, %switch.done ], [ %dyn, %if.then ], !dbg !2266
  %1 = phi ptr [ null, %entry ], [ %19, %switch.done ], [ null, %if.then ], !dbg !2261
  %2 = phi i64 [ 0, %entry ], [ %20, %switch.done ], [ 0, %if.then ], !dbg !2262
    #dbg_value(ptr %0, !2246, !DIExpression(), !2267)
  %3 = icmp eq ptr %0, null, !dbg !2268
  br i1 %3, label %gep.throw, label %gep.next, !dbg !2268

gep.next:                                         ; preds = %for.loop
  %4 = getelementptr inbounds %"runtime/interrupt.Checkpoint", ptr %0, i32 0, i32 0, !dbg !2268
  %5 = icmp eq ptr %4, null, !dbg !2268
  br i1 %5, label %gep.throw, label %deref.next, !dbg !2268

deref.next:                                       ; preds = %gep.next
  %6 = load i64, ptr %4, align 8, !dbg !2268
  %7 = icmp ne i64 %6, 0, !dbg !2269
  br i1 %7, label %for.body, label %for.done, !dbg !2263

for.body:                                         ; preds = %deref.next
    #dbg_value(ptr %0, !2246, !DIExpression(), !2270)
  %8 = icmp eq ptr %0, null, !dbg !2271
  br i1 %8, label %gep.throw, label %gep.next13, !dbg !2271

gep.next13:                                       ; preds = %for.body
  %9 = getelementptr inbounds %"runtime/interrupt.Checkpoint", ptr %0, i32 0, i32 0, !dbg !2271
  %10 = icmp eq ptr %9, null, !dbg !2271
  br i1 %10, label %gep.throw, label %deref.next14, !dbg !2271

deref.next14:                                     ; preds = %gep.next13
  %11 = load i64, ptr %9, align 8, !dbg !2271
  %12 = icmp eq i64 %11, 7, !dbg !2272
  br i1 %12, label %switch.body, label %switch.next, !dbg !2263

switch.body:                                      ; preds = %deref.next14
    #dbg_value(i64 %base, !2245, !DIExpression(), !2273)
    #dbg_value(ptr %0, !2246, !DIExpression(), !2274)
  %13 = icmp eq ptr %0, null, !dbg !2275
  br i1 %13, label %gep.throw, label %gep.next15, !dbg !2275

gep.next15:                                       ; preds = %switch.body
  %14 = getelementptr inbounds %"runtime/interrupt.Checkpoint", ptr %0, i32 0, i32 1, !dbg !2275
  %15 = icmp eq ptr %14, null, !dbg !2275
  br i1 %15, label %gep.throw, label %deref.next16, !dbg !2275

deref.next16:                                     ; preds = %gep.next15
  %16 = load i64, ptr %14, align 8, !dbg !2275
  %17 = add i64 %base, %16, !dbg !2276
  %18 = inttoptr i64 %17 to ptr, !dbg !2277
    #dbg_value(ptr %18, !2247, !DIExpression(), !2278)
  br label %switch.done, !dbg !2263

switch.done:                                      ; preds = %deref.next18, %switch.next, %deref.next16
  %19 = phi ptr [ %18, %deref.next16 ], [ %1, %deref.next18 ], [ %1, %switch.next ], !dbg !2261
  %20 = phi i64 [ %2, %deref.next16 ], [ %27, %deref.next18 ], [ %2, %switch.next ], !dbg !2262
    #dbg_value(ptr %0, !2246, !DIExpression(), !2279)
    #dbg_value(ptr %0, !2256, !DIExpression(), !2280)
    #dbg_value(ptr %0, !2256, !DIExpression(), !2281)
  %21 = getelementptr i8, ptr %0, i64 16, !dbg !2282
    #dbg_value(ptr %21, !2256, !DIExpression(), !2283)
    #dbg_value(ptr %21, !2256, !DIExpression(), !2284)
    #dbg_value(ptr %21, !2246, !DIExpression(), !2285)
  br label %for.loop, !dbg !2263

switch.next:                                      ; preds = %deref.next14
  %22 = icmp eq i64 %11, 8, !dbg !2286
  br i1 %22, label %switch.body1, label %switch.done, !dbg !2263

switch.body1:                                     ; preds = %switch.next
    #dbg_value(ptr %0, !2246, !DIExpression(), !2287)
  %23 = icmp eq ptr %0, null, !dbg !2288
  br i1 %23, label %gep.throw, label %gep.next17, !dbg !2288

gep.next17:                                       ; preds = %switch.body1
  %24 = getelementptr inbounds %"runtime/interrupt.Checkpoint", ptr %0, i32 0, i32 1, !dbg !2288
  %25 = icmp eq ptr %24, null, !dbg !2288
  br i1 %25, label %gep.throw, label %deref.next18, !dbg !2288

deref.next18:                                     ; preds = %gep.next17
  %26 = load i64, ptr %24, align 8, !dbg !2288
  %27 = udiv i64 %26, 24, !dbg !2289
    #dbg_value(i64 %27, !2255, !DIExpression(), !2290)
  br label %switch.done, !dbg !2263

for.done:                                         ; preds = %deref.next
    #dbg_value(ptr %1, !2247, !DIExpression(), !2291)
  %28 = icmp eq ptr %1, null, !dbg !2292
  br i1 %28, label %if.then2, label %if.done, !dbg !2263

if.then2:                                         ; preds = %for.done
  call void @runtime.runtimeFatal(ptr @"runtime$string.21", i64 9, ptr undef), !dbg !2293
  br label %if.done, !dbg !2263

if.done:                                          ; preds = %if.then2, %for.done
  br i1 false, label %if.then3, label %for.loop4, !dbg !2263

if.then3:                                         ; preds = %if.done
    #dbg_value(i64 %2, !2255, !DIExpression(), !2294)
  call void @runtime.printlock(ptr undef), !dbg !2295
  call void @runtime.printstring(ptr @"runtime$string.22", i64 18, ptr undef), !dbg !2295
  call void @runtime.printspace(ptr undef), !dbg !2295
  call void @runtime.printuint64(i64 %2, ptr undef), !dbg !2295
  call void @runtime.printnl(ptr undef), !dbg !2295
  call void @runtime.printunlock(ptr undef), !dbg !2295
  br label %for.loop4, !dbg !2263

for.loop4:                                        ; preds = %switch.done9, %if.then3, %if.done
  %29 = phi ptr [ %1, %if.done ], [ %58, %switch.done9 ], [ %1, %if.then3 ], !dbg !2261
  %30 = phi i64 [ %2, %if.done ], [ %59, %switch.done9 ], [ %2, %if.then3 ], !dbg !2262
    #dbg_value(i64 %30, !2255, !DIExpression(), !2296)
  %31 = icmp ugt i64 %30, 0, !dbg !2297
  br i1 %31, label %cond.true, label %for.done12, !dbg !2263

cond.true:                                        ; preds = %for.loop4
    #dbg_value(ptr %29, !2247, !DIExpression(), !2298)
  %32 = icmp ne ptr %29, null, !dbg !2299
  br i1 %32, label %for.body5, label %for.done12, !dbg !2263

for.body5:                                        ; preds = %cond.true
    #dbg_value(ptr %29, !2247, !DIExpression(), !2300)
  %33 = icmp eq ptr %29, null, !dbg !2301
  br i1 %33, label %gep.throw, label %gep.next19, !dbg !2301

gep.next19:                                       ; preds = %for.body5
  %34 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 1, !dbg !2301
  %35 = icmp eq ptr %34, null, !dbg !2301
  br i1 %35, label %gep.throw, label %deref.next20, !dbg !2301

deref.next20:                                     ; preds = %gep.next19
  %36 = load i64, ptr %34, align 8, !dbg !2301
  %37 = icmp eq i64 %36, 1027, !dbg !2302
  br i1 %37, label %switch.body6, label %switch.next10, !dbg !2263

switch.body6:                                     ; preds = %deref.next20
  br i1 false, label %if.then7, label %if.done8, !dbg !2263

if.then7:                                         ; preds = %switch.body6
    #dbg_value(ptr %29, !2247, !DIExpression(), !2303)
  %38 = icmp eq ptr %29, null, !dbg !2304
  br i1 %38, label %gep.throw, label %gep.next21, !dbg !2304

gep.next21:                                       ; preds = %if.then7
  %39 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 2, !dbg !2304
  %40 = icmp eq ptr %39, null, !dbg !2304
  br i1 %40, label %gep.throw, label %deref.next22, !dbg !2304

deref.next22:                                     ; preds = %gep.next21
  %41 = load i64, ptr %39, align 8, !dbg !2304
    #dbg_value(i64 %base, !2245, !DIExpression(), !2305)
    #dbg_value(ptr %29, !2247, !DIExpression(), !2306)
  %42 = icmp eq ptr %29, null, !dbg !2307
  br i1 %42, label %gep.throw, label %gep.next23, !dbg !2307

gep.next23:                                       ; preds = %deref.next22
  %43 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 2, !dbg !2307
  %44 = icmp eq ptr %43, null, !dbg !2307
  br i1 %44, label %gep.throw, label %deref.next24, !dbg !2307

deref.next24:                                     ; preds = %gep.next23
  %45 = load i64, ptr %43, align 8, !dbg !2307
  %46 = add i64 %base, %45, !dbg !2308
  call void @runtime.printlock(ptr undef), !dbg !2309
  call void @runtime.printstring(ptr @"runtime$string.23", i64 11, ptr undef), !dbg !2309
  call void @runtime.printspace(ptr undef), !dbg !2309
  call void @runtime.printptr(i64 %41, ptr undef), !dbg !2309
  call void @runtime.printspace(ptr undef), !dbg !2309
  call void @runtime.printstring(ptr @"runtime$string.24", i64 4, ptr undef), !dbg !2309
  call void @runtime.printspace(ptr undef), !dbg !2309
  call void @runtime.printptr(i64 %46, ptr undef), !dbg !2309
  call void @runtime.printnl(ptr undef), !dbg !2309
  call void @runtime.printunlock(ptr undef), !dbg !2309
  br label %if.done8, !dbg !2263

if.done8:                                         ; preds = %deref.next24, %switch.body6
    #dbg_value(i64 %base, !2245, !DIExpression(), !2310)
    #dbg_value(ptr %29, !2247, !DIExpression(), !2311)
  %47 = icmp eq ptr %29, null, !dbg !2312
  br i1 %47, label %gep.throw, label %gep.next25, !dbg !2312

gep.next25:                                       ; preds = %if.done8
  %48 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 0, !dbg !2312
  %49 = icmp eq ptr %48, null, !dbg !2312
  br i1 %49, label %gep.throw, label %deref.next26, !dbg !2312

deref.next26:                                     ; preds = %gep.next25
  %50 = load i64, ptr %48, align 8, !dbg !2312
  %51 = add i64 %base, %50, !dbg !2313
  %52 = inttoptr i64 %51 to ptr, !dbg !2314
    #dbg_value(ptr %52, !2257, !DIExpression(), !2315)
    #dbg_value(ptr %52, !2257, !DIExpression(), !2316)
    #dbg_value(i64 %base, !2245, !DIExpression(), !2317)
    #dbg_value(ptr %29, !2247, !DIExpression(), !2318)
  %53 = icmp eq ptr %29, null, !dbg !2319
  br i1 %53, label %gep.throw, label %gep.next27, !dbg !2319

gep.next27:                                       ; preds = %deref.next26
  %54 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 2, !dbg !2319
  %55 = icmp eq ptr %54, null, !dbg !2319
  br i1 %55, label %gep.throw, label %deref.next28, !dbg !2319

deref.next28:                                     ; preds = %gep.next27
  %56 = load i64, ptr %54, align 8, !dbg !2319
  %57 = add i64 %base, %56, !dbg !2320
  store i64 %57, ptr %52, align 8, !dbg !2321
  br label %switch.done9, !dbg !2263

switch.done9:                                     ; preds = %deref.next30, %switch.next10, %deref.next28
    #dbg_value(ptr %29, !2247, !DIExpression(), !2322)
    #dbg_value(ptr %29, !2259, !DIExpression(), !2323)
    #dbg_value(ptr %29, !2259, !DIExpression(), !2324)
  %58 = getelementptr i8, ptr %29, i64 24, !dbg !2325
    #dbg_value(ptr %58, !2259, !DIExpression(), !2326)
    #dbg_value(ptr %58, !2259, !DIExpression(), !2327)
    #dbg_value(ptr %58, !2247, !DIExpression(), !2328)
  %59 = sub i64 %30, 1, !dbg !2329
    #dbg_value(i64 %59, !2255, !DIExpression(), !2329)
  br label %for.loop4, !dbg !2263

switch.next10:                                    ; preds = %deref.next20
  br i1 false, label %if.then11, label %switch.done9, !dbg !2263

if.then11:                                        ; preds = %switch.next10
    #dbg_value(ptr %29, !2247, !DIExpression(), !2330)
  %60 = icmp eq ptr %29, null, !dbg !2331
  br i1 %60, label %gep.throw, label %gep.next29, !dbg !2331

gep.next29:                                       ; preds = %if.then11
  %61 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 1, !dbg !2331
  %62 = icmp eq ptr %61, null, !dbg !2331
  br i1 %62, label %gep.throw, label %deref.next30, !dbg !2331

deref.next30:                                     ; preds = %gep.next29
  %63 = load i64, ptr %61, align 8, !dbg !2331
  call void @runtime.printlock(ptr undef), !dbg !2332
  call void @runtime.printstring(ptr @"runtime$string.25", i64 24, ptr undef), !dbg !2332
  call void @runtime.printspace(ptr undef), !dbg !2332
  call void @runtime.printuint64(i64 %63, ptr undef), !dbg !2332
  call void @runtime.printnl(ptr undef), !dbg !2332
  call void @runtime.printunlock(ptr undef), !dbg !2332
  br label %switch.done9, !dbg !2263

for.done12:                                       ; preds = %cond.true, %for.loop4
  ret void, !dbg !2333

gep.throw:                                        ; preds = %gep.next29, %if.then11, %gep.next27, %deref.next26, %gep.next25, %if.done8, %gep.next23, %deref.next22, %gep.next21, %if.then7, %gep.next19, %for.body5, %gep.next17, %switch.body1, %gep.next15, %switch.body, %gep.next13, %for.body, %gep.next, %for.loop
  call void @runtime.nilPanic(ptr undef), !dbg !2268
  unreachable, !dbg !2268
}

; Function Attrs: nounwind
define internal void @runtime.printlock(ptr %context) unnamed_addr #0 !dbg !2334 {
entry:
  ret void, !dbg !2335
}

; Function Attrs: nounwind
define internal void @runtime.printspace(ptr %context) unnamed_addr #0 !dbg !2336 {
entry:
  call void @runtime.putchar(i8 32, ptr undef), !dbg !2337
  ret void, !dbg !2338
}

; Function Attrs: nounwind
define internal void @runtime.printunlock(ptr %context) unnamed_addr #0 !dbg !2339 {
entry:
  ret void, !dbg !2340
}

; Function Attrs: nounwind
define double @fminimum(double %x, double %y) #0 !dbg !2341 {
entry:
    #dbg_value(double %x, !2345, !DIExpression(), !2347)
    #dbg_value(double %y, !2346, !DIExpression(), !2347)
    #dbg_value(double %x, !2345, !DIExpression(), !2348)
    #dbg_value(double %y, !2346, !DIExpression(), !2349)
  %0 = call double @runtime.minimumFloat64(double %x, double %y, ptr undef), !dbg !2350
  ret double %0, !dbg !2351
}

; Function Attrs: nounwind
define internal double @runtime.minimumFloat64(double %x, double %y, ptr %context) unnamed_addr #0 !dbg !2352 {
entry:
    #dbg_value(double %x, !2354, !DIExpression(), !2356)
    #dbg_value(double %y, !2355, !DIExpression(), !2356)
    #dbg_value(double %x, !2354, !DIExpression(), !2357)
    #dbg_value(double %y, !2355, !DIExpression(), !2358)
  %0 = call double @"runtime.minimumFloat[basic:float64,basic:int64]"(double %x, double %y, i64 9218868437227405313, i64 9223372036854775807, ptr undef), !dbg !2359
  ret double %0, !dbg !2360
}

; Function Attrs: nounwind
define internal double @"runtime.minimumFloat[basic:float64,basic:int64]"(double %x, double %y, i64 %minPosNaN, i64 %magMask, ptr %context) unnamed_addr #0 !dbg !2361 {
entry:
    #dbg_value(double %x, !2365, !DIExpression(), !2371)
    #dbg_value(double %y, !2366, !DIExpression(), !2371)
    #dbg_value(i64 %minPosNaN, !2367, !DIExpression(), !2371)
    #dbg_value(i64 %magMask, !2368, !DIExpression(), !2371)
  %x6 = call align 8 ptr @runtime.alloc(i64 8, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2372
  store double %x, ptr %x6, align 8, !dbg !2372
  %y7 = call align 8 ptr @runtime.alloc(i64 8, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2373
  store double %y, ptr %y7, align 8, !dbg !2373
  %0 = load i64, ptr %x6, align 8, !dbg !2374
    #dbg_value(i64 %0, !2369, !DIExpression(), !2375)
  %1 = load i64, ptr %y7, align 8, !dbg !2376
    #dbg_value(i64 %1, !2370, !DIExpression(), !2377)
    #dbg_value(i64 %0, !2369, !DIExpression(), !2378)
    #dbg_value(i64 %minPosNaN, !2367, !DIExpression(), !2379)
  %2 = icmp sge i64 %0, %minPosNaN, !dbg !2380
  br i1 %2, label %switch.body, label %switch.next, !dbg !2381

switch.body:                                      ; preds = %entry
  %3 = load double, ptr %x6, align 8, !dbg !2382
    #dbg_value(double %3, !2365, !DIExpression(), !2382)
  ret double %3, !dbg !2383

switch.next:                                      ; preds = %entry
    #dbg_value(i64 %1, !2370, !DIExpression(), !2384)
    #dbg_value(i64 %minPosNaN, !2367, !DIExpression(), !2385)
  %4 = icmp sge i64 %1, %minPosNaN, !dbg !2386
  br i1 %4, label %switch.body1, label %switch.next2, !dbg !2381

switch.body1:                                     ; preds = %switch.next
  %5 = load double, ptr %y7, align 8, !dbg !2387
    #dbg_value(double %5, !2366, !DIExpression(), !2387)
  ret double %5, !dbg !2388

switch.next2:                                     ; preds = %switch.next
    #dbg_value(i64 %0, !2369, !DIExpression(), !2389)
  %6 = icmp slt i64 %0, 0, !dbg !2390
  br i1 %6, label %if.then, label %if.done, !dbg !2381

if.then:                                          ; preds = %switch.next2
    #dbg_value(i64 %magMask, !2368, !DIExpression(), !2391)
  %7 = xor i64 %0, %magMask, !dbg !2392
    #dbg_value(i64 %7, !2369, !DIExpression(), !2392)
  br label %if.done, !dbg !2381

if.done:                                          ; preds = %if.then, %switch.next2
  %8 = phi i64 [ %0, %switch.next2 ], [ %7, %if.then ], !dbg !2375
    #dbg_value(i64 %1, !2370, !DIExpression(), !2393)
  %9 = icmp slt i64 %1, 0, !dbg !2394
  br i1 %9, label %if.then3, label %if.done4, !dbg !2381

if.then3:                                         ; preds = %if.done
    #dbg_value(i64 %magMask, !2368, !DIExpression(), !2395)
  %10 = xor i64 %1, %magMask, !dbg !2396
    #dbg_value(i64 %10, !2370, !DIExpression(), !2396)
  br label %if.done4, !dbg !2381

if.done4:                                         ; preds = %if.then3, %if.done
  %11 = phi i64 [ %1, %if.done ], [ %10, %if.then3 ], !dbg !2377
    #dbg_value(i64 %8, !2369, !DIExpression(), !2397)
    #dbg_value(i64 %11, !2370, !DIExpression(), !2398)
  %12 = icmp sle i64 %8, %11, !dbg !2399
  br i1 %12, label %if.then5, label %if.else, !dbg !2381

if.then5:                                         ; preds = %if.done4
  %13 = load double, ptr %x6, align 8, !dbg !2400
    #dbg_value(double %13, !2365, !DIExpression(), !2400)
  ret double %13, !dbg !2401

if.else:                                          ; preds = %if.done4
  %14 = load double, ptr %y7, align 8, !dbg !2402
    #dbg_value(double %14, !2366, !DIExpression(), !2402)
  ret double %14, !dbg !2403
}

; Function Attrs: nounwind
define float @fminimumf(float %x, float %y) #0 !dbg !2404 {
entry:
    #dbg_value(float %x, !2409, !DIExpression(), !2411)
    #dbg_value(float %y, !2410, !DIExpression(), !2411)
    #dbg_value(float %x, !2409, !DIExpression(), !2412)
    #dbg_value(float %y, !2410, !DIExpression(), !2413)
  %0 = call float @runtime.minimumFloat32(float %x, float %y, ptr undef), !dbg !2414
  ret float %0, !dbg !2415
}

; Function Attrs: nounwind
define internal float @runtime.minimumFloat32(float %x, float %y, ptr %context) unnamed_addr #0 !dbg !2416 {
entry:
    #dbg_value(float %x, !2418, !DIExpression(), !2420)
    #dbg_value(float %y, !2419, !DIExpression(), !2420)
    #dbg_value(float %x, !2418, !DIExpression(), !2421)
    #dbg_value(float %y, !2419, !DIExpression(), !2422)
  %0 = call float @"runtime.minimumFloat[basic:float32,basic:int32]"(float %x, float %y, i32 2139095041, i32 2147483647, ptr undef), !dbg !2423
  ret float %0, !dbg !2424
}

; Function Attrs: nounwind
define internal float @"runtime.minimumFloat[basic:float32,basic:int32]"(float %x, float %y, i32 %minPosNaN, i32 %magMask, ptr %context) unnamed_addr #0 !dbg !2425 {
entry:
    #dbg_value(float %x, !2429, !DIExpression(), !2435)
    #dbg_value(float %y, !2430, !DIExpression(), !2435)
    #dbg_value(i32 %minPosNaN, !2431, !DIExpression(), !2435)
    #dbg_value(i32 %magMask, !2432, !DIExpression(), !2435)
  %x6 = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2436
  store float %x, ptr %x6, align 4, !dbg !2436
  %y7 = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2437
  store float %y, ptr %y7, align 4, !dbg !2437
  %0 = load i32, ptr %x6, align 4, !dbg !2438
    #dbg_value(i32 %0, !2433, !DIExpression(), !2439)
  %1 = load i32, ptr %y7, align 4, !dbg !2440
    #dbg_value(i32 %1, !2434, !DIExpression(), !2441)
    #dbg_value(i32 %0, !2433, !DIExpression(), !2442)
    #dbg_value(i32 %minPosNaN, !2431, !DIExpression(), !2443)
  %2 = icmp sge i32 %0, %minPosNaN, !dbg !2444
  br i1 %2, label %switch.body, label %switch.next, !dbg !2445

switch.body:                                      ; preds = %entry
  %3 = load float, ptr %x6, align 4, !dbg !2446
    #dbg_value(float %3, !2429, !DIExpression(), !2446)
  ret float %3, !dbg !2447

switch.next:                                      ; preds = %entry
    #dbg_value(i32 %1, !2434, !DIExpression(), !2448)
    #dbg_value(i32 %minPosNaN, !2431, !DIExpression(), !2449)
  %4 = icmp sge i32 %1, %minPosNaN, !dbg !2450
  br i1 %4, label %switch.body1, label %switch.next2, !dbg !2445

switch.body1:                                     ; preds = %switch.next
  %5 = load float, ptr %y7, align 4, !dbg !2451
    #dbg_value(float %5, !2430, !DIExpression(), !2451)
  ret float %5, !dbg !2452

switch.next2:                                     ; preds = %switch.next
    #dbg_value(i32 %0, !2433, !DIExpression(), !2453)
  %6 = icmp slt i32 %0, 0, !dbg !2454
  br i1 %6, label %if.then, label %if.done, !dbg !2445

if.then:                                          ; preds = %switch.next2
    #dbg_value(i32 %magMask, !2432, !DIExpression(), !2455)
  %7 = xor i32 %0, %magMask, !dbg !2456
    #dbg_value(i32 %7, !2433, !DIExpression(), !2456)
  br label %if.done, !dbg !2445

if.done:                                          ; preds = %if.then, %switch.next2
  %8 = phi i32 [ %0, %switch.next2 ], [ %7, %if.then ], !dbg !2439
    #dbg_value(i32 %1, !2434, !DIExpression(), !2457)
  %9 = icmp slt i32 %1, 0, !dbg !2458
  br i1 %9, label %if.then3, label %if.done4, !dbg !2445

if.then3:                                         ; preds = %if.done
    #dbg_value(i32 %magMask, !2432, !DIExpression(), !2459)
  %10 = xor i32 %1, %magMask, !dbg !2460
    #dbg_value(i32 %10, !2434, !DIExpression(), !2460)
  br label %if.done4, !dbg !2445

if.done4:                                         ; preds = %if.then3, %if.done
  %11 = phi i32 [ %1, %if.done ], [ %10, %if.then3 ], !dbg !2441
    #dbg_value(i32 %8, !2433, !DIExpression(), !2461)
    #dbg_value(i32 %11, !2434, !DIExpression(), !2462)
  %12 = icmp sle i32 %8, %11, !dbg !2463
  br i1 %12, label %if.then5, label %if.else, !dbg !2445

if.then5:                                         ; preds = %if.done4
  %13 = load float, ptr %x6, align 4, !dbg !2464
    #dbg_value(float %13, !2429, !DIExpression(), !2464)
  ret float %13, !dbg !2465

if.else:                                          ; preds = %if.done4
  %14 = load float, ptr %y7, align 4, !dbg !2466
    #dbg_value(float %14, !2430, !DIExpression(), !2466)
  ret float %14, !dbg !2467
}

; Function Attrs: nounwind
define double @fmaximum(double %x, double %y) #0 !dbg !2468 {
entry:
    #dbg_value(double %x, !2470, !DIExpression(), !2472)
    #dbg_value(double %y, !2471, !DIExpression(), !2472)
    #dbg_value(double %x, !2470, !DIExpression(), !2473)
    #dbg_value(double %y, !2471, !DIExpression(), !2474)
  %0 = call double @runtime.maximumFloat64(double %x, double %y, ptr undef), !dbg !2475
  ret double %0, !dbg !2476
}

; Function Attrs: nounwind
define internal double @runtime.maximumFloat64(double %x, double %y, ptr %context) unnamed_addr #0 !dbg !2477 {
entry:
    #dbg_value(double %x, !2479, !DIExpression(), !2481)
    #dbg_value(double %y, !2480, !DIExpression(), !2481)
    #dbg_value(double %x, !2479, !DIExpression(), !2482)
    #dbg_value(double %y, !2480, !DIExpression(), !2483)
  %0 = call double @"runtime.maximumFloat[basic:float64,basic:int64]"(double %x, double %y, i64 9218868437227405313, i64 9223372036854775807, ptr undef), !dbg !2484
  ret double %0, !dbg !2485
}

; Function Attrs: nounwind
define internal double @"runtime.maximumFloat[basic:float64,basic:int64]"(double %x, double %y, i64 %minPosNaN, i64 %magMask, ptr %context) unnamed_addr #0 !dbg !2486 {
entry:
    #dbg_value(double %x, !2488, !DIExpression(), !2495)
    #dbg_value(double %y, !2489, !DIExpression(), !2495)
    #dbg_value(i64 %minPosNaN, !2490, !DIExpression(), !2495)
    #dbg_value(i64 %magMask, !2491, !DIExpression(), !2495)
  %x6 = call align 8 ptr @runtime.alloc(i64 8, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2496
  store double %x, ptr %x6, align 8, !dbg !2496
  %y7 = call align 8 ptr @runtime.alloc(i64 8, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2497
  store double %y, ptr %y7, align 8, !dbg !2497
  %0 = load i64, ptr %x6, align 8, !dbg !2498
    #dbg_value(i64 %0, !2492, !DIExpression(), !2499)
  %1 = load i64, ptr %y7, align 8, !dbg !2500
    #dbg_value(i64 %1, !2493, !DIExpression(), !2501)
    #dbg_value(i64 %0, !2492, !DIExpression(), !2502)
  %2 = icmp slt i64 %0, 0, !dbg !2503
  br i1 %2, label %if.then, label %if.done, !dbg !2504

if.then:                                          ; preds = %entry
    #dbg_value(i64 %magMask, !2491, !DIExpression(), !2505)
  %3 = xor i64 %0, %magMask, !dbg !2506
    #dbg_value(i64 %3, !2492, !DIExpression(), !2506)
  br label %if.done, !dbg !2504

if.done:                                          ; preds = %if.then, %entry
  %4 = phi i64 [ %0, %entry ], [ %3, %if.then ], !dbg !2499
    #dbg_value(i64 %1, !2493, !DIExpression(), !2507)
  %5 = icmp slt i64 %1, 0, !dbg !2508
  br i1 %5, label %if.then1, label %if.done2, !dbg !2504

if.then1:                                         ; preds = %if.done
    #dbg_value(i64 %magMask, !2491, !DIExpression(), !2509)
  %6 = xor i64 %1, %magMask, !dbg !2510
    #dbg_value(i64 %6, !2493, !DIExpression(), !2510)
  br label %if.done2, !dbg !2504

if.done2:                                         ; preds = %if.then1, %if.done
  %7 = phi i64 [ %1, %if.done ], [ %6, %if.then1 ], !dbg !2501
    #dbg_value(i64 %minPosNaN, !2490, !DIExpression(), !2511)
  %8 = xor i64 %minPosNaN, -1, !dbg !2512
    #dbg_value(i64 %8, !2494, !DIExpression(), !2513)
    #dbg_value(i64 %4, !2492, !DIExpression(), !2514)
    #dbg_value(i64 %8, !2494, !DIExpression(), !2515)
  %9 = icmp sle i64 %4, %8, !dbg !2516
  br i1 %9, label %switch.body, label %switch.next, !dbg !2504

switch.body:                                      ; preds = %if.done2
  %10 = load double, ptr %x6, align 8, !dbg !2517
    #dbg_value(double %10, !2488, !DIExpression(), !2517)
  ret double %10, !dbg !2518

switch.next:                                      ; preds = %if.done2
    #dbg_value(i64 %7, !2493, !DIExpression(), !2519)
    #dbg_value(i64 %8, !2494, !DIExpression(), !2520)
  %11 = icmp sle i64 %7, %8, !dbg !2521
  br i1 %11, label %switch.body3, label %switch.next4, !dbg !2504

switch.body3:                                     ; preds = %switch.next
  %12 = load double, ptr %y7, align 8, !dbg !2522
    #dbg_value(double %12, !2489, !DIExpression(), !2522)
  ret double %12, !dbg !2523

switch.next4:                                     ; preds = %switch.next
    #dbg_value(i64 %4, !2492, !DIExpression(), !2524)
    #dbg_value(i64 %7, !2493, !DIExpression(), !2525)
  %13 = icmp sge i64 %4, %7, !dbg !2526
  br i1 %13, label %if.then5, label %if.else, !dbg !2504

if.then5:                                         ; preds = %switch.next4
  %14 = load double, ptr %x6, align 8, !dbg !2527
    #dbg_value(double %14, !2488, !DIExpression(), !2527)
  ret double %14, !dbg !2528

if.else:                                          ; preds = %switch.next4
  %15 = load double, ptr %y7, align 8, !dbg !2529
    #dbg_value(double %15, !2489, !DIExpression(), !2529)
  ret double %15, !dbg !2530
}

; Function Attrs: nounwind
define float @fmaximumf(float %x, float %y) #0 !dbg !2531 {
entry:
    #dbg_value(float %x, !2533, !DIExpression(), !2535)
    #dbg_value(float %y, !2534, !DIExpression(), !2535)
    #dbg_value(float %x, !2533, !DIExpression(), !2536)
    #dbg_value(float %y, !2534, !DIExpression(), !2537)
  %0 = call float @runtime.maximumFloat32(float %x, float %y, ptr undef), !dbg !2538
  ret float %0, !dbg !2539
}

; Function Attrs: nounwind
define internal float @runtime.maximumFloat32(float %x, float %y, ptr %context) unnamed_addr #0 !dbg !2540 {
entry:
    #dbg_value(float %x, !2542, !DIExpression(), !2544)
    #dbg_value(float %y, !2543, !DIExpression(), !2544)
    #dbg_value(float %x, !2542, !DIExpression(), !2545)
    #dbg_value(float %y, !2543, !DIExpression(), !2546)
  %0 = call float @"runtime.maximumFloat[basic:float32,basic:int32]"(float %x, float %y, i32 2139095041, i32 2147483647, ptr undef), !dbg !2547
  ret float %0, !dbg !2548
}

; Function Attrs: nounwind
define internal float @"runtime.maximumFloat[basic:float32,basic:int32]"(float %x, float %y, i32 %minPosNaN, i32 %magMask, ptr %context) unnamed_addr #0 !dbg !2549 {
entry:
    #dbg_value(float %x, !2551, !DIExpression(), !2558)
    #dbg_value(float %y, !2552, !DIExpression(), !2558)
    #dbg_value(i32 %minPosNaN, !2553, !DIExpression(), !2558)
    #dbg_value(i32 %magMask, !2554, !DIExpression(), !2558)
  %x6 = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2559
  store float %x, ptr %x6, align 4, !dbg !2559
  %y7 = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2560
  store float %y, ptr %y7, align 4, !dbg !2560
  %0 = load i32, ptr %x6, align 4, !dbg !2561
    #dbg_value(i32 %0, !2555, !DIExpression(), !2562)
  %1 = load i32, ptr %y7, align 4, !dbg !2563
    #dbg_value(i32 %1, !2556, !DIExpression(), !2564)
    #dbg_value(i32 %0, !2555, !DIExpression(), !2565)
  %2 = icmp slt i32 %0, 0, !dbg !2566
  br i1 %2, label %if.then, label %if.done, !dbg !2567

if.then:                                          ; preds = %entry
    #dbg_value(i32 %magMask, !2554, !DIExpression(), !2568)
  %3 = xor i32 %0, %magMask, !dbg !2569
    #dbg_value(i32 %3, !2555, !DIExpression(), !2569)
  br label %if.done, !dbg !2567

if.done:                                          ; preds = %if.then, %entry
  %4 = phi i32 [ %0, %entry ], [ %3, %if.then ], !dbg !2562
    #dbg_value(i32 %1, !2556, !DIExpression(), !2570)
  %5 = icmp slt i32 %1, 0, !dbg !2571
  br i1 %5, label %if.then1, label %if.done2, !dbg !2567

if.then1:                                         ; preds = %if.done
    #dbg_value(i32 %magMask, !2554, !DIExpression(), !2572)
  %6 = xor i32 %1, %magMask, !dbg !2573
    #dbg_value(i32 %6, !2556, !DIExpression(), !2573)
  br label %if.done2, !dbg !2567

if.done2:                                         ; preds = %if.then1, %if.done
  %7 = phi i32 [ %1, %if.done ], [ %6, %if.then1 ], !dbg !2564
    #dbg_value(i32 %minPosNaN, !2553, !DIExpression(), !2574)
  %8 = xor i32 %minPosNaN, -1, !dbg !2575
    #dbg_value(i32 %8, !2557, !DIExpression(), !2576)
    #dbg_value(i32 %4, !2555, !DIExpression(), !2577)
    #dbg_value(i32 %8, !2557, !DIExpression(), !2578)
  %9 = icmp sle i32 %4, %8, !dbg !2579
  br i1 %9, label %switch.body, label %switch.next, !dbg !2567

switch.body:                                      ; preds = %if.done2
  %10 = load float, ptr %x6, align 4, !dbg !2580
    #dbg_value(float %10, !2551, !DIExpression(), !2580)
  ret float %10, !dbg !2581

switch.next:                                      ; preds = %if.done2
    #dbg_value(i32 %7, !2556, !DIExpression(), !2582)
    #dbg_value(i32 %8, !2557, !DIExpression(), !2583)
  %11 = icmp sle i32 %7, %8, !dbg !2584
  br i1 %11, label %switch.body3, label %switch.next4, !dbg !2567

switch.body3:                                     ; preds = %switch.next
  %12 = load float, ptr %y7, align 4, !dbg !2585
    #dbg_value(float %12, !2552, !DIExpression(), !2585)
  ret float %12, !dbg !2586

switch.next4:                                     ; preds = %switch.next
    #dbg_value(i32 %4, !2555, !DIExpression(), !2587)
    #dbg_value(i32 %7, !2556, !DIExpression(), !2588)
  %13 = icmp sge i32 %4, %7, !dbg !2589
  br i1 %13, label %if.then5, label %if.else, !dbg !2567

if.then5:                                         ; preds = %switch.next4
  %14 = load float, ptr %x6, align 4, !dbg !2590
    #dbg_value(float %14, !2551, !DIExpression(), !2590)
  ret float %14, !dbg !2591

if.else:                                          ; preds = %switch.next4
  %15 = load float, ptr %y7, align 4, !dbg !2592
    #dbg_value(float %15, !2552, !DIExpression(), !2592)
  ret float %15, !dbg !2593
}

; Function Attrs: nounwind
define internal void @runtime.free(ptr %ptr, ptr %context) unnamed_addr #0 !dbg !2594 {
entry:
    #dbg_value(ptr %ptr, !2598, !DIExpression(), !2599)
  ret void, !dbg !2600
}

; Function Attrs: nounwind
define internal void @runtime.initHeap(ptr %context) unnamed_addr #0 !dbg !2601 {
entry:
  ret void, !dbg !2602
}

; Function Attrs: nounwind
define i64 @main(i32 %argc, ptr captures(none) dereferenceable_or_null(8) %argv) #0 !dbg !2603 {
entry:
    #dbg_value(i32 %argc, !2607, !DIExpression(), !2612)
    #dbg_value(ptr %argv, !2608, !DIExpression(), !2612)
  br i1 false, label %if.then, label %if.done, !dbg !2613

if.then:                                          ; preds = %entry
  call void @runtime.allocateHeap(ptr undef), !dbg !2614
  br label %if.done, !dbg !2613

if.done:                                          ; preds = %if.then, %entry
    #dbg_value(i32 %argc, !2607, !DIExpression(), !2615)
  store i32 %argc, ptr @runtime.main_argc, align 4, !dbg !2616
    #dbg_value(i32 %argc, !2609, !DIExpression(), !2616)
    #dbg_value(ptr %argv, !2608, !DIExpression(), !2617)
  store ptr %argv, ptr @runtime.main_argv, align 8, !dbg !2618
    #dbg_value(ptr %argv, !2610, !DIExpression(), !2618)
  call void @tinygo_register_fatal_signals(), !dbg !2619
  %0 = call i64 @runtime.getCurrentStackPointer(ptr undef), !dbg !2620
  store i64 %0, ptr @runtime.stackTop, align 8, !dbg !2621
    #dbg_value(i64 %0, !2611, !DIExpression(), !2621)
  call void @runtime.runMain(ptr undef), !dbg !2622
  ret i64 0, !dbg !2623
}

; Function Attrs: nounwind
define internal void @runtime.allocateHeap(ptr %context) unnamed_addr #0 !dbg !2624 {
entry:
  store i64 1073741824, ptr @runtime.heapMaxSize, align 8, !dbg !2631
    #dbg_value(i64 1073741824, !2626, !DIExpression(), !2631)
  br label %for.body, !dbg !2632

for.body:                                         ; preds = %if.then1, %if.then, %entry
  %0 = load i64, ptr @runtime.heapMaxSize, align 8, !dbg !2633
    #dbg_value(i64 %0, !2626, !DIExpression(), !2633)
  %1 = call ptr @mmap(ptr null, i64 %0, i64 3, i64 4098, i64 -1, i64 0), !dbg !2634
    #dbg_value(ptr %1, !2627, !DIExpression(), !2635)
    #dbg_value(ptr %1, !2627, !DIExpression(), !2636)
  %2 = icmp eq ptr %1, inttoptr (i64 -1 to ptr), !dbg !2637
  br i1 %2, label %if.then, label %if.done, !dbg !2632

if.then:                                          ; preds = %for.body
  %3 = load i64, ptr @runtime.heapMaxSize, align 8, !dbg !2638
  %4 = udiv i64 %3, 2, !dbg !2638
  store i64 %4, ptr @runtime.heapMaxSize, align 8, !dbg !2638
    #dbg_value(i64 %4, !2626, !DIExpression(), !2638)
  %5 = load i64, ptr @runtime.heapMaxSize, align 8, !dbg !2639
    #dbg_value(i64 %5, !2626, !DIExpression(), !2639)
  %6 = icmp ult i64 %5, 4096, !dbg !2640
  br i1 %6, label %if.then1, label %for.body, !dbg !2632

if.then1:                                         ; preds = %if.then
  call void @runtime.runtimeFatal(ptr @"runtime$string.98", i64 27, ptr undef), !dbg !2641
  br label %for.body, !dbg !2632

if.done:                                          ; preds = %for.body
    #dbg_value(ptr %1, !2627, !DIExpression(), !2642)
  %7 = ptrtoint ptr %1 to i64, !dbg !2643
  store i64 %7, ptr @runtime.heapStart, align 8, !dbg !2644
    #dbg_value(i64 %7, !2628, !DIExpression(), !2644)
  %8 = load i64, ptr @runtime.heapStart, align 8, !dbg !2645
    #dbg_value(i64 %8, !2628, !DIExpression(), !2645)
  %9 = load i64, ptr @runtime.heapSize, align 8, !dbg !2646
    #dbg_value(i64 %9, !2629, !DIExpression(), !2646)
  %10 = add i64 %8, %9, !dbg !2647
  store i64 %10, ptr @runtime.heapEnd, align 8, !dbg !2648
    #dbg_value(i64 %10, !2630, !DIExpression(), !2648)
  ret void, !dbg !2649
}

declare void @tinygo_register_fatal_signals() #2

; Function Attrs: noinline nounwind
define internal void @runtime.runMain(ptr %context) unnamed_addr #9 !dbg !2650 {
entry:
  call void @runtime.run(ptr undef), !dbg !2651
  ret void, !dbg !2652
}

; Function Attrs: nounwind
define internal void @runtime.run(ptr %context) unnamed_addr #0 !dbg !2653 {
entry:
  call void @runtime.initRand(ptr undef), !dbg !2656
  call void @runtime.initHeap(ptr undef), !dbg !2657
  call void @runtime.initAll(ptr undef), !dbg !2658
  call void @main.main(ptr undef), !dbg !2659
  store i1 true, ptr @runtime.mainExited, align 1, !dbg !2660
    #dbg_value(i1 true, !2655, !DIExpression(), !2660)
  ret void, !dbg !2661
}

define internal void @runtime.initAll(ptr %context) unnamed_addr #2 !dbg !2662 {
entry:
  ret void, !dbg !2663
}

declare ptr @mmap(ptr captures(none), i64, i64, i64, i64, i64) #2

; Function Attrs: nounwind
define void @tinygo_sigpanic() #0 !dbg !2664 {
entry:
  %0 = load i32, ptr @tinygo_caught_signal, align 4, !dbg !2668
    #dbg_value(i32 %0, !2666, !DIExpression(), !2668)
    #dbg_value(i32 %0, !2667, !DIExpression(), !2669)
    #dbg_value(i32 %0, !2667, !DIExpression(), !2670)
  %1 = icmp eq i32 %0, 11, !dbg !2671
  br i1 %1, label %switch.body, label %switch.next, !dbg !2672

switch.body:                                      ; preds = %switch.next, %entry
  call void @runtime.runtimePanic(ptr @"reflect/types.type:named:runtime.plainError", ptr @"runtime$pack.88", ptr undef), !dbg !2673
  br label %switch.done, !dbg !2672

switch.done:                                      ; preds = %switch.next3, %switch.body2, %switch.body
  ret void, !dbg !2674

switch.next:                                      ; preds = %entry
  %2 = icmp eq i32 %0, 10, !dbg !2675
  br i1 %2, label %switch.body, label %switch.next1, !dbg !2672

switch.next1:                                     ; preds = %switch.next
  %3 = icmp eq i32 %0, 8, !dbg !2676
  br i1 %3, label %switch.body2, label %switch.next3, !dbg !2672

switch.body2:                                     ; preds = %switch.next1
  call void @runtime.runtimePanic(ptr @"reflect/types.type:named:runtime.plainError", ptr @"runtime$pack.90", ptr undef), !dbg !2677
  br label %switch.done, !dbg !2672

switch.next3:                                     ; preds = %switch.next1
  call void @runtime.runtimeFatal(ptr @"runtime$string.91", i64 6, ptr undef), !dbg !2678
  br label %switch.done, !dbg !2672
}

; Function Attrs: nounwind
define void @tinygo_handle_fatal_signal(i32 %sig, i64 %addr) #0 !dbg !2679 {
entry:
    #dbg_value(i32 %sig, !2683, !DIExpression(), !2685)
    #dbg_value(i64 %addr, !2684, !DIExpression(), !2685)
  br i1 true, label %if.then, label %if.done, !dbg !2686

if.then:                                          ; preds = %entry
  call void @llvm.trap(), !dbg !2687
  br label %if.done, !dbg !2686

if.done:                                          ; preds = %if.then, %entry
    #dbg_value(i64 %addr, !2684, !DIExpression(), !2688)
  %0 = icmp ne i64 %addr, 0, !dbg !2689
  br i1 %0, label %if.then1, label %if.else, !dbg !2686

if.then1:                                         ; preds = %if.done
  call void @runtime.printstring(ptr @"runtime$string.92", i64 24, ptr undef), !dbg !2690
    #dbg_value(i64 %addr, !2684, !DIExpression(), !2691)
  call void @runtime.printptr(i64 %addr, ptr undef), !dbg !2692
  br label %if.done2, !dbg !2686

if.done2:                                         ; preds = %if.else, %if.then1
  call void @runtime.printstring(ptr @"runtime$string.93", i64 16, ptr undef), !dbg !2693
    #dbg_value(i32 %sig, !2683, !DIExpression(), !2694)
  %1 = icmp eq i32 %sig, 10, !dbg !2695
  br i1 %1, label %switch.body, label %switch.next, !dbg !2686

switch.body:                                      ; preds = %if.done2
  call void @runtime.printlock(ptr undef), !dbg !2696
  call void @runtime.printstring(ptr @"runtime$string.94", i64 6, ptr undef), !dbg !2696
  call void @runtime.printnl(ptr undef), !dbg !2696
  call void @runtime.printunlock(ptr undef), !dbg !2696
  br label %switch.done, !dbg !2686

switch.done:                                      ; preds = %switch.next6, %switch.body5, %switch.body3, %switch.body
    #dbg_value(i32 %sig, !2683, !DIExpression(), !2697)
  call void @raise(i32 %sig), !dbg !2698
  ret void, !dbg !2699

switch.next:                                      ; preds = %if.done2
  %2 = icmp eq i32 %sig, 4, !dbg !2700
  br i1 %2, label %switch.body3, label %switch.next4, !dbg !2686

switch.body3:                                     ; preds = %switch.next
  call void @runtime.printlock(ptr undef), !dbg !2701
  call void @runtime.printstring(ptr @"runtime$string.95", i64 6, ptr undef), !dbg !2701
  call void @runtime.printnl(ptr undef), !dbg !2701
  call void @runtime.printunlock(ptr undef), !dbg !2701
  br label %switch.done, !dbg !2686

switch.next4:                                     ; preds = %switch.next
  %3 = icmp eq i32 %sig, 11, !dbg !2702
  br i1 %3, label %switch.body5, label %switch.next6, !dbg !2686

switch.body5:                                     ; preds = %switch.next4
  call void @runtime.printlock(ptr undef), !dbg !2703
  call void @runtime.printstring(ptr @"runtime$string.96", i64 7, ptr undef), !dbg !2703
  call void @runtime.printnl(ptr undef), !dbg !2703
  call void @runtime.printunlock(ptr undef), !dbg !2703
  br label %switch.done, !dbg !2686

switch.next6:                                     ; preds = %switch.next4
    #dbg_value(i32 %sig, !2683, !DIExpression(), !2704)
  call void @runtime.printlock(ptr undef), !dbg !2705
  call void @runtime.printint32(i32 %sig, ptr undef), !dbg !2705
  call void @runtime.printnl(ptr undef), !dbg !2705
  call void @runtime.printunlock(ptr undef), !dbg !2705
  br label %switch.done, !dbg !2686

if.else:                                          ; preds = %if.done
  call void @runtime.printstring(ptr @"runtime$string.97", i64 20, ptr undef), !dbg !2706
  br label %if.done2, !dbg !2686
}

declare void @raise(i32) #2

; Function Attrs: nounwind
define void @tinygo_signal_handler(i32 %s) #0 !dbg !2707 {
entry:
    #dbg_value(i32 %s, !2709, !DIExpression(), !2710)
    #dbg_value(i32 %s, !2709, !DIExpression(), !2711)
  %shift.overflow = icmp uge i32 %s, 32, !dbg !2712
  %0 = shl i32 1, %s, !dbg !2712
  %shift.result = select i1 %shift.overflow, i32 0, i32 %0, !dbg !2712
  %1 = call i32 @"(*sync/atomic.Uint32).Or"(ptr @runtime.receivedSignals, i32 %shift.result, ptr undef), !dbg !2713
  %2 = call i32 @"(*sync/atomic.Uint32).Swap"(ptr @runtime.signalFutex, i32 1, ptr undef), !dbg !2714
  %3 = icmp eq i32 %2, 0, !dbg !2715
  br i1 %3, label %if.then, label %if.done, !dbg !2716

if.then:                                          ; preds = %entry
  call void @"(*internal/futex.Futex).WakeAll"(ptr @runtime.signalFutex, ptr undef), !dbg !2717
  br label %if.done, !dbg !2716

if.done:                                          ; preds = %if.then, %entry
  ret void, !dbg !2718
}

; Function Attrs: nounwind
define i32 @handle_connect(ptr captures(none) %ctx) #0 !dbg !2719 {
entry:
    #dbg_value(ptr %ctx, !2721, !DIExpression(), !2742)
    #dbg_value(ptr %ctx, !2721, !DIExpression(), !2743)
    #dbg_value(ptr %ctx, !2722, !DIExpression(), !2744)
    #dbg_value(ptr %ctx, !2722, !DIExpression(), !2745)
  %complit9 = alloca [4 x i8], align 1, !dbg !2746
  %complit = alloca %main.connectEvent, align 8, !dbg !2746
  %0 = icmp eq ptr %ctx, null, !dbg !2746
  br i1 %0, label %if.then, label %cond.false, !dbg !2747

if.then:                                          ; preds = %deref.next, %entry
  ret i32 0, !dbg !2748

cond.false:                                       ; preds = %entry
    #dbg_value(ptr %ctx, !2722, !DIExpression(), !2749)
  %1 = getelementptr inbounds %main.tpConnectArgs, ptr %ctx, i32 0, i32 1, !dbg !2750
  %2 = icmp eq ptr %1, null, !dbg !2750
  br i1 %2, label %deref.throw, label %deref.next, !dbg !2750

deref.next:                                       ; preds = %cond.false
  %3 = load i64, ptr %1, align 8, !dbg !2750
  %4 = icmp eq i64 %3, 0, !dbg !2751
  br i1 %4, label %if.then, label %if.done, !dbg !2747

if.done:                                          ; preds = %deref.next
  %sa = call align 4 ptr @runtime.alloc(i64 16, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2752
    #dbg_value(ptr %ctx, !2722, !DIExpression(), !2753)
  %5 = getelementptr inbounds %main.tpConnectArgs, ptr %ctx, i32 0, i32 1, !dbg !2754
  %6 = icmp eq ptr %5, null, !dbg !2754
  br i1 %6, label %deref.throw, label %deref.next5, !dbg !2754

deref.next5:                                      ; preds = %if.done
  %7 = load i64, ptr %5, align 8, !dbg !2754
  %8 = inttoptr i64 %7 to ptr, !dbg !2755
  %9 = call i64 @main.bpfProbeReadUser(ptr %sa, i32 16, ptr %8, ptr undef), !dbg !2756
  %10 = icmp ne i64 %9, 0, !dbg !2757
  br i1 %10, label %if.then1, label %if.done2, !dbg !2747

if.then1:                                         ; preds = %deref.next5
  ret i32 0, !dbg !2758

if.done2:                                         ; preds = %deref.next5
  %11 = getelementptr inbounds %main.sockaddrIn, ptr %sa, i32 0, i32 0, !dbg !2759
  %12 = icmp eq ptr %11, null, !dbg !2759
  br i1 %12, label %deref.throw, label %deref.next6, !dbg !2759

deref.next6:                                      ; preds = %if.done2
  %13 = load i16, ptr %11, align 2, !dbg !2759
  %14 = icmp ne i16 %13, 2, !dbg !2760
  br i1 %14, label %if.then3, label %if.done4, !dbg !2747

if.then3:                                         ; preds = %deref.next6
  ret i32 0, !dbg !2761

if.done4:                                         ; preds = %deref.next6
  %15 = call i64 @main.bpfGetCurrentPidTgid(ptr undef), !dbg !2762
  %16 = lshr i64 %15, 32, !dbg !2763
  %shift.result = select i1 false, i64 0, i64 %16, !dbg !2763
  %17 = trunc i64 %shift.result to i32, !dbg !2764
    #dbg_value(i32 %17, !2730, !DIExpression(), !2765)
  %ev = call align 4 ptr @runtime.alloc(i64 16, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2766
  store %main.connectEvent zeroinitializer, ptr %complit, align 4, !dbg !2746
  %18 = getelementptr inbounds %main.connectEvent, ptr %complit, i32 0, i32 0, !dbg !2767
    #dbg_value(i32 %17, !2730, !DIExpression(), !2768)
  %19 = getelementptr inbounds %main.connectEvent, ptr %complit, i32 0, i32 1, !dbg !2769
  %20 = getelementptr inbounds %main.sockaddrIn, ptr %sa, i32 0, i32 2, !dbg !2770
  %21 = icmp eq ptr %20, null, !dbg !2770
  br i1 %21, label %deref.throw, label %deref.next7, !dbg !2770

deref.next7:                                      ; preds = %if.done4
  %22 = load i32, ptr %20, align 4, !dbg !2770
  %23 = getelementptr inbounds %main.connectEvent, ptr %complit, i32 0, i32 2, !dbg !2771
  %24 = getelementptr inbounds %main.sockaddrIn, ptr %sa, i32 0, i32 1, !dbg !2772
  %25 = icmp eq ptr %24, null, !dbg !2772
  br i1 %25, label %deref.throw, label %deref.next8, !dbg !2772

deref.next8:                                      ; preds = %deref.next7
  %26 = load i16, ptr %24, align 2, !dbg !2772
  %27 = getelementptr inbounds %main.connectEvent, ptr %complit, i32 0, i32 3, !dbg !2773
  %28 = getelementptr inbounds %main.connectEvent, ptr %complit, i32 0, i32 5, !dbg !2774
  store [4 x i8] zeroinitializer, ptr %complit9, align 1, !dbg !2746
  %29 = getelementptr inbounds [4 x i8], ptr %complit9, i32 0, i64 0, !dbg !2775
  %30 = getelementptr inbounds [4 x i8], ptr %complit9, i32 0, i64 1, !dbg !2775
  %31 = getelementptr inbounds [4 x i8], ptr %complit9, i32 0, i64 2, !dbg !2775
  %32 = getelementptr inbounds [4 x i8], ptr %complit9, i32 0, i64 3, !dbg !2775
  store i8 116, ptr %29, align 1, !dbg !2776
  store i8 99, ptr %30, align 1, !dbg !2777
  store i8 112, ptr %31, align 1, !dbg !2778
  store i8 52, ptr %32, align 1, !dbg !2779
  %33 = load [4 x i8], ptr %complit9, align 1, !dbg !2775
  %34 = icmp eq ptr %18, null, !dbg !2767
  br i1 %34, label %deref.throw, label %store.next, !dbg !2767

store.next:                                       ; preds = %deref.next8
  store i32 %17, ptr %18, align 4, !dbg !2767
    #dbg_value(i32 %17, !2730, !DIExpression(), !2768)
  %35 = icmp eq ptr %19, null, !dbg !2769
  br i1 %35, label %deref.throw, label %store.next10, !dbg !2769

store.next10:                                     ; preds = %store.next
  store i32 %22, ptr %19, align 4, !dbg !2769
  %36 = icmp eq ptr %23, null, !dbg !2771
  br i1 %36, label %deref.throw, label %store.next11, !dbg !2771

store.next11:                                     ; preds = %store.next10
  store i16 %26, ptr %23, align 2, !dbg !2771
  %37 = icmp eq ptr %27, null, !dbg !2773
  br i1 %37, label %deref.throw, label %store.next12, !dbg !2773

store.next12:                                     ; preds = %store.next11
  store i8 6, ptr %27, align 1, !dbg !2773
  %38 = icmp eq ptr %28, null, !dbg !2774
  br i1 %38, label %deref.throw, label %store.next13, !dbg !2774

store.next13:                                     ; preds = %store.next12
  store [4 x i8] %33, ptr %28, align 1, !dbg !2774
  %39 = load %main.connectEvent, ptr %complit, align 4, !dbg !2780
  store %main.connectEvent %39, ptr %ev, align 4, !dbg !2766
    #dbg_value(%main.connectEvent %39, !2731, !DIExpression(), !2766)
  %40 = call i64 @main.bpfRingbufOutput(ptr @main.events, ptr %ev, i64 16, i64 0, ptr undef), !dbg !2781
  ret i32 0, !dbg !2782

deref.throw:                                      ; preds = %store.next12, %store.next11, %store.next10, %store.next, %deref.next8, %deref.next7, %if.done4, %if.done2, %if.done, %cond.false
  call void @runtime.nilPanic(ptr undef), !dbg !2750
  unreachable, !dbg !2750
}

declare i64 @main.bpfProbeReadUser(ptr, i32, ptr, ptr) #2

declare i64 @main.bpfGetCurrentPidTgid(ptr) #2

declare i64 @main.bpfRingbufOutput(ptr, ptr, i64, i64, ptr) #2

; Function Attrs: nounwind
define internal void @main.main(ptr %context) #0 !dbg !2783 {
entry:
  ret void, !dbg !2784
}

attributes #0 = { nounwind "target-cpu"="generic" "target-features"="+ete,+fp-armv8,+neon,+trbe,+v8a" }
attributes #1 = { allockind("alloc,zeroed") allocsize(0) "alloc-family"="runtime.alloc" "target-cpu"="generic" "target-features"="+ete,+fp-armv8,+neon,+trbe,+v8a" }
attributes #2 = { "target-cpu"="generic" "target-features"="+ete,+fp-armv8,+neon,+trbe,+v8a" }
attributes #3 = { nocallback nofree nosync nounwind willreturn }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #5 = { cold noreturn nounwind memory(inaccessiblemem: write) }
attributes #6 = { "target-cpu"="generic" "target-features"="+ete,+fp-armv8,+neon,+trbe,+v8a" "tinygo-invoke"="reflect/methods.Error:func:{}{basic:string}" "tinygo-methods"="reflect/methods.Error:func:{}{basic:string}; reflect/methods.RuntimeError:func:{}{}" }
attributes #7 = { noreturn "target-cpu"="generic" "target-features"="+ete,+fp-armv8,+neon,+trbe,+v8a" }
attributes #8 = { inlinehint nounwind "target-cpu"="generic" "target-features"="+ete,+fp-armv8,+neon,+trbe,+v8a" }
attributes #9 = { noinline nounwind "target-cpu"="generic" "target-features"="+ete,+fp-armv8,+neon,+trbe,+v8a" }

!llvm.dbg.cu = !{!183, !185, !226, !227, !228, !244, !266, !465, !481, !1303, !1314, !1327, !1328, !1855, !1857, !1858}
!llvm.ident = !{!1859}
!llvm.module.flags = !{!1860, !1861}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "internal/task.mainTask", linkageName: "internal/task.mainTask", scope: !2, file: !2, line: 8, type: !3, isLocal: false, isDefinition: true, align: 64)
!2 = !DIFile(filename: "task_none.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/task")
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.Task", baseType: !4)
!4 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !5)
!5 = !{!6, !8, !10, !12, !16, !18, !20, !22, !23, !24, !25, !27, !28}
!6 = !DIDerivedType(tag: DW_TAG_member, name: "Next", baseType: !7, size: 64, align: 64)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 64, align: 64, dwarfAddressSpace: 0)
!8 = !DIDerivedType(tag: DW_TAG_member, name: "Ptr", baseType: !9, size: 64, align: 64, offset: 64)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "unsafe.Pointer", baseType: null, size: 64, align: 64, dwarfAddressSpace: 0)
!10 = !DIDerivedType(tag: DW_TAG_member, name: "Data", baseType: !11, size: 64, align: 64, offset: 128)
!11 = !DIBasicType(name: "uint64", size: 64, encoding: DW_ATE_unsigned)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "gcData", baseType: !13, align: 8, offset: 192)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.gcData", baseType: !14)
!14 = !DICompositeType(tag: DW_TAG_structure_type, align: 8, elements: !15)
!15 = !{}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "state", baseType: !17, align: 8, offset: 192)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.state", baseType: !14)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "FipsIndicator", baseType: !19, size: 8, align: 8, offset: 192)
!19 = !DIBasicType(name: "uint8", size: 8, encoding: DW_ATE_unsigned)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "FipsOnlyBypass", baseType: !21, size: 8, align: 8, offset: 200)
!21 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "RunState", baseType: !19, size: 8, align: 8, offset: 208)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "Exited", baseType: !21, size: 8, align: 8, offset: 216)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "SynctestBlocked", baseType: !21, size: 8, align: 8, offset: 224)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "Affinity", baseType: !26, align: 8, offset: 232)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.Affinity", baseType: !14)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "DeferFrame", baseType: !9, size: 64, align: 64, offset: 256)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "SynctestBubble", baseType: !9, size: 64, align: 64, offset: 320)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(name: "runtime.xorshift32State", linkageName: "runtime.xorshift32State", scope: !31, file: !31, line: 31, type: !32, isLocal: false, isDefinition: true, align: 32)
!31 = !DIFile(filename: "algorithm.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!32 = !DIBasicType(name: "uint32", size: 32, encoding: DW_ATE_unsigned)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "runtime.xorshift64State", linkageName: "runtime.xorshift64State", scope: !31, file: !31, line: 49, type: !11, isLocal: false, isDefinition: true, align: 64)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "runtime.heapSize", linkageName: "runtime.heapSize", scope: !37, file: !37, line: 318, type: !38, isLocal: false, isDefinition: true, align: 64)
!37 = !DIFile(filename: "runtime_unix.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!38 = !DIBasicType(name: "uintptr", size: 64, encoding: DW_ATE_unsigned)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "type string", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!41 = !DIFile(filename: "<Go type>", directory: "")
!42 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !43)
!43 = !{!44, !46}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "kind", baseType: !45, size: 8, align: 8)
!45 = !DIBasicType(name: "int8", size: 8, encoding: DW_ATE_signed)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "ptrTo", baseType: !9, size: 64, align: 64, offset: 64)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "type *string", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!49 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !50)
!50 = !{!44, !51, !53}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "numMethods", baseType: !52, size: 16, align: 16, offset: 16)
!52 = !DIBasicType(name: "uint16", size: 16, encoding: DW_ATE_unsigned)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "elementType", baseType: !9, size: 64, align: 64, offset: 64)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !56, line: 35, type: !57, isLocal: true, isDefinition: true)
!56 = !DIFile(filename: "dynamic_arm64.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 88, align: 8, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 11, lowerBound: 0)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(scope: null, file: !56, line: 1, type: !62, isLocal: true, isDefinition: true)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 72, align: 8, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 9, lowerBound: 0)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(scope: null, file: !56, line: 56, type: !67, isLocal: true, isDefinition: true)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 144, align: 8, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 18, lowerBound: 0)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !56, line: 63, type: !57, isLocal: true, isDefinition: true)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(scope: null, file: !56, line: 63, type: !74, isLocal: true, isDefinition: true)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 32, align: 8, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 4, lowerBound: 0)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !56, line: 69, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, align: 8, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 24, lowerBound: 0)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(name: "runtime.main_argv", linkageName: "runtime.main_argv", scope: !37, file: !37, line: 106, type: !84, isLocal: false, isDefinition: true, align: 64)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64, align: 64, dwarfAddressSpace: 0)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(name: "runtime.main_argc", linkageName: "runtime.main_argc", scope: !37, file: !37, line: 105, type: !87, isLocal: false, isDefinition: true, align: 32)
!87 = !DIBasicType(name: "int32", size: 32, encoding: DW_ATE_signed)
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !91, isLocal: true, isDefinition: true)
!90 = !DIFile(filename: "panic.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 104, align: 8, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 13, lowerBound: 0)
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !96, isLocal: true, isDefinition: true)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 56, align: 8, elements: !97)
!97 = !{!98}
!98 = !DISubrange(count: 7, lowerBound: 0)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !74, isLocal: true, isDefinition: true)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !103, isLocal: true, isDefinition: true)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 512, align: 8, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 64, lowerBound: 0)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !109, isLocal: true, isDefinition: true)
!108 = !DIFile(filename: "print.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 24, align: 8, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 3, lowerBound: 0)
!112 = !DIGlobalVariableExpression(var: !113, expr: !DIExpression())
!113 = distinct !DIGlobalVariable(name: "runtime.stackTop", linkageName: "runtime.stackTop", scope: !37, file: !37, line: 75, type: !38, isLocal: false, isDefinition: true, align: 64)
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !103, isLocal: true, isDefinition: true)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !118, isLocal: true, isDefinition: true)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 296, align: 8, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 37, lowerBound: 0)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !123, isLocal: true, isDefinition: true)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 48, align: 8, elements: !124)
!124 = !{!125}
!125 = !DISubrange(count: 6, lowerBound: 0)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !79, isLocal: true, isDefinition: true)
!128 = !DIGlobalVariableExpression(var: !129, expr: !DIExpression())
!129 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !130, isLocal: true, isDefinition: true)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, align: 8, elements: !131)
!131 = !{!132}
!132 = !DISubrange(count: 16, lowerBound: 0)
!133 = !DIGlobalVariableExpression(var: !134, expr: !DIExpression())
!134 = distinct !DIGlobalVariable(scope: null, file: !37, line: 183, type: !123, isLocal: true, isDefinition: true)
!135 = !DIGlobalVariableExpression(var: !136, expr: !DIExpression())
!136 = distinct !DIGlobalVariable(scope: null, file: !37, line: 185, type: !123, isLocal: true, isDefinition: true)
!137 = !DIGlobalVariableExpression(var: !138, expr: !DIExpression())
!138 = distinct !DIGlobalVariable(scope: null, file: !37, line: 187, type: !96, isLocal: true, isDefinition: true)
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !141, isLocal: true, isDefinition: true)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 160, align: 8, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 20, lowerBound: 0)
!144 = !DIGlobalVariableExpression(var: !145, expr: !DIExpression())
!145 = distinct !DIGlobalVariable(name: "runtime.signalFutex", linkageName: "runtime.signalFutex", scope: !37, file: !37, line: 374, type: !146, isLocal: false, isDefinition: true, align: 32)
!146 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/futex.Futex", baseType: !147)
!147 = !DICompositeType(tag: DW_TAG_structure_type, size: 32, align: 32, elements: !148)
!148 = !{!149}
!149 = !DIDerivedType(tag: DW_TAG_member, name: "Uint32", baseType: !150, size: 32, align: 32)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "sync/atomic.Uint32", baseType: !151)
!151 = !DICompositeType(tag: DW_TAG_structure_type, size: 32, align: 32, elements: !152)
!152 = !{!153, !155}
!153 = !DIDerivedType(tag: DW_TAG_member, name: "_", baseType: !154, align: 8)
!154 = !DIDerivedType(tag: DW_TAG_typedef, name: "sync/atomic.noCopy", baseType: !14)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "v", baseType: !32, size: 32, align: 32)
!156 = !DIGlobalVariableExpression(var: !157, expr: !DIExpression())
!157 = distinct !DIGlobalVariable(name: "runtime.heapMaxSize", linkageName: "runtime.heapMaxSize", scope: !37, file: !37, line: 319, type: !38, isLocal: false, isDefinition: true, align: 64)
!158 = !DIGlobalVariableExpression(var: !159, expr: !DIExpression())
!159 = distinct !DIGlobalVariable(name: "runtime.heapStart", linkageName: "runtime.heapStart", scope: !37, file: !37, line: 321, type: !38, isLocal: false, isDefinition: true, align: 64)
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(name: "runtime.heapEnd", linkageName: "runtime.heapEnd", scope: !37, file: !37, line: 321, type: !38, isLocal: false, isDefinition: true, align: 64)
!162 = !DIGlobalVariableExpression(var: !163, expr: !DIExpression())
!163 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !164, isLocal: true, isDefinition: true)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 216, align: 8, elements: !165)
!165 = !{!166}
!166 = !DISubrange(count: 27, lowerBound: 0)
!167 = !DIGlobalVariableExpression(var: !168, expr: !DIExpression())
!168 = distinct !DIGlobalVariable(name: "runtime.receivedSignals", linkageName: "runtime.receivedSignals", scope: !37, file: !37, line: 378, type: !150, isLocal: false, isDefinition: true, align: 32)
!169 = !DIGlobalVariableExpression(var: !170, expr: !DIExpression())
!170 = distinct !DIGlobalVariable(name: "runtime.mainExited", linkageName: "runtime.mainExited", scope: !171, file: !171, line: 16, type: !21, isLocal: false, isDefinition: true, align: 8)
!171 = !DIFile(filename: "scheduler_none.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(name: "main.events", linkageName: "main.events", scope: !174, file: !174, line: 23, type: !175, isLocal: false, isDefinition: true, align: 32)
!174 = !DIFile(filename: "connect.go", directory: "/Users/kseneker/repos/kyleseneker/tinybpf/examples/tracepoint-connect/bpf")
!175 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfMapDef", baseType: !176)
!176 = !DICompositeType(tag: DW_TAG_structure_type, size: 160, align: 32, elements: !177)
!177 = !{!178, !179, !180, !181, !182}
!178 = !DIDerivedType(tag: DW_TAG_member, name: "Type", baseType: !32, size: 32, align: 32)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "KeySize", baseType: !32, size: 32, align: 32, offset: 32)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "ValueSize", baseType: !32, size: 32, align: 32, offset: 64)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "MaxEntries", baseType: !32, size: 32, align: 32, offset: 96)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "MapFlags", baseType: !32, size: 32, align: 32, offset: 128)
!183 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!184 = !DIFile(filename: "<unknown>", directory: "")
!185 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !186)
!186 = !{!187, !47, !39, !193, !198, !201, !206, !211, !216, !221}
!187 = !DIGlobalVariableExpression(var: !188, expr: !DIExpression())
!188 = distinct !DIGlobalVariable(scope: null, file: !189, line: 1, type: !190, isLocal: true, isDefinition: true)
!189 = !DIFile(filename: "value.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/sync/atomic")
!190 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 424, align: 8, elements: !191)
!191 = !{!192}
!192 = !DISubrange(count: 53, lowerBound: 0)
!193 = !DIGlobalVariableExpression(var: !194, expr: !DIExpression())
!194 = distinct !DIGlobalVariable(scope: null, file: !189, line: 1, type: !195, isLocal: true, isDefinition: true)
!195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 480, align: 8, elements: !196)
!196 = !{!197}
!197 = !DISubrange(count: 60, lowerBound: 0)
!198 = !DIGlobalVariableExpression(var: !199, expr: !DIExpression())
!199 = distinct !DIGlobalVariable(name: "sync/atomic.firstStoreInProgress", linkageName: "sync/atomic.firstStoreInProgress", scope: !189, file: !189, line: 42, type: !200, isLocal: false, isDefinition: true, align: 8)
!200 = !DIBasicType(name: "byte", size: 8, encoding: DW_ATE_unsigned)
!201 = !DIGlobalVariableExpression(var: !202, expr: !DIExpression())
!202 = distinct !DIGlobalVariable(scope: null, file: !189, line: 1, type: !203, isLocal: true, isDefinition: true)
!203 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 560, align: 8, elements: !204)
!204 = !{!205}
!205 = !DISubrange(count: 70, lowerBound: 0)
!206 = !DIGlobalVariableExpression(var: !207, expr: !DIExpression())
!207 = distinct !DIGlobalVariable(scope: null, file: !189, line: 1, type: !208, isLocal: true, isDefinition: true)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 336, align: 8, elements: !209)
!209 = !{!210}
!210 = !DISubrange(count: 42, lowerBound: 0)
!211 = !DIGlobalVariableExpression(var: !212, expr: !DIExpression())
!212 = distinct !DIGlobalVariable(scope: null, file: !189, line: 1, type: !213, isLocal: true, isDefinition: true)
!213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 472, align: 8, elements: !214)
!214 = !{!215}
!215 = !DISubrange(count: 59, lowerBound: 0)
!216 = !DIGlobalVariableExpression(var: !217, expr: !DIExpression())
!217 = distinct !DIGlobalVariable(scope: null, file: !189, line: 1, type: !218, isLocal: true, isDefinition: true)
!218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 328, align: 8, elements: !219)
!219 = !{!220}
!220 = !DISubrange(count: 41, lowerBound: 0)
!221 = !DIGlobalVariableExpression(var: !222, expr: !DIExpression())
!222 = distinct !DIGlobalVariable(scope: null, file: !189, line: 1, type: !223, isLocal: true, isDefinition: true)
!223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 464, align: 8, elements: !224)
!224 = !{!225}
!225 = !DISubrange(count: 58, lowerBound: 0)
!226 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!227 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!228 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !229)
!229 = !{!230, !236, !238, !240, !242}
!230 = !DIGlobalVariableExpression(var: !231, expr: !DIExpression())
!231 = distinct !DIGlobalVariable(scope: null, file: !232, line: 12, type: !233, isLocal: true, isDefinition: true)
!232 = !DIFile(filename: "itoa.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/itoa")
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 8, align: 8, elements: !234)
!234 = !{!235}
!235 = !DISubrange(count: 1, lowerBound: 0)
!236 = !DIGlobalVariableExpression(var: !237, expr: !DIExpression())
!237 = distinct !DIGlobalVariable(scope: null, file: !232, line: 20, type: !233, isLocal: true, isDefinition: true)
!238 = !DIGlobalVariableExpression(var: !239, expr: !DIExpression())
!239 = distinct !DIGlobalVariable(scope: null, file: !232, line: 40, type: !109, isLocal: true, isDefinition: true)
!240 = !DIGlobalVariableExpression(var: !241, expr: !DIExpression())
!241 = distinct !DIGlobalVariable(scope: null, file: !232, line: 46, type: !130, isLocal: true, isDefinition: true)
!242 = !DIGlobalVariableExpression(var: !243, expr: !DIExpression())
!243 = distinct !DIGlobalVariable(scope: null, file: !232, line: 51, type: !130, isLocal: true, isDefinition: true)
!244 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !245)
!245 = !{!246, !252, !255, !264}
!246 = !DIGlobalVariableExpression(var: !247, expr: !DIExpression())
!247 = distinct !DIGlobalVariable(name: "math/bits.deBruijn32tab", linkageName: "math/bits.deBruijn32tab", scope: !248, file: !248, line: 44, type: !249, isLocal: false, isDefinition: true, align: 8)
!248 = !DIFile(filename: "bits.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math/bits")
!249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !200, size: 256, align: 8, elements: !250)
!250 = !{!251}
!251 = !DISubrange(count: 32, lowerBound: 0)
!252 = !DIGlobalVariableExpression(var: !253, expr: !DIExpression())
!253 = distinct !DIGlobalVariable(name: "math/bits.deBruijn64tab", linkageName: "math/bits.deBruijn64tab", scope: !248, file: !248, line: 51, type: !254, isLocal: false, isDefinition: true, align: 8)
!254 = !DICompositeType(tag: DW_TAG_array_type, baseType: !200, size: 512, align: 8, elements: !104)
!255 = !DIGlobalVariableExpression(var: !256, expr: !DIExpression())
!256 = distinct !DIGlobalVariable(name: "math/bits.overflowError", linkageName: "runtime.overflowError", scope: !257, file: !257, line: 12, type: !258, isLocal: false, isDefinition: true, align: 64)
!257 = !DIFile(filename: "bits_errors.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math/bits")
!258 = !DIDerivedType(tag: DW_TAG_typedef, name: "error", baseType: !259)
!259 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime._interface", baseType: !260)
!260 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !261)
!261 = !{!262, !263}
!262 = !DIDerivedType(tag: DW_TAG_member, name: "typecode", baseType: !9, size: 64, align: 64)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "value", baseType: !9, size: 64, align: 64, offset: 64)
!264 = !DIGlobalVariableExpression(var: !265, expr: !DIExpression())
!265 = distinct !DIGlobalVariable(name: "math/bits.divideError", linkageName: "runtime.divideError", scope: !257, file: !257, line: 15, type: !258, isLocal: false, isDefinition: true, align: 64)
!266 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !267)
!267 = !{!268, !273, !278, !283, !287, !289, !291, !293, !295, !297, !299, !301, !303, !305, !307, !309, !311, !313, !315, !317, !320, !322, !324, !326, !328, !330, !332, !334, !336, !338, !340, !342, !344, !346, !348, !350, !356, !358, !360, !365, !367, !369, !371, !375, !380, !383, !386, !388, !392, !394, !397, !399, !403, !407, !409, !411, !414, !417, !419, !421, !423, !425, !427, !429, !431, !433, !435, !437, !439, !441, !443, !445, !447, !449, !451, !453, !455, !457, !459, !461, !463}
!268 = !DIGlobalVariableExpression(var: !269, expr: !DIExpression())
!269 = distinct !DIGlobalVariable(name: "math._gamP", linkageName: "math._gamP", scope: !270, file: !270, line: 66, type: !271, isLocal: false, isDefinition: true, align: 64)
!270 = !DIFile(filename: "gamma.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!271 = !DICompositeType(tag: DW_TAG_array_type, baseType: !272, size: 448, align: 64, elements: !97)
!272 = !DIBasicType(name: "float64", size: 64, encoding: DW_ATE_float)
!273 = !DIGlobalVariableExpression(var: !274, expr: !DIExpression())
!274 = distinct !DIGlobalVariable(name: "math._gamQ", linkageName: "math._gamQ", scope: !270, file: !270, line: 75, type: !275, isLocal: false, isDefinition: true, align: 64)
!275 = !DICompositeType(tag: DW_TAG_array_type, baseType: !272, size: 512, align: 64, elements: !276)
!276 = !{!277}
!277 = !DISubrange(count: 8, lowerBound: 0)
!278 = !DIGlobalVariableExpression(var: !279, expr: !DIExpression())
!279 = distinct !DIGlobalVariable(name: "math._gamS", linkageName: "math._gamS", scope: !270, file: !270, line: 85, type: !280, isLocal: false, isDefinition: true, align: 64)
!280 = !DICompositeType(tag: DW_TAG_array_type, baseType: !272, size: 320, align: 64, elements: !281)
!281 = !{!282}
!282 = !DISubrange(count: 5, lowerBound: 0)
!283 = !DIGlobalVariableExpression(var: !284, expr: !DIExpression())
!284 = distinct !DIGlobalVariable(name: "math.p0R8", linkageName: "math.p0R8", scope: !285, file: !285, line: 240, type: !286, isLocal: false, isDefinition: true, align: 64)
!285 = !DIFile(filename: "j0.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!286 = !DICompositeType(tag: DW_TAG_array_type, baseType: !272, size: 384, align: 64, elements: !124)
!287 = !DIGlobalVariableExpression(var: !288, expr: !DIExpression())
!288 = distinct !DIGlobalVariable(name: "math.p0S8", linkageName: "math.p0S8", scope: !285, file: !285, line: 248, type: !280, isLocal: false, isDefinition: true, align: 64)
!289 = !DIGlobalVariableExpression(var: !290, expr: !DIExpression())
!290 = distinct !DIGlobalVariable(name: "math.p0R5", linkageName: "math.p0R5", scope: !285, file: !285, line: 257, type: !286, isLocal: false, isDefinition: true, align: 64)
!291 = !DIGlobalVariableExpression(var: !292, expr: !DIExpression())
!292 = distinct !DIGlobalVariable(name: "math.p0S5", linkageName: "math.p0S5", scope: !285, file: !285, line: 265, type: !280, isLocal: false, isDefinition: true, align: 64)
!293 = !DIGlobalVariableExpression(var: !294, expr: !DIExpression())
!294 = distinct !DIGlobalVariable(name: "math.p0R3", linkageName: "math.p0R3", scope: !285, file: !285, line: 274, type: !286, isLocal: false, isDefinition: true, align: 64)
!295 = !DIGlobalVariableExpression(var: !296, expr: !DIExpression())
!296 = distinct !DIGlobalVariable(name: "math.p0S3", linkageName: "math.p0S3", scope: !285, file: !285, line: 282, type: !280, isLocal: false, isDefinition: true, align: 64)
!297 = !DIGlobalVariableExpression(var: !298, expr: !DIExpression())
!298 = distinct !DIGlobalVariable(name: "math.p0R2", linkageName: "math.p0R2", scope: !285, file: !285, line: 291, type: !286, isLocal: false, isDefinition: true, align: 64)
!299 = !DIGlobalVariableExpression(var: !300, expr: !DIExpression())
!300 = distinct !DIGlobalVariable(name: "math.p0S2", linkageName: "math.p0S2", scope: !285, file: !285, line: 299, type: !280, isLocal: false, isDefinition: true, align: 64)
!301 = !DIGlobalVariableExpression(var: !302, expr: !DIExpression())
!302 = distinct !DIGlobalVariable(name: "math.q0R8", linkageName: "math.q0R8", scope: !285, file: !285, line: 339, type: !286, isLocal: false, isDefinition: true, align: 64)
!303 = !DIGlobalVariableExpression(var: !304, expr: !DIExpression())
!304 = distinct !DIGlobalVariable(name: "math.q0S8", linkageName: "math.q0S8", scope: !285, file: !285, line: 347, type: !286, isLocal: false, isDefinition: true, align: 64)
!305 = !DIGlobalVariableExpression(var: !306, expr: !DIExpression())
!306 = distinct !DIGlobalVariable(name: "math.q0R5", linkageName: "math.q0R5", scope: !285, file: !285, line: 357, type: !286, isLocal: false, isDefinition: true, align: 64)
!307 = !DIGlobalVariableExpression(var: !308, expr: !DIExpression())
!308 = distinct !DIGlobalVariable(name: "math.q0S5", linkageName: "math.q0S5", scope: !285, file: !285, line: 365, type: !286, isLocal: false, isDefinition: true, align: 64)
!309 = !DIGlobalVariableExpression(var: !310, expr: !DIExpression())
!310 = distinct !DIGlobalVariable(name: "math.q0R3", linkageName: "math.q0R3", scope: !285, file: !285, line: 375, type: !286, isLocal: false, isDefinition: true, align: 64)
!311 = !DIGlobalVariableExpression(var: !312, expr: !DIExpression())
!312 = distinct !DIGlobalVariable(name: "math.q0S3", linkageName: "math.q0S3", scope: !285, file: !285, line: 383, type: !286, isLocal: false, isDefinition: true, align: 64)
!313 = !DIGlobalVariableExpression(var: !314, expr: !DIExpression())
!314 = distinct !DIGlobalVariable(name: "math.q0R2", linkageName: "math.q0R2", scope: !285, file: !285, line: 393, type: !286, isLocal: false, isDefinition: true, align: 64)
!315 = !DIGlobalVariableExpression(var: !316, expr: !DIExpression())
!316 = distinct !DIGlobalVariable(name: "math.q0S2", linkageName: "math.q0S2", scope: !285, file: !285, line: 401, type: !286, isLocal: false, isDefinition: true, align: 64)
!317 = !DIGlobalVariableExpression(var: !318, expr: !DIExpression())
!318 = distinct !DIGlobalVariable(name: "math.p1R8", linkageName: "math.p1R8", scope: !319, file: !319, line: 235, type: !286, isLocal: false, isDefinition: true, align: 64)
!319 = !DIFile(filename: "j1.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!320 = !DIGlobalVariableExpression(var: !321, expr: !DIExpression())
!321 = distinct !DIGlobalVariable(name: "math.p1S8", linkageName: "math.p1S8", scope: !319, file: !319, line: 243, type: !280, isLocal: false, isDefinition: true, align: 64)
!322 = !DIGlobalVariableExpression(var: !323, expr: !DIExpression())
!323 = distinct !DIGlobalVariable(name: "math.p1R5", linkageName: "math.p1R5", scope: !319, file: !319, line: 252, type: !286, isLocal: false, isDefinition: true, align: 64)
!324 = !DIGlobalVariableExpression(var: !325, expr: !DIExpression())
!325 = distinct !DIGlobalVariable(name: "math.p1S5", linkageName: "math.p1S5", scope: !319, file: !319, line: 260, type: !280, isLocal: false, isDefinition: true, align: 64)
!326 = !DIGlobalVariableExpression(var: !327, expr: !DIExpression())
!327 = distinct !DIGlobalVariable(name: "math.p1R3", linkageName: "math.p1R3", scope: !319, file: !319, line: 269, type: !286, isLocal: false, isDefinition: true, align: 64)
!328 = !DIGlobalVariableExpression(var: !329, expr: !DIExpression())
!329 = distinct !DIGlobalVariable(name: "math.p1S3", linkageName: "math.p1S3", scope: !319, file: !319, line: 277, type: !280, isLocal: false, isDefinition: true, align: 64)
!330 = !DIGlobalVariableExpression(var: !331, expr: !DIExpression())
!331 = distinct !DIGlobalVariable(name: "math.p1R2", linkageName: "math.p1R2", scope: !319, file: !319, line: 286, type: !286, isLocal: false, isDefinition: true, align: 64)
!332 = !DIGlobalVariableExpression(var: !333, expr: !DIExpression())
!333 = distinct !DIGlobalVariable(name: "math.p1S2", linkageName: "math.p1S2", scope: !319, file: !319, line: 294, type: !280, isLocal: false, isDefinition: true, align: 64)
!334 = !DIGlobalVariableExpression(var: !335, expr: !DIExpression())
!335 = distinct !DIGlobalVariable(name: "math.q1R8", linkageName: "math.q1R8", scope: !319, file: !319, line: 334, type: !286, isLocal: false, isDefinition: true, align: 64)
!336 = !DIGlobalVariableExpression(var: !337, expr: !DIExpression())
!337 = distinct !DIGlobalVariable(name: "math.q1S8", linkageName: "math.q1S8", scope: !319, file: !319, line: 342, type: !286, isLocal: false, isDefinition: true, align: 64)
!338 = !DIGlobalVariableExpression(var: !339, expr: !DIExpression())
!339 = distinct !DIGlobalVariable(name: "math.q1R5", linkageName: "math.q1R5", scope: !319, file: !319, line: 352, type: !286, isLocal: false, isDefinition: true, align: 64)
!340 = !DIGlobalVariableExpression(var: !341, expr: !DIExpression())
!341 = distinct !DIGlobalVariable(name: "math.q1S5", linkageName: "math.q1S5", scope: !319, file: !319, line: 360, type: !286, isLocal: false, isDefinition: true, align: 64)
!342 = !DIGlobalVariableExpression(var: !343, expr: !DIExpression())
!343 = distinct !DIGlobalVariable(name: "math.q1R3", linkageName: "math.q1R3", scope: !319, file: !319, line: 370, type: !286, isLocal: false, isDefinition: true, align: 64)
!344 = !DIGlobalVariableExpression(var: !345, expr: !DIExpression())
!345 = distinct !DIGlobalVariable(name: "math.q1S3", linkageName: "math.q1S3", scope: !319, file: !319, line: 378, type: !286, isLocal: false, isDefinition: true, align: 64)
!346 = !DIGlobalVariableExpression(var: !347, expr: !DIExpression())
!347 = distinct !DIGlobalVariable(name: "math.q1R2", linkageName: "math.q1R2", scope: !319, file: !319, line: 388, type: !286, isLocal: false, isDefinition: true, align: 64)
!348 = !DIGlobalVariableExpression(var: !349, expr: !DIExpression())
!349 = distinct !DIGlobalVariable(name: "math.q1S2", linkageName: "math.q1S2", scope: !319, file: !319, line: 396, type: !286, isLocal: false, isDefinition: true, align: 64)
!350 = !DIGlobalVariableExpression(var: !351, expr: !DIExpression())
!351 = distinct !DIGlobalVariable(name: "math._lgamA", linkageName: "math._lgamA", scope: !352, file: !352, line: 91, type: !353, isLocal: false, isDefinition: true, align: 64)
!352 = !DIFile(filename: "lgamma.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!353 = !DICompositeType(tag: DW_TAG_array_type, baseType: !272, size: 768, align: 64, elements: !354)
!354 = !{!355}
!355 = !DISubrange(count: 12, lowerBound: 0)
!356 = !DIGlobalVariableExpression(var: !357, expr: !DIExpression())
!357 = distinct !DIGlobalVariable(name: "math._lgamR", linkageName: "math._lgamR", scope: !352, file: !352, line: 105, type: !271, isLocal: false, isDefinition: true, align: 64)
!358 = !DIGlobalVariableExpression(var: !359, expr: !DIExpression())
!359 = distinct !DIGlobalVariable(name: "math._lgamS", linkageName: "math._lgamS", scope: !352, file: !352, line: 114, type: !271, isLocal: false, isDefinition: true, align: 64)
!360 = !DIGlobalVariableExpression(var: !361, expr: !DIExpression())
!361 = distinct !DIGlobalVariable(name: "math._lgamT", linkageName: "math._lgamT", scope: !352, file: !352, line: 123, type: !362, isLocal: false, isDefinition: true, align: 64)
!362 = !DICompositeType(tag: DW_TAG_array_type, baseType: !272, size: 960, align: 64, elements: !363)
!363 = !{!364}
!364 = !DISubrange(count: 15, lowerBound: 0)
!365 = !DIGlobalVariableExpression(var: !366, expr: !DIExpression())
!366 = distinct !DIGlobalVariable(name: "math._lgamU", linkageName: "math._lgamU", scope: !352, file: !352, line: 140, type: !286, isLocal: false, isDefinition: true, align: 64)
!367 = !DIGlobalVariableExpression(var: !368, expr: !DIExpression())
!368 = distinct !DIGlobalVariable(name: "math._lgamV", linkageName: "math._lgamV", scope: !352, file: !352, line: 148, type: !286, isLocal: false, isDefinition: true, align: 64)
!369 = !DIGlobalVariableExpression(var: !370, expr: !DIExpression())
!370 = distinct !DIGlobalVariable(name: "math._lgamW", linkageName: "math._lgamW", scope: !352, file: !352, line: 156, type: !271, isLocal: false, isDefinition: true, align: 64)
!371 = !DIGlobalVariableExpression(var: !372, expr: !DIExpression())
!372 = distinct !DIGlobalVariable(name: "math.pow10tab", linkageName: "math.pow10tab", scope: !373, file: !373, line: 8, type: !374, isLocal: false, isDefinition: true, align: 64)
!373 = !DIFile(filename: "pow10.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!374 = !DICompositeType(tag: DW_TAG_array_type, baseType: !272, size: 2048, align: 64, elements: !250)
!375 = !DIGlobalVariableExpression(var: !376, expr: !DIExpression())
!376 = distinct !DIGlobalVariable(name: "math.pow10postab32", linkageName: "math.pow10postab32", scope: !373, file: !373, line: 16, type: !377, isLocal: false, isDefinition: true, align: 64)
!377 = !DICompositeType(tag: DW_TAG_array_type, baseType: !272, size: 640, align: 64, elements: !378)
!378 = !{!379}
!379 = !DISubrange(count: 10, lowerBound: 0)
!380 = !DIGlobalVariableExpression(var: !381, expr: !DIExpression())
!381 = distinct !DIGlobalVariable(name: "math.pow10negtab32", linkageName: "math.pow10negtab32", scope: !373, file: !373, line: 21, type: !382, isLocal: false, isDefinition: true, align: 64)
!382 = !DICompositeType(tag: DW_TAG_array_type, baseType: !272, size: 704, align: 64, elements: !58)
!383 = !DIGlobalVariableExpression(var: !384, expr: !DIExpression())
!384 = distinct !DIGlobalVariable(name: "math._sin", linkageName: "math._sin", scope: !385, file: !385, line: 93, type: !286, isLocal: false, isDefinition: true, align: 64)
!385 = !DIFile(filename: "sin.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!386 = !DIGlobalVariableExpression(var: !387, expr: !DIExpression())
!387 = distinct !DIGlobalVariable(name: "math._cos", linkageName: "math._cos", scope: !385, file: !385, line: 103, type: !286, isLocal: false, isDefinition: true, align: 64)
!388 = !DIGlobalVariableExpression(var: !389, expr: !DIExpression())
!389 = distinct !DIGlobalVariable(name: "math._tanP", linkageName: "math._tanP", scope: !390, file: !390, line: 63, type: !391, isLocal: false, isDefinition: true, align: 64)
!390 = !DIFile(filename: "tan.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!391 = !DICompositeType(tag: DW_TAG_array_type, baseType: !272, size: 192, align: 64, elements: !110)
!392 = !DIGlobalVariableExpression(var: !393, expr: !DIExpression())
!393 = distinct !DIGlobalVariable(name: "math._tanQ", linkageName: "math._tanQ", scope: !390, file: !390, line: 68, type: !280, isLocal: false, isDefinition: true, align: 64)
!394 = !DIGlobalVariableExpression(var: !395, expr: !DIExpression())
!395 = distinct !DIGlobalVariable(name: "math.tanhP", linkageName: "math.tanhP", scope: !396, file: !396, line: 57, type: !391, isLocal: false, isDefinition: true, align: 64)
!396 = !DIFile(filename: "tanh.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!397 = !DIGlobalVariableExpression(var: !398, expr: !DIExpression())
!398 = distinct !DIGlobalVariable(name: "math.tanhQ", linkageName: "math.tanhQ", scope: !396, file: !396, line: 62, type: !391, isLocal: false, isDefinition: true, align: 64)
!399 = !DIGlobalVariableExpression(var: !400, expr: !DIExpression())
!400 = distinct !DIGlobalVariable(name: "math.mPi4", linkageName: "math.mPi4", scope: !401, file: !401, line: 81, type: !402, isLocal: false, isDefinition: true, align: 64)
!401 = !DIFile(filename: "trig_reduce.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!402 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 1280, align: 64, elements: !142)
!403 = !DIGlobalVariableExpression(var: !404, expr: !DIExpression())
!404 = distinct !DIGlobalVariable(scope: null, file: !405, line: 1, type: !406, isLocal: true, isDefinition: true)
!405 = !DIFile(filename: "hypot_noasm.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!406 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 120, align: 8, elements: !363)
!407 = !DIGlobalVariableExpression(var: !408, expr: !DIExpression())
!408 = distinct !DIGlobalVariable(name: "type *string", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!409 = !DIGlobalVariableExpression(var: !410, expr: !DIExpression())
!410 = distinct !DIGlobalVariable(name: "type string", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!411 = !DIGlobalVariableExpression(var: !412, expr: !DIExpression())
!412 = distinct !DIGlobalVariable(scope: null, file: !413, line: 1, type: !406, isLocal: true, isDefinition: true)
!413 = !DIFile(filename: "log_stub.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!414 = !DIGlobalVariableExpression(var: !415, expr: !DIExpression())
!415 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!416 = !DIFile(filename: "stubs.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!417 = !DIGlobalVariableExpression(var: !418, expr: !DIExpression())
!418 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!419 = !DIGlobalVariableExpression(var: !420, expr: !DIExpression())
!420 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!421 = !DIGlobalVariableExpression(var: !422, expr: !DIExpression())
!422 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!423 = !DIGlobalVariableExpression(var: !424, expr: !DIExpression())
!424 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!425 = !DIGlobalVariableExpression(var: !426, expr: !DIExpression())
!426 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!427 = !DIGlobalVariableExpression(var: !428, expr: !DIExpression())
!428 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!429 = !DIGlobalVariableExpression(var: !430, expr: !DIExpression())
!430 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!431 = !DIGlobalVariableExpression(var: !432, expr: !DIExpression())
!432 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!433 = !DIGlobalVariableExpression(var: !434, expr: !DIExpression())
!434 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!435 = !DIGlobalVariableExpression(var: !436, expr: !DIExpression())
!436 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!437 = !DIGlobalVariableExpression(var: !438, expr: !DIExpression())
!438 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!439 = !DIGlobalVariableExpression(var: !440, expr: !DIExpression())
!440 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!441 = !DIGlobalVariableExpression(var: !442, expr: !DIExpression())
!442 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!443 = !DIGlobalVariableExpression(var: !444, expr: !DIExpression())
!444 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!445 = !DIGlobalVariableExpression(var: !446, expr: !DIExpression())
!446 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!447 = !DIGlobalVariableExpression(var: !448, expr: !DIExpression())
!448 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!449 = !DIGlobalVariableExpression(var: !450, expr: !DIExpression())
!450 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!451 = !DIGlobalVariableExpression(var: !452, expr: !DIExpression())
!452 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!453 = !DIGlobalVariableExpression(var: !454, expr: !DIExpression())
!454 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!455 = !DIGlobalVariableExpression(var: !456, expr: !DIExpression())
!456 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!457 = !DIGlobalVariableExpression(var: !458, expr: !DIExpression())
!458 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!459 = !DIGlobalVariableExpression(var: !460, expr: !DIExpression())
!460 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!461 = !DIGlobalVariableExpression(var: !462, expr: !DIExpression())
!462 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!463 = !DIGlobalVariableExpression(var: !464, expr: !DIExpression())
!464 = distinct !DIGlobalVariable(scope: null, file: !416, line: 1, type: !406, isLocal: true, isDefinition: true)
!465 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !466)
!466 = !{!467, !473}
!467 = !DIGlobalVariableExpression(var: !468, expr: !DIExpression())
!468 = distinct !DIGlobalVariable(name: "unicode/utf8.first", linkageName: "unicode/utf8.first", scope: !469, file: !469, line: 71, type: !470, isLocal: false, isDefinition: true, align: 8)
!469 = !DIFile(filename: "utf8.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/unicode/utf8")
!470 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 2048, align: 8, elements: !471)
!471 = !{!472}
!472 = !DISubrange(count: 256, lowerBound: 0)
!473 = !DIGlobalVariableExpression(var: !474, expr: !DIExpression())
!474 = distinct !DIGlobalVariable(name: "unicode/utf8.acceptRanges", linkageName: "unicode/utf8.acceptRanges", scope: !469, file: !469, line: 100, type: !475, isLocal: false, isDefinition: true, align: 8)
!475 = !DICompositeType(tag: DW_TAG_array_type, baseType: !476, size: 256, align: 8, elements: !131)
!476 = !DIDerivedType(tag: DW_TAG_typedef, name: "unicode/utf8.acceptRange", baseType: !477)
!477 = !DICompositeType(tag: DW_TAG_structure_type, size: 16, align: 8, elements: !478)
!478 = !{!479, !480}
!479 = !DIDerivedType(tag: DW_TAG_member, name: "lo", baseType: !19, size: 8, align: 8)
!480 = !DIDerivedType(tag: DW_TAG_member, name: "hi", baseType: !19, size: 8, align: 8, offset: 8)
!481 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !482)
!482 = !{!483, !487, !490, !503, !505, !507, !510, !512, !514, !516, !518, !520, !523, !525, !527, !529, !531, !533, !536, !538, !540, !542, !550, !555, !557, !562, !564, !578, !580, !596, !608, !613, !615, !617, !619, !621, !623, !625, !627, !629, !631, !633, !635, !637, !639, !641, !643, !645, !648, !650, !652, !654, !656, !661, !663, !665, !673, !679, !689, !691, !696, !698, !700, !702, !704, !706, !708, !710, !712, !714, !716, !718, !720, !722, !724, !726, !728, !731, !733, !735, !737, !739, !741, !743, !745, !747, !749, !751, !753, !758, !763, !768, !773, !776, !778, !784, !789, !791, !793, !795, !797, !799, !801, !803, !805, !807, !809, !811, !813, !815, !817, !819, !821, !823, !825, !827, !829, !831, !833, !835, !837, !839, !841, !843, !845, !847, !849, !851, !853, !855, !857, !859, !861, !863, !865, !867, !869, !871, !882, !887, !889, !891, !893, !895, !897, !899, !901, !912, !914, !916, !919, !921, !923, !925, !927, !929, !931, !933, !935, !937, !939, !941, !943, !945, !947, !949, !951, !953, !955, !957, !959, !961, !963, !968, !970, !972, !974, !976, !978, !980, !982, !984, !986, !988, !990, !992, !994, !996, !998, !1000, !1002, !1004, !1006, !1008, !1013, !1015, !1017, !1022, !1024, !1026, !1028, !1030, !1032, !1037, !1039, !1041, !1043, !1049, !1051, !1053, !1055, !1057, !1059, !1061, !1063, !1065, !1067, !1069, !1071, !1073, !1075, !1077, !1079, !1084, !1086, !1089, !1094, !1097, !1099, !1101, !1106, !1108, !1110, !1112, !1114, !1119, !1121, !1126, !1128, !1130, !1132, !1137, !1139, !1141, !1143, !1148, !1150, !1152, !1154, !1156, !1161, !1166, !1171, !1173, !1178, !1180, !1185, !1187, !1189, !1191, !1193, !1195, !1197, !1199, !1201, !1203, !1205, !1207, !1209, !1211, !1213, !1215, !1217, !1219, !1221, !1226, !1228, !1233, !1235, !1237, !1239, !1241, !1243, !1248, !1250, !1252, !1254, !1256, !1258, !1260, !1262, !1264, !1266, !1268, !1273, !1275, !1277, !1279, !1281, !1286, !1288, !1290, !1292, !1294, !1296, !1298, !1301}
!483 = !DIGlobalVariableExpression(var: !484, expr: !DIExpression())
!484 = distinct !DIGlobalVariable(name: "internal/reflectlite.errSyntax", linkageName: "internal/reflectlite.errSyntax", scope: !485, file: !485, line: 12, type: !486, isLocal: false, isDefinition: true, align: 8)
!485 = !DIFile(filename: "strconv.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/reflectlite")
!486 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/reflectlite.badSyntax", baseType: !14)
!487 = !DIGlobalVariableExpression(var: !488, expr: !DIExpression())
!488 = distinct !DIGlobalVariable(scope: null, file: !489, type: !74, isLocal: true, isDefinition: true)
!489 = !DIFile(filename: "", directory: "")
!490 = !DIGlobalVariableExpression(var: !491, expr: !DIExpression())
!491 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeElem", linkageName: "internal/reflectlite.errTypeElem", scope: !492, file: !492, line: 422, type: !493, isLocal: false, isDefinition: true, align: 64)
!492 = !DIFile(filename: "type.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/reflectlite")
!493 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !494, size: 64, align: 64, dwarfAddressSpace: 0)
!494 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/reflectlite.TypeError", baseType: !495)
!495 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !496)
!496 = !{!497}
!497 = !DIDerivedType(tag: DW_TAG_member, name: "Method", baseType: !498, size: 128, align: 64)
!498 = !DICompositeType(tag: DW_TAG_structure_type, name: "string", size: 128, align: 64, elements: !499)
!499 = !{!500, !502}
!500 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", baseType: !501, size: 64, align: 64)
!501 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64, align: 64, dwarfAddressSpace: 0)
!502 = !DIDerivedType(tag: DW_TAG_member, name: "len", baseType: !38, size: 64, align: 64, offset: 64)
!503 = !DIGlobalVariableExpression(var: !504, expr: !DIExpression())
!504 = distinct !DIGlobalVariable(scope: null, file: !489, type: !109, isLocal: true, isDefinition: true)
!505 = !DIGlobalVariableExpression(var: !506, expr: !DIExpression())
!506 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeKey", linkageName: "internal/reflectlite.errTypeKey", scope: !492, file: !492, line: 423, type: !493, isLocal: false, isDefinition: true, align: 64)
!507 = !DIGlobalVariableExpression(var: !508, expr: !DIExpression())
!508 = distinct !DIGlobalVariable(scope: null, file: !489, type: !509, isLocal: true, isDefinition: true)
!509 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 40, align: 8, elements: !281)
!510 = !DIGlobalVariableExpression(var: !511, expr: !DIExpression())
!511 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeField", linkageName: "internal/reflectlite.errTypeField", scope: !492, file: !492, line: 424, type: !493, isLocal: false, isDefinition: true, align: 64)
!512 = !DIGlobalVariableExpression(var: !513, expr: !DIExpression())
!513 = distinct !DIGlobalVariable(scope: null, file: !489, type: !74, isLocal: true, isDefinition: true)
!514 = !DIGlobalVariableExpression(var: !515, expr: !DIExpression())
!515 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeBits", linkageName: "internal/reflectlite.errTypeBits", scope: !492, file: !492, line: 425, type: !493, isLocal: false, isDefinition: true, align: 64)
!516 = !DIGlobalVariableExpression(var: !517, expr: !DIExpression())
!517 = distinct !DIGlobalVariable(scope: null, file: !489, type: !109, isLocal: true, isDefinition: true)
!518 = !DIGlobalVariableExpression(var: !519, expr: !DIExpression())
!519 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeLen", linkageName: "internal/reflectlite.errTypeLen", scope: !492, file: !492, line: 426, type: !493, isLocal: false, isDefinition: true, align: 64)
!520 = !DIGlobalVariableExpression(var: !521, expr: !DIExpression())
!521 = distinct !DIGlobalVariable(scope: null, file: !489, type: !522, isLocal: true, isDefinition: true)
!522 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, align: 8, elements: !276)
!523 = !DIGlobalVariableExpression(var: !524, expr: !DIExpression())
!524 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeNumField", linkageName: "internal/reflectlite.errTypeNumField", scope: !492, file: !492, line: 427, type: !493, isLocal: false, isDefinition: true, align: 64)
!525 = !DIGlobalVariableExpression(var: !526, expr: !DIExpression())
!526 = distinct !DIGlobalVariable(scope: null, file: !489, type: !96, isLocal: true, isDefinition: true)
!527 = !DIGlobalVariableExpression(var: !528, expr: !DIExpression())
!528 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeChanDir", linkageName: "internal/reflectlite.errTypeChanDir", scope: !492, file: !492, line: 428, type: !493, isLocal: false, isDefinition: true, align: 64)
!529 = !DIGlobalVariableExpression(var: !530, expr: !DIExpression())
!530 = distinct !DIGlobalVariable(scope: null, file: !489, type: !57, isLocal: true, isDefinition: true)
!531 = !DIGlobalVariableExpression(var: !532, expr: !DIExpression())
!532 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeFieldByName", linkageName: "internal/reflectlite.errTypeFieldByName", scope: !492, file: !492, line: 429, type: !493, isLocal: false, isDefinition: true, align: 64)
!533 = !DIGlobalVariableExpression(var: !534, expr: !DIExpression())
!534 = distinct !DIGlobalVariable(scope: null, file: !489, type: !535, isLocal: true, isDefinition: true)
!535 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, align: 8, elements: !354)
!536 = !DIGlobalVariableExpression(var: !537, expr: !DIExpression())
!537 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeFieldByIndex", linkageName: "internal/reflectlite.errTypeFieldByIndex", scope: !492, file: !492, line: 430, type: !493, isLocal: false, isDefinition: true, align: 64)
!538 = !DIGlobalVariableExpression(var: !539, expr: !DIExpression())
!539 = distinct !DIGlobalVariable(name: "type *uint8", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!540 = !DIGlobalVariableExpression(var: !541, expr: !DIExpression())
!541 = distinct !DIGlobalVariable(name: "type uint8", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!542 = !DIGlobalVariableExpression(var: !543, expr: !DIExpression())
!543 = distinct !DIGlobalVariable(name: "internal/reflectlite.uint8Type", linkageName: "internal/reflectlite.uint8Type", scope: !544, file: !544, line: 986, type: !545, isLocal: false, isDefinition: true, align: 64)
!544 = !DIFile(filename: "value.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/reflectlite")
!545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !546, size: 64, align: 64, dwarfAddressSpace: 0)
!546 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/reflectlite.RawType", baseType: !547)
!547 = !DICompositeType(tag: DW_TAG_structure_type, size: 8, align: 8, elements: !548)
!548 = !{!549}
!549 = !DIDerivedType(tag: DW_TAG_member, name: "meta", baseType: !19, size: 8, align: 8)
!550 = !DIGlobalVariableExpression(var: !551, expr: !DIExpression())
!551 = distinct !DIGlobalVariable(scope: null, file: !485, line: 17, type: !552, isLocal: true, isDefinition: true)
!552 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 112, align: 8, elements: !553)
!553 = !{!554}
!554 = !DISubrange(count: 14, lowerBound: 0)
!555 = !DIGlobalVariableExpression(var: !556, expr: !DIExpression())
!556 = distinct !DIGlobalVariable(name: "reflect/types.signature:Error:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!557 = !DIGlobalVariableExpression(var: !558, expr: !DIExpression())
!558 = distinct !DIGlobalVariable(scope: null, file: !485, line: 1, type: !559, isLocal: true, isDefinition: true)
!559 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 240, align: 8, elements: !560)
!560 = !{!561}
!561 = !DISubrange(count: 30, lowerBound: 0)
!562 = !DIGlobalVariableExpression(var: !563, expr: !DIExpression())
!563 = distinct !DIGlobalVariable(scope: null, file: !485, line: 1, type: !509, isLocal: true, isDefinition: true)
!564 = !DIGlobalVariableExpression(var: !565, expr: !DIExpression())
!565 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.badSyntax", scope: !41, file: !41, line: 1, type: !566, isLocal: false, isDefinition: true, align: 64)
!566 = !DICompositeType(tag: DW_TAG_structure_type, size: 320, align: 64, elements: !567)
!567 = !{!568, !569, !570, !571, !572}
!568 = !DIDerivedType(tag: DW_TAG_member, name: "methodSet", baseType: !9, size: 64, align: 64)
!569 = !DIDerivedType(tag: DW_TAG_member, name: "kind", baseType: !45, size: 8, align: 8, offset: 64)
!570 = !DIDerivedType(tag: DW_TAG_member, name: "numMethods", baseType: !52, size: 16, align: 16, offset: 80)
!571 = !DIDerivedType(tag: DW_TAG_member, name: "elementType", baseType: !9, size: 64, align: 64, offset: 128)
!572 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !573, size: 128, align: 64, offset: 192)
!573 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !574)
!574 = !{!575, !576}
!575 = !DIDerivedType(tag: DW_TAG_member, name: "length", baseType: !38, size: 64, align: 64)
!576 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !577, size: 64, align: 64, offset: 64)
!577 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 64, align: 64, elements: !234)
!578 = !DIGlobalVariableExpression(var: !579, expr: !DIExpression())
!579 = distinct !DIGlobalVariable(name: "type *struct{}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!580 = !DIGlobalVariableExpression(var: !581, expr: !DIExpression())
!581 = distinct !DIGlobalVariable(name: "type struct{}", scope: !41, file: !41, line: 1, type: !582, isLocal: false, isDefinition: true, align: 64)
!582 = !DICompositeType(tag: DW_TAG_structure_type, size: 320, align: 64, elements: !583)
!583 = !{!44, !51, !46, !584, !585, !586, !587, !588}
!584 = !DIDerivedType(tag: DW_TAG_member, name: "pkgpath", baseType: !9, size: 64, align: 64, offset: 128)
!585 = !DIDerivedType(tag: DW_TAG_member, name: "size", baseType: !32, size: 32, align: 32, offset: 192)
!586 = !DIDerivedType(tag: DW_TAG_member, name: "numFields", baseType: !52, size: 16, align: 16, offset: 224)
!587 = !DIDerivedType(tag: DW_TAG_member, name: "layout", baseType: !9, size: 64, align: 64, offset: 256)
!588 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !589, align: 64, offset: 320)
!589 = !DICompositeType(tag: DW_TAG_array_type, baseType: !590, align: 64, elements: !594)
!590 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.structField", baseType: !591)
!591 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !592)
!592 = !{!262, !593}
!593 = !DIDerivedType(tag: DW_TAG_member, name: "data", baseType: !501, size: 64, align: 64, offset: 64)
!594 = !{!595}
!595 = !DISubrange(count: 0, lowerBound: 0)
!596 = !DIGlobalVariableExpression(var: !597, expr: !DIExpression())
!597 = distinct !DIGlobalVariable(name: "type internal/reflectlite.badSyntax", scope: !41, file: !41, line: 1, type: !598, isLocal: false, isDefinition: true, align: 64)
!598 = !DICompositeType(tag: DW_TAG_structure_type, size: 640, align: 64, elements: !599)
!599 = !{!568, !569, !570, !600, !601, !602, !603, !604}
!600 = !DIDerivedType(tag: DW_TAG_member, name: "ptrTo", baseType: !9, size: 64, align: 64, offset: 128)
!601 = !DIDerivedType(tag: DW_TAG_member, name: "underlying", baseType: !9, size: 64, align: 64, offset: 192)
!602 = !DIDerivedType(tag: DW_TAG_member, name: "pkgpath", baseType: !9, size: 64, align: 64, offset: 256)
!603 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !573, size: 128, align: 64, offset: 320)
!604 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !605, size: 176, align: 8, offset: 448)
!605 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 176, align: 8, elements: !606)
!606 = !{!607}
!607 = !DISubrange(count: 22, lowerBound: 0)
!608 = !DIGlobalVariableExpression(var: !609, expr: !DIExpression())
!609 = distinct !DIGlobalVariable(scope: null, file: !485, line: 250, type: !610, isLocal: true, isDefinition: true)
!610 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 16, align: 8, elements: !611)
!611 = !{!612}
!612 = !DISubrange(count: 2, lowerBound: 0)
!613 = !DIGlobalVariableExpression(var: !614, expr: !DIExpression())
!614 = distinct !DIGlobalVariable(scope: null, file: !485, line: 251, type: !406, isLocal: true, isDefinition: true)
!615 = !DIGlobalVariableExpression(var: !616, expr: !DIExpression())
!616 = distinct !DIGlobalVariable(scope: null, file: !485, line: 252, type: !406, isLocal: true, isDefinition: true)
!617 = !DIGlobalVariableExpression(var: !618, expr: !DIExpression())
!618 = distinct !DIGlobalVariable(scope: null, file: !485, line: 278, type: !610, isLocal: true, isDefinition: true)
!619 = !DIGlobalVariableExpression(var: !620, expr: !DIExpression())
!620 = distinct !DIGlobalVariable(scope: null, file: !485, line: 280, type: !610, isLocal: true, isDefinition: true)
!621 = !DIGlobalVariableExpression(var: !622, expr: !DIExpression())
!622 = distinct !DIGlobalVariable(scope: null, file: !485, line: 282, type: !610, isLocal: true, isDefinition: true)
!623 = !DIGlobalVariableExpression(var: !624, expr: !DIExpression())
!624 = distinct !DIGlobalVariable(scope: null, file: !485, line: 284, type: !610, isLocal: true, isDefinition: true)
!625 = !DIGlobalVariableExpression(var: !626, expr: !DIExpression())
!626 = distinct !DIGlobalVariable(scope: null, file: !485, line: 286, type: !610, isLocal: true, isDefinition: true)
!627 = !DIGlobalVariableExpression(var: !628, expr: !DIExpression())
!628 = distinct !DIGlobalVariable(scope: null, file: !485, line: 288, type: !610, isLocal: true, isDefinition: true)
!629 = !DIGlobalVariableExpression(var: !630, expr: !DIExpression())
!630 = distinct !DIGlobalVariable(scope: null, file: !485, line: 290, type: !610, isLocal: true, isDefinition: true)
!631 = !DIGlobalVariableExpression(var: !632, expr: !DIExpression())
!632 = distinct !DIGlobalVariable(scope: null, file: !485, line: 294, type: !610, isLocal: true, isDefinition: true)
!633 = !DIGlobalVariableExpression(var: !634, expr: !DIExpression())
!634 = distinct !DIGlobalVariable(scope: null, file: !485, line: 295, type: !406, isLocal: true, isDefinition: true)
!635 = !DIGlobalVariableExpression(var: !636, expr: !DIExpression())
!636 = distinct !DIGlobalVariable(scope: null, file: !485, line: 296, type: !406, isLocal: true, isDefinition: true)
!637 = !DIGlobalVariableExpression(var: !638, expr: !DIExpression())
!638 = distinct !DIGlobalVariable(scope: null, file: !485, line: 306, type: !610, isLocal: true, isDefinition: true)
!639 = !DIGlobalVariableExpression(var: !640, expr: !DIExpression())
!640 = distinct !DIGlobalVariable(scope: null, file: !485, line: 308, type: !406, isLocal: true, isDefinition: true)
!641 = !DIGlobalVariableExpression(var: !642, expr: !DIExpression())
!642 = distinct !DIGlobalVariable(scope: null, file: !485, line: 301, type: !610, isLocal: true, isDefinition: true)
!643 = !DIGlobalVariableExpression(var: !644, expr: !DIExpression())
!644 = distinct !DIGlobalVariable(scope: null, file: !485, line: 303, type: !406, isLocal: true, isDefinition: true)
!645 = !DIGlobalVariableExpression(var: !646, expr: !DIExpression())
!646 = distinct !DIGlobalVariable(scope: null, file: !647, line: 1, type: !96, isLocal: true, isDefinition: true)
!647 = !DIFile(filename: "swapper.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/reflectlite")
!648 = !DIGlobalVariableExpression(var: !649, expr: !DIExpression())
!649 = distinct !DIGlobalVariable(name: "type *struct{Method string; Kind internal/reflectlite.Kind}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!650 = !DIGlobalVariableExpression(var: !651, expr: !DIExpression())
!651 = distinct !DIGlobalVariable(name: "type *string", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!652 = !DIGlobalVariableExpression(var: !653, expr: !DIExpression())
!653 = distinct !DIGlobalVariable(name: "type string", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!654 = !DIGlobalVariableExpression(var: !655, expr: !DIExpression())
!655 = distinct !DIGlobalVariable(name: "reflect/types.signature:String:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!656 = !DIGlobalVariableExpression(var: !657, expr: !DIExpression())
!657 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !658, isLocal: true, isDefinition: true)
!658 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 200, align: 8, elements: !659)
!659 = !{!660}
!660 = !DISubrange(count: 25, lowerBound: 0)
!661 = !DIGlobalVariableExpression(var: !662, expr: !DIExpression())
!662 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !123, isLocal: true, isDefinition: true)
!663 = !DIGlobalVariableExpression(var: !664, expr: !DIExpression())
!664 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.Kind", scope: !41, file: !41, line: 1, type: !566, isLocal: false, isDefinition: true, align: 64)
!665 = !DIGlobalVariableExpression(var: !666, expr: !DIExpression())
!666 = distinct !DIGlobalVariable(name: "type internal/reflectlite.Kind", scope: !41, file: !41, line: 1, type: !667, isLocal: false, isDefinition: true, align: 64)
!667 = !DICompositeType(tag: DW_TAG_structure_type, size: 640, align: 64, elements: !668)
!668 = !{!568, !569, !570, !600, !601, !602, !603, !669}
!669 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !670, size: 136, align: 8, offset: 448)
!670 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 136, align: 8, elements: !671)
!671 = !{!672}
!672 = !DISubrange(count: 17, lowerBound: 0)
!673 = !DIGlobalVariableExpression(var: !674, expr: !DIExpression())
!674 = distinct !DIGlobalVariable(name: "type struct{Method string; Kind internal/reflectlite.Kind}", scope: !41, file: !41, line: 1, type: !675, isLocal: false, isDefinition: true, align: 64)
!675 = !DICompositeType(tag: DW_TAG_structure_type, size: 576, align: 64, elements: !676)
!676 = !{!44, !51, !46, !584, !585, !586, !587, !677}
!677 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !678, size: 256, align: 64, offset: 320)
!678 = !DICompositeType(tag: DW_TAG_array_type, baseType: !590, size: 256, align: 64, elements: !611)
!679 = !DIGlobalVariableExpression(var: !680, expr: !DIExpression())
!680 = distinct !DIGlobalVariable(name: "type internal/reflectlite.ValueError", scope: !41, file: !41, line: 1, type: !681, isLocal: false, isDefinition: true, align: 64)
!681 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !682)
!682 = !{!44, !51, !46, !683, !684, !685}
!683 = !DIDerivedType(tag: DW_TAG_member, name: "underlying", baseType: !9, size: 64, align: 64, offset: 128)
!684 = !DIDerivedType(tag: DW_TAG_member, name: "pkgpath", baseType: !9, size: 64, align: 64, offset: 192)
!685 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !686, size: 184, align: 8, offset: 256)
!686 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 184, align: 8, elements: !687)
!687 = !{!688}
!688 = !DISubrange(count: 23, lowerBound: 0)
!689 = !DIGlobalVariableExpression(var: !690, expr: !DIExpression())
!690 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.ValueError", scope: !41, file: !41, line: 1, type: !566, isLocal: false, isDefinition: true, align: 64)
!691 = !DIGlobalVariableExpression(var: !692, expr: !DIExpression())
!692 = distinct !DIGlobalVariable(scope: null, file: !647, line: 1, type: !693, isLocal: true, isDefinition: true)
!693 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 264, align: 8, elements: !694)
!694 = !{!695}
!695 = !DISubrange(count: 33, lowerBound: 0)
!696 = !DIGlobalVariableExpression(var: !697, expr: !DIExpression())
!697 = distinct !DIGlobalVariable(scope: null, file: !492, line: 60, type: !96, isLocal: true, isDefinition: true)
!698 = !DIGlobalVariableExpression(var: !699, expr: !DIExpression())
!699 = distinct !DIGlobalVariable(scope: null, file: !492, line: 62, type: !74, isLocal: true, isDefinition: true)
!700 = !DIGlobalVariableExpression(var: !701, expr: !DIExpression())
!701 = distinct !DIGlobalVariable(scope: null, file: !492, line: 64, type: !109, isLocal: true, isDefinition: true)
!702 = !DIGlobalVariableExpression(var: !703, expr: !DIExpression())
!703 = distinct !DIGlobalVariable(scope: null, file: !492, line: 66, type: !74, isLocal: true, isDefinition: true)
!704 = !DIGlobalVariableExpression(var: !705, expr: !DIExpression())
!705 = distinct !DIGlobalVariable(scope: null, file: !492, line: 68, type: !509, isLocal: true, isDefinition: true)
!706 = !DIGlobalVariableExpression(var: !707, expr: !DIExpression())
!707 = distinct !DIGlobalVariable(scope: null, file: !492, line: 70, type: !509, isLocal: true, isDefinition: true)
!708 = !DIGlobalVariableExpression(var: !709, expr: !DIExpression())
!709 = distinct !DIGlobalVariable(scope: null, file: !492, line: 72, type: !509, isLocal: true, isDefinition: true)
!710 = !DIGlobalVariableExpression(var: !711, expr: !DIExpression())
!711 = distinct !DIGlobalVariable(scope: null, file: !492, line: 74, type: !74, isLocal: true, isDefinition: true)
!712 = !DIGlobalVariableExpression(var: !713, expr: !DIExpression())
!713 = distinct !DIGlobalVariable(scope: null, file: !492, line: 76, type: !509, isLocal: true, isDefinition: true)
!714 = !DIGlobalVariableExpression(var: !715, expr: !DIExpression())
!715 = distinct !DIGlobalVariable(scope: null, file: !492, line: 78, type: !123, isLocal: true, isDefinition: true)
!716 = !DIGlobalVariableExpression(var: !717, expr: !DIExpression())
!717 = distinct !DIGlobalVariable(scope: null, file: !492, line: 80, type: !123, isLocal: true, isDefinition: true)
!718 = !DIGlobalVariableExpression(var: !719, expr: !DIExpression())
!719 = distinct !DIGlobalVariable(scope: null, file: !492, line: 82, type: !123, isLocal: true, isDefinition: true)
!720 = !DIGlobalVariableExpression(var: !721, expr: !DIExpression())
!721 = distinct !DIGlobalVariable(scope: null, file: !492, line: 84, type: !96, isLocal: true, isDefinition: true)
!722 = !DIGlobalVariableExpression(var: !723, expr: !DIExpression())
!723 = distinct !DIGlobalVariable(scope: null, file: !492, line: 86, type: !96, isLocal: true, isDefinition: true)
!724 = !DIGlobalVariableExpression(var: !725, expr: !DIExpression())
!725 = distinct !DIGlobalVariable(scope: null, file: !492, line: 88, type: !96, isLocal: true, isDefinition: true)
!726 = !DIGlobalVariableExpression(var: !727, expr: !DIExpression())
!727 = distinct !DIGlobalVariable(scope: null, file: !492, line: 90, type: !62, isLocal: true, isDefinition: true)
!728 = !DIGlobalVariableExpression(var: !729, expr: !DIExpression())
!729 = distinct !DIGlobalVariable(scope: null, file: !492, line: 92, type: !730, isLocal: true, isDefinition: true)
!730 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 80, align: 8, elements: !378)
!731 = !DIGlobalVariableExpression(var: !732, expr: !DIExpression())
!732 = distinct !DIGlobalVariable(scope: null, file: !492, line: 94, type: !123, isLocal: true, isDefinition: true)
!733 = !DIGlobalVariableExpression(var: !734, expr: !DIExpression())
!734 = distinct !DIGlobalVariable(scope: null, file: !492, line: 96, type: !552, isLocal: true, isDefinition: true)
!735 = !DIGlobalVariableExpression(var: !736, expr: !DIExpression())
!736 = distinct !DIGlobalVariable(scope: null, file: !492, line: 98, type: !74, isLocal: true, isDefinition: true)
!737 = !DIGlobalVariableExpression(var: !738, expr: !DIExpression())
!738 = distinct !DIGlobalVariable(scope: null, file: !492, line: 100, type: !62, isLocal: true, isDefinition: true)
!739 = !DIGlobalVariableExpression(var: !740, expr: !DIExpression())
!740 = distinct !DIGlobalVariable(scope: null, file: !492, line: 102, type: !109, isLocal: true, isDefinition: true)
!741 = !DIGlobalVariableExpression(var: !742, expr: !DIExpression())
!742 = distinct !DIGlobalVariable(scope: null, file: !492, line: 104, type: !509, isLocal: true, isDefinition: true)
!743 = !DIGlobalVariableExpression(var: !744, expr: !DIExpression())
!744 = distinct !DIGlobalVariable(scope: null, file: !492, line: 106, type: !509, isLocal: true, isDefinition: true)
!745 = !DIGlobalVariableExpression(var: !746, expr: !DIExpression())
!746 = distinct !DIGlobalVariable(scope: null, file: !492, line: 108, type: !74, isLocal: true, isDefinition: true)
!747 = !DIGlobalVariableExpression(var: !748, expr: !DIExpression())
!748 = distinct !DIGlobalVariable(scope: null, file: !492, line: 110, type: !109, isLocal: true, isDefinition: true)
!749 = !DIGlobalVariableExpression(var: !750, expr: !DIExpression())
!750 = distinct !DIGlobalVariable(scope: null, file: !492, line: 112, type: !123, isLocal: true, isDefinition: true)
!751 = !DIGlobalVariableExpression(var: !752, expr: !DIExpression())
!752 = distinct !DIGlobalVariable(scope: null, file: !492, line: 114, type: !74, isLocal: true, isDefinition: true)
!753 = !DIGlobalVariableExpression(var: !754, expr: !DIExpression())
!754 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !755, isLocal: true, isDefinition: true)
!755 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 352, align: 8, elements: !756)
!756 = !{!757}
!757 = !DISubrange(count: 44, lowerBound: 0)
!758 = !DIGlobalVariableExpression(var: !759, expr: !DIExpression())
!759 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !760, isLocal: true, isDefinition: true)
!760 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 320, align: 8, elements: !761)
!761 = !{!762}
!762 = !DISubrange(count: 40, lowerBound: 0)
!763 = !DIGlobalVariableExpression(var: !764, expr: !DIExpression())
!764 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !765, isLocal: true, isDefinition: true)
!765 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 288, align: 8, elements: !766)
!766 = !{!767}
!767 = !DISubrange(count: 36, lowerBound: 0)
!768 = !DIGlobalVariableExpression(var: !769, expr: !DIExpression())
!769 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !770, isLocal: true, isDefinition: true)
!770 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 304, align: 8, elements: !771)
!771 = !{!772}
!772 = !DISubrange(count: 38, lowerBound: 0)
!773 = !DIGlobalVariableExpression(var: !774, expr: !DIExpression())
!774 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !775, isLocal: true, isDefinition: true)
!775 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 256, align: 8, elements: !250)
!776 = !DIGlobalVariableExpression(var: !777, expr: !DIExpression())
!777 = distinct !DIGlobalVariable(name: "type *struct{Method string}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!778 = !DIGlobalVariableExpression(var: !779, expr: !DIExpression())
!779 = distinct !DIGlobalVariable(name: "type struct{Method string}", scope: !41, file: !41, line: 1, type: !780, isLocal: false, isDefinition: true, align: 64)
!780 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !781)
!781 = !{!44, !51, !46, !584, !585, !586, !587, !782}
!782 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !783, size: 128, align: 64, offset: 320)
!783 = !DICompositeType(tag: DW_TAG_array_type, baseType: !590, size: 128, align: 64, elements: !234)
!784 = !DIGlobalVariableExpression(var: !785, expr: !DIExpression())
!785 = distinct !DIGlobalVariable(name: "type internal/reflectlite.TypeError", scope: !41, file: !41, line: 1, type: !786, isLocal: false, isDefinition: true, align: 64)
!786 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !787)
!787 = !{!44, !51, !46, !683, !684, !788}
!788 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !605, size: 176, align: 8, offset: 256)
!789 = !DIGlobalVariableExpression(var: !790, expr: !DIExpression())
!790 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.TypeError", scope: !41, file: !41, line: 1, type: !566, isLocal: false, isDefinition: true, align: 64)
!791 = !DIGlobalVariableExpression(var: !792, expr: !DIExpression())
!792 = distinct !DIGlobalVariable(name: "reflect/types.signature:Align:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!793 = !DIGlobalVariableExpression(var: !794, expr: !DIExpression())
!794 = distinct !DIGlobalVariable(name: "reflect/types.signature:AssignableTo:func:{named:internal/reflectlite.Type}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!795 = !DIGlobalVariableExpression(var: !796, expr: !DIExpression())
!796 = distinct !DIGlobalVariable(name: "reflect/types.signature:Bits:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!797 = !DIGlobalVariableExpression(var: !798, expr: !DIExpression())
!798 = distinct !DIGlobalVariable(name: "reflect/types.signature:ChanDir:func:{}{named:internal/reflectlite.ChanDir}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!799 = !DIGlobalVariableExpression(var: !800, expr: !DIExpression())
!800 = distinct !DIGlobalVariable(name: "reflect/types.signature:Comparable:func:{}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!801 = !DIGlobalVariableExpression(var: !802, expr: !DIExpression())
!802 = distinct !DIGlobalVariable(name: "reflect/types.signature:ConvertibleTo:func:{pointer:named:internal/reflectlite.RawType}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!803 = !DIGlobalVariableExpression(var: !804, expr: !DIExpression())
!804 = distinct !DIGlobalVariable(name: "reflect/types.signature:Elem:func:{}{named:internal/reflectlite.Type}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!805 = !DIGlobalVariableExpression(var: !806, expr: !DIExpression())
!806 = distinct !DIGlobalVariable(name: "reflect/types.signature:Field:func:{basic:int}{named:internal/reflectlite.StructField}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!807 = !DIGlobalVariableExpression(var: !808, expr: !DIExpression())
!808 = distinct !DIGlobalVariable(name: "reflect/types.signature:FieldAlign:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!809 = !DIGlobalVariableExpression(var: !810, expr: !DIExpression())
!810 = distinct !DIGlobalVariable(name: "reflect/types.signature:FieldByIndex:func:{slice:basic:int}{named:internal/reflectlite.StructField}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!811 = !DIGlobalVariableExpression(var: !812, expr: !DIExpression())
!812 = distinct !DIGlobalVariable(name: "reflect/types.signature:FieldByName:func:{basic:string}{named:internal/reflectlite.StructField,basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!813 = !DIGlobalVariableExpression(var: !814, expr: !DIExpression())
!814 = distinct !DIGlobalVariable(name: "reflect/types.signature:FieldByNameFunc:func:{func:{basic:string}{basic:bool}}{named:internal/reflectlite.StructField,basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!815 = !DIGlobalVariableExpression(var: !816, expr: !DIExpression())
!816 = distinct !DIGlobalVariable(name: "reflect/types.signature:Implements:func:{named:internal/reflectlite.Type}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!817 = !DIGlobalVariableExpression(var: !818, expr: !DIExpression())
!818 = distinct !DIGlobalVariable(name: "reflect/types.signature:Key:func:{}{named:internal/reflectlite.Type}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!819 = !DIGlobalVariableExpression(var: !820, expr: !DIExpression())
!820 = distinct !DIGlobalVariable(name: "reflect/types.signature:Kind:func:{}{named:internal/reflectlite.Kind}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!821 = !DIGlobalVariableExpression(var: !822, expr: !DIExpression())
!822 = distinct !DIGlobalVariable(name: "reflect/types.signature:Len:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!823 = !DIGlobalVariableExpression(var: !824, expr: !DIExpression())
!824 = distinct !DIGlobalVariable(name: "reflect/types.signature:Name:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!825 = !DIGlobalVariableExpression(var: !826, expr: !DIExpression())
!826 = distinct !DIGlobalVariable(name: "reflect/types.signature:NumField:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!827 = !DIGlobalVariableExpression(var: !828, expr: !DIExpression())
!828 = distinct !DIGlobalVariable(name: "reflect/types.signature:NumMethod:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!829 = !DIGlobalVariableExpression(var: !830, expr: !DIExpression())
!830 = distinct !DIGlobalVariable(name: "reflect/types.signature:OverflowComplex:func:{basic:complex128}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!831 = !DIGlobalVariableExpression(var: !832, expr: !DIExpression())
!832 = distinct !DIGlobalVariable(name: "reflect/types.signature:OverflowFloat:func:{basic:float64}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!833 = !DIGlobalVariableExpression(var: !834, expr: !DIExpression())
!834 = distinct !DIGlobalVariable(name: "reflect/types.signature:OverflowInt:func:{basic:int64}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!835 = !DIGlobalVariableExpression(var: !836, expr: !DIExpression())
!836 = distinct !DIGlobalVariable(name: "reflect/types.signature:OverflowUint:func:{basic:uint64}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!837 = !DIGlobalVariableExpression(var: !838, expr: !DIExpression())
!838 = distinct !DIGlobalVariable(name: "reflect/types.signature:PkgPath:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!839 = !DIGlobalVariableExpression(var: !840, expr: !DIExpression())
!840 = distinct !DIGlobalVariable(name: "reflect/types.signature:Size:func:{}{basic:uintptr}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!841 = !DIGlobalVariableExpression(var: !842, expr: !DIExpression())
!842 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.elem:func:{}{pointer:named:internal/reflectlite.RawType}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!843 = !DIGlobalVariableExpression(var: !844, expr: !DIExpression())
!844 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.gcLayout:func:{}{basic:unsafe.Pointer}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!845 = !DIGlobalVariableExpression(var: !846, expr: !DIExpression())
!846 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.hashmapTypeInfo:func:{}{basic:unsafe.Pointer}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!847 = !DIGlobalVariableExpression(var: !848, expr: !DIExpression())
!848 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.isBinary:func:{}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!849 = !DIGlobalVariableExpression(var: !850, expr: !DIExpression())
!850 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.isNamed:func:{}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!851 = !DIGlobalVariableExpression(var: !852, expr: !DIExpression())
!852 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.isNamedForAssign:func:{}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!853 = !DIGlobalVariableExpression(var: !854, expr: !DIExpression())
!854 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.key:func:{}{pointer:named:internal/reflectlite.RawType}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!855 = !DIGlobalVariableExpression(var: !856, expr: !DIExpression())
!856 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.name:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!857 = !DIGlobalVariableExpression(var: !858, expr: !DIExpression())
!858 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.ptrtag:func:{}{basic:uintptr}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!859 = !DIGlobalVariableExpression(var: !860, expr: !DIExpression())
!860 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.rawField:func:{basic:int}{named:internal/reflectlite.rawStructField}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!861 = !DIGlobalVariableExpression(var: !862, expr: !DIExpression())
!862 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.rawFieldByNameFunc:func:{func:{basic:string}{basic:bool}}{named:internal/reflectlite.rawStructField,slice:basic:int,basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!863 = !DIGlobalVariableExpression(var: !864, expr: !DIExpression())
!864 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.rawFieldDescriptor:func:{basic:int}{pointer:named:internal/reflectlite.structType,pointer:named:internal/reflectlite.structField}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!865 = !DIGlobalVariableExpression(var: !866, expr: !DIExpression())
!866 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.underlying:func:{}{pointer:named:internal/reflectlite.RawType}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!867 = !DIGlobalVariableExpression(var: !868, expr: !DIExpression())
!868 = distinct !DIGlobalVariable(name: "type *struct{meta uint8}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!869 = !DIGlobalVariableExpression(var: !870, expr: !DIExpression())
!870 = distinct !DIGlobalVariable(name: "type struct{meta uint8}", scope: !41, file: !41, line: 1, type: !780, isLocal: false, isDefinition: true, align: 64)
!871 = !DIGlobalVariableExpression(var: !872, expr: !DIExpression())
!872 = distinct !DIGlobalVariable(name: "type internal/reflectlite.RawType", scope: !41, file: !41, line: 1, type: !873, isLocal: false, isDefinition: true, align: 64)
!873 = !DICompositeType(tag: DW_TAG_structure_type, size: 832, align: 64, elements: !874)
!874 = !{!568, !569, !570, !600, !601, !602, !875, !880}
!875 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !876, size: 320, align: 64, offset: 320)
!876 = !DICompositeType(tag: DW_TAG_structure_type, size: 320, align: 64, elements: !877)
!877 = !{!575, !878}
!878 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !879, size: 256, align: 64, offset: 64)
!879 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 256, align: 64, elements: !75)
!880 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !881, size: 160, align: 8, offset: 640)
!881 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 160, align: 8, elements: !142)
!882 = !DIGlobalVariableExpression(var: !883, expr: !DIExpression())
!883 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !884, isLocal: true, isDefinition: true)
!884 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 224, align: 8, elements: !885)
!885 = !{!886}
!886 = !DISubrange(count: 28, lowerBound: 0)
!887 = !DIGlobalVariableExpression(var: !888, expr: !DIExpression())
!888 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !406, isLocal: true, isDefinition: true)
!889 = !DIGlobalVariableExpression(var: !890, expr: !DIExpression())
!890 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !884, isLocal: true, isDefinition: true)
!891 = !DIGlobalVariableExpression(var: !892, expr: !DIExpression())
!892 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !91, isLocal: true, isDefinition: true)
!893 = !DIGlobalVariableExpression(var: !894, expr: !DIExpression())
!894 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !884, isLocal: true, isDefinition: true)
!895 = !DIGlobalVariableExpression(var: !896, expr: !DIExpression())
!896 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !57, isLocal: true, isDefinition: true)
!897 = !DIGlobalVariableExpression(var: !898, expr: !DIExpression())
!898 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !884, isLocal: true, isDefinition: true)
!899 = !DIGlobalVariableExpression(var: !900, expr: !DIExpression())
!900 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !535, isLocal: true, isDefinition: true)
!901 = !DIGlobalVariableExpression(var: !902, expr: !DIExpression())
!902 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.RawType", scope: !41, file: !41, line: 1, type: !903, isLocal: false, isDefinition: true, align: 64)
!903 = !DICompositeType(tag: DW_TAG_structure_type, size: 2752, align: 64, elements: !904)
!904 = !{!568, !569, !570, !571, !905}
!905 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !906, size: 2560, align: 64, offset: 192)
!906 = !DICompositeType(tag: DW_TAG_structure_type, size: 2560, align: 64, elements: !907)
!907 = !{!575, !908}
!908 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !909, size: 2496, align: 64, offset: 64)
!909 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 2496, align: 64, elements: !910)
!910 = !{!911}
!911 = !DISubrange(count: 39, lowerBound: 0)
!912 = !DIGlobalVariableExpression(var: !913, expr: !DIExpression())
!913 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !406, isLocal: true, isDefinition: true)
!914 = !DIGlobalVariableExpression(var: !915, expr: !DIExpression())
!915 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !190, isLocal: true, isDefinition: true)
!916 = !DIGlobalVariableExpression(var: !917, expr: !DIExpression())
!917 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !918, isLocal: true, isDefinition: true)
!918 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 136, align: 8, elements: !671)
!919 = !DIGlobalVariableExpression(var: !920, expr: !DIExpression())
!920 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1080, type: !96, isLocal: true, isDefinition: true)
!921 = !DIGlobalVariableExpression(var: !922, expr: !DIExpression())
!922 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !164, isLocal: true, isDefinition: true)
!923 = !DIGlobalVariableExpression(var: !924, expr: !DIExpression())
!924 = distinct !DIGlobalVariable(scope: null, file: !492, line: 358, type: !96, isLocal: true, isDefinition: true)
!925 = !DIGlobalVariableExpression(var: !926, expr: !DIExpression())
!926 = distinct !DIGlobalVariable(scope: null, file: !492, line: 360, type: !96, isLocal: true, isDefinition: true)
!927 = !DIGlobalVariableExpression(var: !928, expr: !DIExpression())
!928 = distinct !DIGlobalVariable(scope: null, file: !492, line: 367, type: !123, isLocal: true, isDefinition: true)
!929 = !DIGlobalVariableExpression(var: !930, expr: !DIExpression())
!930 = distinct !DIGlobalVariable(scope: null, file: !492, line: 367, type: !233, isLocal: true, isDefinition: true)
!931 = !DIGlobalVariableExpression(var: !932, expr: !DIExpression())
!932 = distinct !DIGlobalVariable(scope: null, file: !492, line: 369, type: !509, isLocal: true, isDefinition: true)
!933 = !DIGlobalVariableExpression(var: !934, expr: !DIExpression())
!934 = distinct !DIGlobalVariable(scope: null, file: !492, line: 373, type: !233, isLocal: true, isDefinition: true)
!935 = !DIGlobalVariableExpression(var: !936, expr: !DIExpression())
!936 = distinct !DIGlobalVariable(scope: null, file: !492, line: 375, type: !610, isLocal: true, isDefinition: true)
!937 = !DIGlobalVariableExpression(var: !938, expr: !DIExpression())
!938 = distinct !DIGlobalVariable(scope: null, file: !492, line: 377, type: !233, isLocal: true, isDefinition: true)
!939 = !DIGlobalVariableExpression(var: !940, expr: !DIExpression())
!940 = distinct !DIGlobalVariable(scope: null, file: !492, line: 377, type: !233, isLocal: true, isDefinition: true)
!941 = !DIGlobalVariableExpression(var: !942, expr: !DIExpression())
!942 = distinct !DIGlobalVariable(scope: null, file: !492, line: 379, type: !74, isLocal: true, isDefinition: true)
!943 = !DIGlobalVariableExpression(var: !944, expr: !DIExpression())
!944 = distinct !DIGlobalVariable(scope: null, file: !492, line: 379, type: !233, isLocal: true, isDefinition: true)
!945 = !DIGlobalVariableExpression(var: !946, expr: !DIExpression())
!946 = distinct !DIGlobalVariable(scope: null, file: !492, line: 383, type: !62, isLocal: true, isDefinition: true)
!947 = !DIGlobalVariableExpression(var: !948, expr: !DIExpression())
!948 = distinct !DIGlobalVariable(scope: null, file: !492, line: 385, type: !522, isLocal: true, isDefinition: true)
!949 = !DIGlobalVariableExpression(var: !950, expr: !DIExpression())
!950 = distinct !DIGlobalVariable(scope: null, file: !492, line: 388, type: !233, isLocal: true, isDefinition: true)
!951 = !DIGlobalVariableExpression(var: !952, expr: !DIExpression())
!952 = distinct !DIGlobalVariable(scope: null, file: !492, line: 388, type: !233, isLocal: true, isDefinition: true)
!953 = !DIGlobalVariableExpression(var: !954, expr: !DIExpression())
!954 = distinct !DIGlobalVariable(scope: null, file: !492, line: 390, type: !233, isLocal: true, isDefinition: true)
!955 = !DIGlobalVariableExpression(var: !956, expr: !DIExpression())
!956 = distinct !DIGlobalVariable(scope: null, file: !492, line: 394, type: !233, isLocal: true, isDefinition: true)
!957 = !DIGlobalVariableExpression(var: !958, expr: !DIExpression())
!958 = distinct !DIGlobalVariable(scope: null, file: !492, line: 397, type: !610, isLocal: true, isDefinition: true)
!959 = !DIGlobalVariableExpression(var: !960, expr: !DIExpression())
!960 = distinct !DIGlobalVariable(scope: null, file: !492, line: 401, type: !535, isLocal: true, isDefinition: true)
!961 = !DIGlobalVariableExpression(var: !962, expr: !DIExpression())
!962 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !522, isLocal: true, isDefinition: true)
!963 = !DIGlobalVariableExpression(var: !964, expr: !DIExpression())
!964 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !965, isLocal: true, isDefinition: true)
!965 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 248, align: 8, elements: !966)
!966 = !{!967}
!967 = !DISubrange(count: 31, lowerBound: 0)
!968 = !DIGlobalVariableExpression(var: !969, expr: !DIExpression())
!969 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !693, isLocal: true, isDefinition: true)
!970 = !DIGlobalVariableExpression(var: !971, expr: !DIExpression())
!971 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !775, isLocal: true, isDefinition: true)
!972 = !DIGlobalVariableExpression(var: !973, expr: !DIExpression())
!973 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1334, type: !559, isLocal: true, isDefinition: true)
!974 = !DIGlobalVariableExpression(var: !975, expr: !DIExpression())
!975 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1334, type: !130, isLocal: true, isDefinition: true)
!976 = !DIGlobalVariableExpression(var: !977, expr: !DIExpression())
!977 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !775, isLocal: true, isDefinition: true)
!978 = !DIGlobalVariableExpression(var: !979, expr: !DIExpression())
!979 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !775, isLocal: true, isDefinition: true)
!980 = !DIGlobalVariableExpression(var: !981, expr: !DIExpression())
!981 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !693, isLocal: true, isDefinition: true)
!982 = !DIGlobalVariableExpression(var: !983, expr: !DIExpression())
!983 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !559, isLocal: true, isDefinition: true)
!984 = !DIGlobalVariableExpression(var: !985, expr: !DIExpression())
!985 = distinct !DIGlobalVariable(scope: null, file: !492, line: 1, type: !965, isLocal: true, isDefinition: true)
!986 = !DIGlobalVariableExpression(var: !987, expr: !DIExpression())
!987 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !218, isLocal: true, isDefinition: true)
!988 = !DIGlobalVariableExpression(var: !989, expr: !DIExpression())
!989 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !74, isLocal: true, isDefinition: true)
!990 = !DIGlobalVariableExpression(var: !991, expr: !DIExpression())
!991 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !509, isLocal: true, isDefinition: true)
!992 = !DIGlobalVariableExpression(var: !993, expr: !DIExpression())
!993 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !509, isLocal: true, isDefinition: true)
!994 = !DIGlobalVariableExpression(var: !995, expr: !DIExpression())
!995 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !509, isLocal: true, isDefinition: true)
!996 = !DIGlobalVariableExpression(var: !997, expr: !DIExpression())
!997 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !118, isLocal: true, isDefinition: true)
!998 = !DIGlobalVariableExpression(var: !999, expr: !DIExpression())
!999 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !208, isLocal: true, isDefinition: true)
!1000 = !DIGlobalVariableExpression(var: !1001, expr: !DIExpression())
!1001 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !109, isLocal: true, isDefinition: true)
!1002 = !DIGlobalVariableExpression(var: !1003, expr: !DIExpression())
!1003 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !509, isLocal: true, isDefinition: true)
!1004 = !DIGlobalVariableExpression(var: !1005, expr: !DIExpression())
!1005 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !96, isLocal: true, isDefinition: true)
!1006 = !DIGlobalVariableExpression(var: !1007, expr: !DIExpression())
!1007 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1538, type: !118, isLocal: true, isDefinition: true)
!1008 = !DIGlobalVariableExpression(var: !1009, expr: !DIExpression())
!1009 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1538, type: !1010, isLocal: true, isDefinition: true)
!1010 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 232, align: 8, elements: !1011)
!1011 = !{!1012}
!1012 = !DISubrange(count: 29, lowerBound: 0)
!1013 = !DIGlobalVariableExpression(var: !1014, expr: !DIExpression())
!1014 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !74, isLocal: true, isDefinition: true)
!1015 = !DIGlobalVariableExpression(var: !1016, expr: !DIExpression())
!1016 = distinct !DIGlobalVariable(scope: null, file: !544, line: 433, type: !765, isLocal: true, isDefinition: true)
!1017 = !DIGlobalVariableExpression(var: !1018, expr: !DIExpression())
!1018 = distinct !DIGlobalVariable(scope: null, file: !544, line: 433, type: !1019, isLocal: true, isDefinition: true)
!1019 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 152, align: 8, elements: !1020)
!1020 = !{!1021}
!1021 = !DISubrange(count: 19, lowerBound: 0)
!1022 = !DIGlobalVariableExpression(var: !1023, expr: !DIExpression())
!1023 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !693, isLocal: true, isDefinition: true)
!1024 = !DIGlobalVariableExpression(var: !1025, expr: !DIExpression())
!1025 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !509, isLocal: true, isDefinition: true)
!1026 = !DIGlobalVariableExpression(var: !1027, expr: !DIExpression())
!1027 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !535, isLocal: true, isDefinition: true)
!1028 = !DIGlobalVariableExpression(var: !1029, expr: !DIExpression())
!1029 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !213, isLocal: true, isDefinition: true)
!1030 = !DIGlobalVariableExpression(var: !1031, expr: !DIExpression())
!1031 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !406, isLocal: true, isDefinition: true)
!1032 = !DIGlobalVariableExpression(var: !1033, expr: !DIExpression())
!1033 = distinct !DIGlobalVariable(scope: null, file: !544, line: 2277, type: !1034, isLocal: true, isDefinition: true)
!1034 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 528, align: 8, elements: !1035)
!1035 = !{!1036}
!1036 = !DISubrange(count: 66, lowerBound: 0)
!1037 = !DIGlobalVariableExpression(var: !1038, expr: !DIExpression())
!1038 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !770, isLocal: true, isDefinition: true)
!1039 = !DIGlobalVariableExpression(var: !1040, expr: !DIExpression())
!1040 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !509, isLocal: true, isDefinition: true)
!1041 = !DIGlobalVariableExpression(var: !1042, expr: !DIExpression())
!1042 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.fieldByIndexError", scope: !41, file: !41, line: 1, type: !566, isLocal: false, isDefinition: true, align: 64)
!1043 = !DIGlobalVariableExpression(var: !1044, expr: !DIExpression())
!1044 = distinct !DIGlobalVariable(name: "type internal/reflectlite.fieldByIndexError", scope: !41, file: !41, line: 1, type: !1045, isLocal: false, isDefinition: true, align: 64)
!1045 = !DICompositeType(tag: DW_TAG_structure_type, size: 704, align: 64, elements: !1046)
!1046 = !{!568, !569, !570, !600, !601, !602, !603, !1047}
!1047 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1048, size: 240, align: 8, offset: 448)
!1048 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 240, align: 8, elements: !560)
!1049 = !DIGlobalVariableExpression(var: !1050, expr: !DIExpression())
!1050 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !57, isLocal: true, isDefinition: true)
!1051 = !DIGlobalVariableExpression(var: !1052, expr: !DIExpression())
!1052 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !57, isLocal: true, isDefinition: true)
!1053 = !DIGlobalVariableExpression(var: !1054, expr: !DIExpression())
!1054 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !509, isLocal: true, isDefinition: true)
!1055 = !DIGlobalVariableExpression(var: !1056, expr: !DIExpression())
!1056 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !509, isLocal: true, isDefinition: true)
!1057 = !DIGlobalVariableExpression(var: !1058, expr: !DIExpression())
!1058 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1010, isLocal: true, isDefinition: true)
!1059 = !DIGlobalVariableExpression(var: !1060, expr: !DIExpression())
!1060 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !74, isLocal: true, isDefinition: true)
!1061 = !DIGlobalVariableExpression(var: !1062, expr: !DIExpression())
!1062 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !693, isLocal: true, isDefinition: true)
!1063 = !DIGlobalVariableExpression(var: !1064, expr: !DIExpression())
!1064 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !509, isLocal: true, isDefinition: true)
!1065 = !DIGlobalVariableExpression(var: !1066, expr: !DIExpression())
!1066 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !109, isLocal: true, isDefinition: true)
!1067 = !DIGlobalVariableExpression(var: !1068, expr: !DIExpression())
!1068 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !118, isLocal: true, isDefinition: true)
!1069 = !DIGlobalVariableExpression(var: !1070, expr: !DIExpression())
!1070 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !509, isLocal: true, isDefinition: true)
!1071 = !DIGlobalVariableExpression(var: !1072, expr: !DIExpression())
!1072 = distinct !DIGlobalVariable(scope: null, file: !544, line: 227, type: !233, isLocal: true, isDefinition: true)
!1073 = !DIGlobalVariableExpression(var: !1074, expr: !DIExpression())
!1074 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !141, isLocal: true, isDefinition: true)
!1075 = !DIGlobalVariableExpression(var: !1076, expr: !DIExpression())
!1076 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !109, isLocal: true, isDefinition: true)
!1077 = !DIGlobalVariableExpression(var: !1078, expr: !DIExpression())
!1078 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !522, isLocal: true, isDefinition: true)
!1079 = !DIGlobalVariableExpression(var: !1080, expr: !DIExpression())
!1080 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1081, isLocal: true, isDefinition: true)
!1081 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 400, align: 8, elements: !1082)
!1082 = !{!1083}
!1083 = !DISubrange(count: 50, lowerBound: 0)
!1084 = !DIGlobalVariableExpression(var: !1085, expr: !DIExpression())
!1085 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !96, isLocal: true, isDefinition: true)
!1086 = !DIGlobalVariableExpression(var: !1087, expr: !DIExpression())
!1087 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1088, isLocal: true, isDefinition: true)
!1088 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 312, align: 8, elements: !910)
!1089 = !DIGlobalVariableExpression(var: !1090, expr: !DIExpression())
!1090 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1091, isLocal: true, isDefinition: true)
!1091 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 360, align: 8, elements: !1092)
!1092 = !{!1093}
!1093 = !DISubrange(count: 45, lowerBound: 0)
!1094 = !DIGlobalVariableExpression(var: !1095, expr: !DIExpression())
!1095 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1096, isLocal: true, isDefinition: true)
!1096 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 184, align: 8, elements: !687)
!1097 = !DIGlobalVariableExpression(var: !1098, expr: !DIExpression())
!1098 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !164, isLocal: true, isDefinition: true)
!1099 = !DIGlobalVariableExpression(var: !1100, expr: !DIExpression())
!1100 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !658, isLocal: true, isDefinition: true)
!1101 = !DIGlobalVariableExpression(var: !1102, expr: !DIExpression())
!1102 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1103, isLocal: true, isDefinition: true)
!1103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 208, align: 8, elements: !1104)
!1104 = !{!1105}
!1105 = !DISubrange(count: 26, lowerBound: 0)
!1106 = !DIGlobalVariableExpression(var: !1107, expr: !DIExpression())
!1107 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !118, isLocal: true, isDefinition: true)
!1108 = !DIGlobalVariableExpression(var: !1109, expr: !DIExpression())
!1109 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1332, type: !693, isLocal: true, isDefinition: true)
!1110 = !DIGlobalVariableExpression(var: !1111, expr: !DIExpression())
!1111 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1332, type: !884, isLocal: true, isDefinition: true)
!1112 = !DIGlobalVariableExpression(var: !1113, expr: !DIExpression())
!1113 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !96, isLocal: true, isDefinition: true)
!1114 = !DIGlobalVariableExpression(var: !1115, expr: !DIExpression())
!1115 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1116, isLocal: true, isDefinition: true)
!1116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 344, align: 8, elements: !1117)
!1117 = !{!1118}
!1118 = !DISubrange(count: 43, lowerBound: 0)
!1119 = !DIGlobalVariableExpression(var: !1120, expr: !DIExpression())
!1120 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !141, isLocal: true, isDefinition: true)
!1121 = !DIGlobalVariableExpression(var: !1122, expr: !DIExpression())
!1122 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1123, isLocal: true, isDefinition: true)
!1123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 392, align: 8, elements: !1124)
!1124 = !{!1125}
!1125 = !DISubrange(count: 49, lowerBound: 0)
!1126 = !DIGlobalVariableExpression(var: !1127, expr: !DIExpression())
!1127 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !730, isLocal: true, isDefinition: true)
!1128 = !DIGlobalVariableExpression(var: !1129, expr: !DIExpression())
!1129 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !522, isLocal: true, isDefinition: true)
!1130 = !DIGlobalVariableExpression(var: !1131, expr: !DIExpression())
!1131 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !123, isLocal: true, isDefinition: true)
!1132 = !DIGlobalVariableExpression(var: !1133, expr: !DIExpression())
!1133 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1134, isLocal: true, isDefinition: true)
!1134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 544, align: 8, elements: !1135)
!1135 = !{!1136}
!1136 = !DISubrange(count: 68, lowerBound: 0)
!1137 = !DIGlobalVariableExpression(var: !1138, expr: !DIExpression())
!1138 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1260, type: !760, isLocal: true, isDefinition: true)
!1139 = !DIGlobalVariableExpression(var: !1140, expr: !DIExpression())
!1140 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1260, type: !164, isLocal: true, isDefinition: true)
!1141 = !DIGlobalVariableExpression(var: !1142, expr: !DIExpression())
!1142 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1081, isLocal: true, isDefinition: true)
!1143 = !DIGlobalVariableExpression(var: !1144, expr: !DIExpression())
!1144 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1145, isLocal: true, isDefinition: true)
!1145 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 432, align: 8, elements: !1146)
!1146 = !{!1147}
!1147 = !DISubrange(count: 54, lowerBound: 0)
!1148 = !DIGlobalVariableExpression(var: !1149, expr: !DIExpression())
!1149 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !755, isLocal: true, isDefinition: true)
!1150 = !DIGlobalVariableExpression(var: !1151, expr: !DIExpression())
!1151 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !203, isLocal: true, isDefinition: true)
!1152 = !DIGlobalVariableExpression(var: !1153, expr: !DIExpression())
!1153 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1293, type: !208, isLocal: true, isDefinition: true)
!1154 = !DIGlobalVariableExpression(var: !1155, expr: !DIExpression())
!1155 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1293, type: !164, isLocal: true, isDefinition: true)
!1156 = !DIGlobalVariableExpression(var: !1157, expr: !DIExpression())
!1157 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1158, isLocal: true, isDefinition: true)
!1158 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 416, align: 8, elements: !1159)
!1159 = !{!1160}
!1160 = !DISubrange(count: 52, lowerBound: 0)
!1161 = !DIGlobalVariableExpression(var: !1162, expr: !DIExpression())
!1162 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1163, isLocal: true, isDefinition: true)
!1163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 448, align: 8, elements: !1164)
!1164 = !{!1165}
!1165 = !DISubrange(count: 56, lowerBound: 0)
!1166 = !DIGlobalVariableExpression(var: !1167, expr: !DIExpression())
!1167 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1168, isLocal: true, isDefinition: true)
!1168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 368, align: 8, elements: !1169)
!1169 = !{!1170}
!1170 = !DISubrange(count: 46, lowerBound: 0)
!1171 = !DIGlobalVariableExpression(var: !1172, expr: !DIExpression())
!1172 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !141, isLocal: true, isDefinition: true)
!1173 = !DIGlobalVariableExpression(var: !1174, expr: !DIExpression())
!1174 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1175, isLocal: true, isDefinition: true)
!1175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 376, align: 8, elements: !1176)
!1176 = !{!1177}
!1177 = !DISubrange(count: 47, lowerBound: 0)
!1178 = !DIGlobalVariableExpression(var: !1179, expr: !DIExpression())
!1179 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !57, isLocal: true, isDefinition: true)
!1180 = !DIGlobalVariableExpression(var: !1181, expr: !DIExpression())
!1181 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1182, isLocal: true, isDefinition: true)
!1182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 440, align: 8, elements: !1183)
!1183 = !{!1184}
!1184 = !DISubrange(count: 55, lowerBound: 0)
!1185 = !DIGlobalVariableExpression(var: !1186, expr: !DIExpression())
!1186 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !190, isLocal: true, isDefinition: true)
!1187 = !DIGlobalVariableExpression(var: !1188, expr: !DIExpression())
!1188 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !79, isLocal: true, isDefinition: true)
!1189 = !DIGlobalVariableExpression(var: !1190, expr: !DIExpression())
!1190 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !62, isLocal: true, isDefinition: true)
!1191 = !DIGlobalVariableExpression(var: !1192, expr: !DIExpression())
!1192 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !96, isLocal: true, isDefinition: true)
!1193 = !DIGlobalVariableExpression(var: !1194, expr: !DIExpression())
!1194 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !509, isLocal: true, isDefinition: true)
!1195 = !DIGlobalVariableExpression(var: !1196, expr: !DIExpression())
!1196 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1175, isLocal: true, isDefinition: true)
!1197 = !DIGlobalVariableExpression(var: !1198, expr: !DIExpression())
!1198 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1175, isLocal: true, isDefinition: true)
!1199 = !DIGlobalVariableExpression(var: !1200, expr: !DIExpression())
!1200 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !141, isLocal: true, isDefinition: true)
!1201 = !DIGlobalVariableExpression(var: !1202, expr: !DIExpression())
!1202 = distinct !DIGlobalVariable(scope: null, file: !544, line: 671, type: !233, isLocal: true, isDefinition: true)
!1203 = !DIGlobalVariableExpression(var: !1204, expr: !DIExpression())
!1204 = distinct !DIGlobalVariable(scope: null, file: !544, line: 671, type: !96, isLocal: true, isDefinition: true)
!1205 = !DIGlobalVariableExpression(var: !1206, expr: !DIExpression())
!1206 = distinct !DIGlobalVariable(scope: null, file: !544, line: 662, type: !406, isLocal: true, isDefinition: true)
!1207 = !DIGlobalVariableExpression(var: !1208, expr: !DIExpression())
!1208 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !74, isLocal: true, isDefinition: true)
!1209 = !DIGlobalVariableExpression(var: !1210, expr: !DIExpression())
!1210 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !91, isLocal: true, isDefinition: true)
!1211 = !DIGlobalVariableExpression(var: !1212, expr: !DIExpression())
!1212 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !693, isLocal: true, isDefinition: true)
!1213 = !DIGlobalVariableExpression(var: !1214, expr: !DIExpression())
!1214 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !559, isLocal: true, isDefinition: true)
!1215 = !DIGlobalVariableExpression(var: !1216, expr: !DIExpression())
!1216 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1123, isLocal: true, isDefinition: true)
!1217 = !DIGlobalVariableExpression(var: !1218, expr: !DIExpression())
!1218 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1088, isLocal: true, isDefinition: true)
!1219 = !DIGlobalVariableExpression(var: !1220, expr: !DIExpression())
!1220 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1081, isLocal: true, isDefinition: true)
!1221 = !DIGlobalVariableExpression(var: !1222, expr: !DIExpression())
!1222 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1223, isLocal: true, isDefinition: true)
!1223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 688, align: 8, elements: !1224)
!1224 = !{!1225}
!1225 = !DISubrange(count: 86, lowerBound: 0)
!1226 = !DIGlobalVariableExpression(var: !1227, expr: !DIExpression())
!1227 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !522, isLocal: true, isDefinition: true)
!1228 = !DIGlobalVariableExpression(var: !1229, expr: !DIExpression())
!1229 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1230, isLocal: true, isDefinition: true)
!1230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 408, align: 8, elements: !1231)
!1231 = !{!1232}
!1232 = !DISubrange(count: 51, lowerBound: 0)
!1233 = !DIGlobalVariableExpression(var: !1234, expr: !DIExpression())
!1234 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !218, isLocal: true, isDefinition: true)
!1235 = !DIGlobalVariableExpression(var: !1236, expr: !DIExpression())
!1236 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !109, isLocal: true, isDefinition: true)
!1237 = !DIGlobalVariableExpression(var: !1238, expr: !DIExpression())
!1238 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1808, type: !109, isLocal: true, isDefinition: true)
!1239 = !DIGlobalVariableExpression(var: !1240, expr: !DIExpression())
!1240 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !109, isLocal: true, isDefinition: true)
!1241 = !DIGlobalVariableExpression(var: !1242, expr: !DIExpression())
!1242 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1820, type: !109, isLocal: true, isDefinition: true)
!1243 = !DIGlobalVariableExpression(var: !1244, expr: !DIExpression())
!1244 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1245, isLocal: true, isDefinition: true)
!1245 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 280, align: 8, elements: !1246)
!1246 = !{!1247}
!1247 = !DISubrange(count: 35, lowerBound: 0)
!1248 = !DIGlobalVariableExpression(var: !1249, expr: !DIExpression())
!1249 = distinct !DIGlobalVariable(name: "internal/reflectlite.zerobuffer", linkageName: "internal/reflectlite.zerobuffer", scope: !544, file: !544, line: 1895, type: !9, isLocal: false, isDefinition: true, align: 64)
!1250 = !DIGlobalVariableExpression(var: !1251, expr: !DIExpression())
!1251 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1901, type: !775, isLocal: true, isDefinition: true)
!1252 = !DIGlobalVariableExpression(var: !1253, expr: !DIExpression())
!1253 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1902, type: !775, isLocal: true, isDefinition: true)
!1254 = !DIGlobalVariableExpression(var: !1255, expr: !DIExpression())
!1255 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1902, type: !775, isLocal: true, isDefinition: true)
!1256 = !DIGlobalVariableExpression(var: !1257, expr: !DIExpression())
!1257 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1967, type: !918, isLocal: true, isDefinition: true)
!1258 = !DIGlobalVariableExpression(var: !1259, expr: !DIExpression())
!1259 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1967, type: !552, isLocal: true, isDefinition: true)
!1260 = !DIGlobalVariableExpression(var: !1261, expr: !DIExpression())
!1261 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1969, type: !918, isLocal: true, isDefinition: true)
!1262 = !DIGlobalVariableExpression(var: !1263, expr: !DIExpression())
!1263 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1969, type: !74, isLocal: true, isDefinition: true)
!1264 = !DIGlobalVariableExpression(var: !1265, expr: !DIExpression())
!1265 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1969, type: !123, isLocal: true, isDefinition: true)
!1266 = !DIGlobalVariableExpression(var: !1267, expr: !DIExpression())
!1267 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1088, isLocal: true, isDefinition: true)
!1268 = !DIGlobalVariableExpression(var: !1269, expr: !DIExpression())
!1269 = distinct !DIGlobalVariable(scope: null, file: !544, line: 2001, type: !1270, isLocal: true, isDefinition: true)
!1270 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 168, align: 8, elements: !1271)
!1271 = !{!1272}
!1272 = !DISubrange(count: 21, lowerBound: 0)
!1273 = !DIGlobalVariableExpression(var: !1274, expr: !DIExpression())
!1274 = distinct !DIGlobalVariable(scope: null, file: !544, line: 2001, type: !233, isLocal: true, isDefinition: true)
!1275 = !DIGlobalVariableExpression(var: !1276, expr: !DIExpression())
!1276 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !208, isLocal: true, isDefinition: true)
!1277 = !DIGlobalVariableExpression(var: !1278, expr: !DIExpression())
!1278 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !57, isLocal: true, isDefinition: true)
!1279 = !DIGlobalVariableExpression(var: !1280, expr: !DIExpression())
!1280 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !123, isLocal: true, isDefinition: true)
!1281 = !DIGlobalVariableExpression(var: !1282, expr: !DIExpression())
!1282 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1283, isLocal: true, isDefinition: true)
!1283 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 272, align: 8, elements: !1284)
!1284 = !{!1285}
!1285 = !DISubrange(count: 34, lowerBound: 0)
!1286 = !DIGlobalVariableExpression(var: !1287, expr: !DIExpression())
!1287 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !965, isLocal: true, isDefinition: true)
!1288 = !DIGlobalVariableExpression(var: !1289, expr: !DIExpression())
!1289 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !96, isLocal: true, isDefinition: true)
!1290 = !DIGlobalVariableExpression(var: !1291, expr: !DIExpression())
!1291 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1116, isLocal: true, isDefinition: true)
!1292 = !DIGlobalVariableExpression(var: !1293, expr: !DIExpression())
!1293 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !522, isLocal: true, isDefinition: true)
!1294 = !DIGlobalVariableExpression(var: !1295, expr: !DIExpression())
!1295 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !770, isLocal: true, isDefinition: true)
!1296 = !DIGlobalVariableExpression(var: !1297, expr: !DIExpression())
!1297 = distinct !DIGlobalVariable(scope: null, file: !544, line: 1, type: !1091, isLocal: true, isDefinition: true)
!1298 = !DIGlobalVariableExpression(var: !1299, expr: !DIExpression())
!1299 = distinct !DIGlobalVariable(scope: null, file: !1300, line: 1, type: !164, isLocal: true, isDefinition: true)
!1300 = !DIFile(filename: "visiblefields.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/reflectlite")
!1301 = !DIGlobalVariableExpression(var: !1302, expr: !DIExpression())
!1302 = distinct !DIGlobalVariable(scope: null, file: !1300, line: 1, type: !760, isLocal: true, isDefinition: true)
!1303 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !1304)
!1304 = !{!1305, !1308, !1310, !1312}
!1305 = !DIGlobalVariableExpression(var: !1306, expr: !DIExpression())
!1306 = distinct !DIGlobalVariable(scope: null, file: !1307, line: 1, type: !535, isLocal: true, isDefinition: true)
!1307 = !DIFile(filename: "checkpoint.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime/interrupt")
!1308 = !DIGlobalVariableExpression(var: !1309, expr: !DIExpression())
!1309 = distinct !DIGlobalVariable(name: "type *string", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1310 = !DIGlobalVariableExpression(var: !1311, expr: !DIExpression())
!1311 = distinct !DIGlobalVariable(name: "type string", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1312 = !DIGlobalVariableExpression(var: !1313, expr: !DIExpression())
!1313 = distinct !DIGlobalVariable(scope: null, file: !1307, line: 1, type: !208, isLocal: true, isDefinition: true)
!1314 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !1315)
!1315 = !{!1316, !1319, !1325, !0}
!1316 = !DIGlobalVariableExpression(var: !1317, expr: !DIExpression())
!1317 = distinct !DIGlobalVariable(scope: null, file: !1318, line: 1, type: !559, isLocal: true, isDefinition: true)
!1318 = !DIFile(filename: "mutex-cooperative.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/task")
!1319 = !DIGlobalVariableExpression(var: !1320, expr: !DIExpression())
!1320 = distinct !DIGlobalVariable(scope: null, file: !1321, line: 1, type: !1322, isLocal: true, isDefinition: true)
!1321 = !DIFile(filename: "queue.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/task")
!1322 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 496, align: 8, elements: !1323)
!1323 = !{!1324}
!1324 = !DISubrange(count: 62, lowerBound: 0)
!1325 = !DIGlobalVariableExpression(var: !1326, expr: !DIExpression())
!1326 = distinct !DIGlobalVariable(scope: null, file: !1321, line: 1, type: !1322, isLocal: true, isDefinition: true)
!1327 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!1328 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !1329)
!1329 = !{!29, !33, !1330, !35, !1333, !1336, !1339, !1341, !1343, !1346, !1348, !1350, !1352, !1361, !1363, !1365, !1372, !1374, !1376, !1378, !1380, !1382, !1384, !1386, !1388, !1391, !1393, !54, !60, !65, !70, !72, !77, !1396, !1399, !1406, !1409, !1412, !1414, !1416, !1418, !1420, !1423, !1426, !1428, !82, !85, !1430, !1433, !1436, !88, !94, !99, !1438, !1440, !101, !1442, !1444, !1446, !1448, !1450, !1452, !1454, !1456, !1458, !1460, !1463, !1465, !1467, !1469, !1471, !1473, !1475, !1477, !1479, !1481, !1483, !1485, !1487, !106, !1489, !1491, !1493, !1495, !112, !1497, !114, !116, !121, !126, !128, !133, !135, !137, !139, !144, !156, !158, !160, !162, !1504, !167, !1506, !1508, !1511, !1513, !1515, !1528, !1530, !1532, !1577, !1579, !1581, !1583, !1585, !1587, !169, !1589, !1591, !1593, !1595, !1597, !1599, !1601, !1606, !1609, !1611, !1618, !1620, !1622, !1624, !1626, !1628, !1630, !1632, !1634, !1636, !1638, !1640, !1642, !1644, !1646, !1648, !1654, !1656, !1662, !1664, !1666, !1668, !1670, !1672, !1678, !1684, !1690, !1699, !1701, !1703, !1705, !1707, !1709, !1711, !1713, !1715, !1717, !1722, !1724, !1726, !1728, !1730, !1732, !1734, !1736, !1738, !1740, !1742, !1744, !1746, !1748, !1750, !1752, !1754, !1756, !1758, !1760, !1762, !1764, !1766, !1768, !1770, !1772, !1774, !1776, !1778, !1780, !1782, !1791, !1797, !1799, !1801, !1803, !1805, !1811, !1817, !1819, !1821, !1823, !1825, !1827, !1833, !1835, !1844, !1846, !1848, !1851, !1853}
!1330 = !DIGlobalVariableExpression(var: !1331, expr: !DIExpression())
!1331 = distinct !DIGlobalVariable(name: "runtime.inf", linkageName: "runtime.inf", scope: !1332, file: !1332, line: 9, type: !272, isLocal: false, isDefinition: true, align: 64)
!1332 = !DIFile(filename: "float.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1333 = !DIGlobalVariableExpression(var: !1334, expr: !DIExpression())
!1334 = distinct !DIGlobalVariable(scope: null, file: !1335, line: 162, type: !118, isLocal: true, isDefinition: true)
!1335 = !DIFile(filename: "chan.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1336 = !DIGlobalVariableExpression(var: !1337, expr: !DIExpression())
!1337 = distinct !DIGlobalVariable(scope: null, file: !1335, line: 1, type: !1338, isLocal: true, isDefinition: true)
!1338 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 176, align: 8, elements: !606)
!1339 = !DIGlobalVariableExpression(var: !1340, expr: !DIExpression())
!1340 = distinct !DIGlobalVariable(name: "reflect/types.signature:Error:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1341 = !DIGlobalVariableExpression(var: !1342, expr: !DIExpression())
!1342 = distinct !DIGlobalVariable(name: "reflect/types.signature:RuntimeError:func:{}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1343 = !DIGlobalVariableExpression(var: !1344, expr: !DIExpression())
!1344 = distinct !DIGlobalVariable(scope: null, file: !1345, line: 1, type: !67, isLocal: true, isDefinition: true)
!1345 = !DIFile(filename: "error.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1346 = !DIGlobalVariableExpression(var: !1347, expr: !DIExpression())
!1347 = distinct !DIGlobalVariable(scope: null, file: !1345, line: 1, type: !509, isLocal: true, isDefinition: true)
!1348 = !DIGlobalVariableExpression(var: !1349, expr: !DIExpression())
!1349 = distinct !DIGlobalVariable(scope: null, file: !1345, line: 1, type: !67, isLocal: true, isDefinition: true)
!1350 = !DIGlobalVariableExpression(var: !1351, expr: !DIExpression())
!1351 = distinct !DIGlobalVariable(scope: null, file: !1345, line: 1, type: !535, isLocal: true, isDefinition: true)
!1352 = !DIGlobalVariableExpression(var: !1353, expr: !DIExpression())
!1353 = distinct !DIGlobalVariable(name: "type *runtime.plainError", scope: !41, file: !41, line: 1, type: !1354, isLocal: false, isDefinition: true, align: 64)
!1354 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1355)
!1355 = !{!568, !569, !570, !571, !1356}
!1356 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1357, size: 192, align: 64, offset: 192)
!1357 = !DICompositeType(tag: DW_TAG_structure_type, size: 192, align: 64, elements: !1358)
!1358 = !{!575, !1359}
!1359 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1360, size: 128, align: 64, offset: 64)
!1360 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, align: 64, elements: !611)
!1361 = !DIGlobalVariableExpression(var: !1362, expr: !DIExpression())
!1362 = distinct !DIGlobalVariable(name: "type *string", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1363 = !DIGlobalVariableExpression(var: !1364, expr: !DIExpression())
!1364 = distinct !DIGlobalVariable(name: "type string", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1365 = !DIGlobalVariableExpression(var: !1366, expr: !DIExpression())
!1366 = distinct !DIGlobalVariable(name: "type runtime.plainError", scope: !41, file: !41, line: 1, type: !1367, isLocal: false, isDefinition: true, align: 64)
!1367 = !DICompositeType(tag: DW_TAG_structure_type, size: 704, align: 64, elements: !1368)
!1368 = !{!568, !569, !570, !600, !601, !602, !1369, !1370}
!1369 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1357, size: 192, align: 64, offset: 320)
!1370 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1371, size: 152, align: 8, offset: 512)
!1371 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 152, align: 8, elements: !1020)
!1372 = !DIGlobalVariableExpression(var: !1373, expr: !DIExpression())
!1373 = distinct !DIGlobalVariable(scope: null, file: !1335, line: 1, type: !96, isLocal: true, isDefinition: true)
!1374 = !DIGlobalVariableExpression(var: !1375, expr: !DIExpression())
!1375 = distinct !DIGlobalVariable(scope: null, file: !1335, line: 1, type: !1338, isLocal: true, isDefinition: true)
!1376 = !DIGlobalVariableExpression(var: !1377, expr: !DIExpression())
!1377 = distinct !DIGlobalVariable(scope: null, file: !1335, line: 1, type: !730, isLocal: true, isDefinition: true)
!1378 = !DIGlobalVariableExpression(var: !1379, expr: !DIExpression())
!1379 = distinct !DIGlobalVariable(scope: null, file: !1335, line: 1, type: !96, isLocal: true, isDefinition: true)
!1380 = !DIGlobalVariableExpression(var: !1381, expr: !DIExpression())
!1381 = distinct !DIGlobalVariable(scope: null, file: !1335, line: 1, type: !730, isLocal: true, isDefinition: true)
!1382 = !DIGlobalVariableExpression(var: !1383, expr: !DIExpression())
!1383 = distinct !DIGlobalVariable(scope: null, file: !1335, line: 1, type: !141, isLocal: true, isDefinition: true)
!1384 = !DIGlobalVariableExpression(var: !1385, expr: !DIExpression())
!1385 = distinct !DIGlobalVariable(scope: null, file: !1335, line: 1, type: !522, isLocal: true, isDefinition: true)
!1386 = !DIGlobalVariableExpression(var: !1387, expr: !DIExpression())
!1387 = distinct !DIGlobalVariable(scope: null, file: !1335, line: 1, type: !1096, isLocal: true, isDefinition: true)
!1388 = !DIGlobalVariableExpression(var: !1389, expr: !DIExpression())
!1389 = distinct !DIGlobalVariable(name: "runtime.chanSelectLock", linkageName: "runtime.chanSelectLock", scope: !1335, file: !1335, line: 502, type: !1390, isLocal: false, isDefinition: true, align: 8)
!1390 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.PMutex", baseType: !14)
!1391 = !DIGlobalVariableExpression(var: !1392, expr: !DIExpression())
!1392 = distinct !DIGlobalVariable(scope: null, file: !1335, line: 1, type: !1168, isLocal: true, isDefinition: true)
!1393 = !DIGlobalVariableExpression(var: !1394, expr: !DIExpression())
!1394 = distinct !DIGlobalVariable(scope: null, file: !1395, line: 1, type: !79, isLocal: true, isDefinition: true)
!1395 = !DIFile(filename: "debug.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1396 = !DIGlobalVariableExpression(var: !1397, expr: !DIExpression())
!1397 = distinct !DIGlobalVariable(scope: null, file: !1398, line: 13, type: !96, isLocal: true, isDefinition: true)
!1398 = !DIFile(filename: "env.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1399 = !DIGlobalVariableExpression(var: !1400, expr: !DIExpression())
!1400 = distinct !DIGlobalVariable(name: "runtime.godebugUpdate", linkageName: "runtime.godebugUpdate", scope: !1401, file: !1401, line: 149, type: !1402, isLocal: false, isDefinition: true, align: 64)
!1401 = !DIFile(filename: "runtime.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1402 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !1403)
!1403 = !{!1404, !1405}
!1404 = !DIDerivedType(tag: DW_TAG_member, name: "context", baseType: !9, size: 64, align: 64)
!1405 = !DIDerivedType(tag: DW_TAG_member, name: "fn", baseType: !9, size: 64, align: 64, offset: 64)
!1406 = !DIGlobalVariableExpression(var: !1407, expr: !DIExpression())
!1407 = distinct !DIGlobalVariable(name: "runtime.buildVersion", linkageName: "runtime.buildVersion", scope: !1408, file: !1408, line: 10, type: !498, isLocal: false, isDefinition: true, align: 64)
!1408 = !DIFile(filename: "extern.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1409 = !DIGlobalVariableExpression(var: !1410, expr: !DIExpression())
!1410 = distinct !DIGlobalVariable(name: "runtime.gcTotalAlloc", linkageName: "runtime.gcTotalAlloc", scope: !1411, file: !1411, line: 16, type: !11, isLocal: false, isDefinition: true, align: 64)
!1411 = !DIFile(filename: "gc_none.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1412 = !DIGlobalVariableExpression(var: !1413, expr: !DIExpression())
!1413 = distinct !DIGlobalVariable(name: "runtime.gcMallocs", linkageName: "runtime.gcMallocs", scope: !1411, file: !1411, line: 17, type: !11, isLocal: false, isDefinition: true, align: 64)
!1414 = !DIGlobalVariableExpression(var: !1415, expr: !DIExpression())
!1415 = distinct !DIGlobalVariable(name: "runtime.gcFrees", linkageName: "runtime.gcFrees", scope: !1411, file: !1411, line: 18, type: !11, isLocal: false, isDefinition: true, align: 64)
!1416 = !DIGlobalVariableExpression(var: !1417, expr: !DIExpression())
!1417 = distinct !DIGlobalVariable(name: "runtime.gcScanState", linkageName: "runtime.gcScanState", scope: !1411, file: !1411, line: 19, type: !150, isLocal: false, isDefinition: true, align: 32)
!1418 = !DIGlobalVariableExpression(var: !1419, expr: !DIExpression())
!1419 = distinct !DIGlobalVariable(scope: null, file: !1411, line: 1, type: !1338, isLocal: true, isDefinition: true)
!1420 = !DIGlobalVariableExpression(var: !1421, expr: !DIExpression())
!1421 = distinct !DIGlobalVariable(scope: null, file: !1422, line: 1, type: !1116, isLocal: true, isDefinition: true)
!1422 = !DIFile(filename: "hashmap.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1423 = !DIGlobalVariableExpression(var: !1424, expr: !DIExpression())
!1424 = distinct !DIGlobalVariable(scope: null, file: !1425, line: 83, type: !233, isLocal: true, isDefinition: true)
!1425 = !DIFile(filename: "interface.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1426 = !DIGlobalVariableExpression(var: !1427, expr: !DIExpression())
!1427 = distinct !DIGlobalVariable(scope: null, file: !1425, line: 1, type: !1116, isLocal: true, isDefinition: true)
!1428 = !DIGlobalVariableExpression(var: !1429, expr: !DIExpression())
!1429 = distinct !DIGlobalVariable(scope: null, file: !1425, line: 1, type: !67, isLocal: true, isDefinition: true)
!1430 = !DIGlobalVariableExpression(var: !1431, expr: !DIExpression())
!1431 = distinct !DIGlobalVariable(scope: null, file: !1432, line: 1, type: !130, isLocal: true, isDefinition: true)
!1432 = !DIFile(filename: "os_darwin.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1433 = !DIGlobalVariableExpression(var: !1434, expr: !DIExpression())
!1434 = distinct !DIGlobalVariable(scope: null, file: !1435, line: 1, type: !79, isLocal: true, isDefinition: true)
!1435 = !DIFile(filename: "os_darwin_go126.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1436 = !DIGlobalVariableExpression(var: !1437, expr: !DIExpression())
!1437 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !96, isLocal: true, isDefinition: true)
!1438 = !DIGlobalVariableExpression(var: !1439, expr: !DIExpression())
!1439 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1270, isLocal: true, isDefinition: true)
!1440 = !DIGlobalVariableExpression(var: !1441, expr: !DIExpression())
!1441 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !67, isLocal: true, isDefinition: true)
!1442 = !DIGlobalVariableExpression(var: !1443, expr: !DIExpression())
!1443 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !559, isLocal: true, isDefinition: true)
!1444 = !DIGlobalVariableExpression(var: !1445, expr: !DIExpression())
!1445 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !693, isLocal: true, isDefinition: true)
!1446 = !DIGlobalVariableExpression(var: !1447, expr: !DIExpression())
!1447 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !693, isLocal: true, isDefinition: true)
!1448 = !DIGlobalVariableExpression(var: !1449, expr: !DIExpression())
!1449 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1088, isLocal: true, isDefinition: true)
!1450 = !DIGlobalVariableExpression(var: !1451, expr: !DIExpression())
!1451 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1158, isLocal: true, isDefinition: true)
!1452 = !DIGlobalVariableExpression(var: !1453, expr: !DIExpression())
!1453 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1338, isLocal: true, isDefinition: true)
!1454 = !DIGlobalVariableExpression(var: !1455, expr: !DIExpression())
!1455 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1010, isLocal: true, isDefinition: true)
!1456 = !DIGlobalVariableExpression(var: !1457, expr: !DIExpression())
!1457 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !118, isLocal: true, isDefinition: true)
!1458 = !DIGlobalVariableExpression(var: !1459, expr: !DIExpression())
!1459 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1158, isLocal: true, isDefinition: true)
!1460 = !DIGlobalVariableExpression(var: !1461, expr: !DIExpression())
!1461 = distinct !DIGlobalVariable(scope: null, file: !1462, line: 1, type: !884, isLocal: true, isDefinition: true)
!1462 = !DIFile(filename: "poll.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1463 = !DIGlobalVariableExpression(var: !1464, expr: !DIExpression())
!1464 = distinct !DIGlobalVariable(scope: null, file: !1462, line: 1, type: !1338, isLocal: true, isDefinition: true)
!1465 = !DIGlobalVariableExpression(var: !1466, expr: !DIExpression())
!1466 = distinct !DIGlobalVariable(scope: null, file: !1462, line: 1, type: !1096, isLocal: true, isDefinition: true)
!1467 = !DIGlobalVariableExpression(var: !1468, expr: !DIExpression())
!1468 = distinct !DIGlobalVariable(scope: null, file: !1462, line: 1, type: !658, isLocal: true, isDefinition: true)
!1469 = !DIGlobalVariableExpression(var: !1470, expr: !DIExpression())
!1470 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !109, isLocal: true, isDefinition: true)
!1471 = !DIGlobalVariableExpression(var: !1472, expr: !DIExpression())
!1472 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1473 = !DIGlobalVariableExpression(var: !1474, expr: !DIExpression())
!1474 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1475 = !DIGlobalVariableExpression(var: !1476, expr: !DIExpression())
!1476 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !109, isLocal: true, isDefinition: true)
!1477 = !DIGlobalVariableExpression(var: !1478, expr: !DIExpression())
!1478 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1479 = !DIGlobalVariableExpression(var: !1480, expr: !DIExpression())
!1480 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1481 = !DIGlobalVariableExpression(var: !1482, expr: !DIExpression())
!1482 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !610, isLocal: true, isDefinition: true)
!1483 = !DIGlobalVariableExpression(var: !1484, expr: !DIExpression())
!1484 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !610, isLocal: true, isDefinition: true)
!1485 = !DIGlobalVariableExpression(var: !1486, expr: !DIExpression())
!1486 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1487 = !DIGlobalVariableExpression(var: !1488, expr: !DIExpression())
!1488 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !109, isLocal: true, isDefinition: true)
!1489 = !DIGlobalVariableExpression(var: !1490, expr: !DIExpression())
!1490 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1491 = !DIGlobalVariableExpression(var: !1492, expr: !DIExpression())
!1492 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !509, isLocal: true, isDefinition: true)
!1493 = !DIGlobalVariableExpression(var: !1494, expr: !DIExpression())
!1494 = distinct !DIGlobalVariable(name: "runtime.goroot", linkageName: "runtime.goroot", scope: !1401, file: !1401, line: 34, type: !498, isLocal: false, isDefinition: true, align: 64)
!1495 = !DIGlobalVariableExpression(var: !1496, expr: !DIExpression())
!1496 = distinct !DIGlobalVariable(scope: null, file: !1401, line: 1, type: !559, isLocal: true, isDefinition: true)
!1497 = !DIGlobalVariableExpression(var: !1498, expr: !DIExpression())
!1498 = distinct !DIGlobalVariable(name: "runtime.args", linkageName: "runtime.args", scope: !37, file: !37, line: 107, type: !1499, isLocal: false, isDefinition: true, align: 64)
!1499 = !DICompositeType(tag: DW_TAG_structure_type, name: "[]string", size: 192, align: 64, elements: !1500)
!1500 = !{!1501, !502, !1503}
!1501 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", baseType: !1502, size: 64, align: 64)
!1502 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !498, size: 64, align: 64, dwarfAddressSpace: 0)
!1503 = !DIDerivedType(tag: DW_TAG_member, name: "cap", baseType: !38, size: 64, align: 64, offset: 128)
!1504 = !DIGlobalVariableExpression(var: !1505, expr: !DIExpression())
!1505 = distinct !DIGlobalVariable(name: "runtime.hasSignals", linkageName: "runtime.hasSignals", scope: !37, file: !37, line: 365, type: !21, isLocal: false, isDefinition: true, align: 8)
!1506 = !DIGlobalVariableExpression(var: !1507, expr: !DIExpression())
!1507 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !658, isLocal: true, isDefinition: true)
!1508 = !DIGlobalVariableExpression(var: !1509, expr: !DIExpression())
!1509 = distinct !DIGlobalVariable(name: "runtime.signalWatcherStarted", linkageName: "runtime.signalWatcherStarted", scope: !37, file: !37, line: 400, type: !1510, isLocal: false, isDefinition: true, align: 32)
!1510 = !DIDerivedType(tag: DW_TAG_typedef, name: "sync/atomic.Bool", baseType: !151)
!1511 = !DIGlobalVariableExpression(var: !1512, expr: !DIExpression())
!1512 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !658, isLocal: true, isDefinition: true)
!1513 = !DIGlobalVariableExpression(var: !1514, expr: !DIExpression())
!1514 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !658, isLocal: true, isDefinition: true)
!1515 = !DIGlobalVariableExpression(var: !1516, expr: !DIExpression())
!1516 = distinct !DIGlobalVariable(name: "runtime.signalRecvWaiter", linkageName: "runtime.signalRecvWaiter", scope: !37, file: !37, line: 479, type: !1517, isLocal: false, isDefinition: true, align: 64)
!1517 = !DIDerivedType(tag: DW_TAG_typedef, name: "sync/atomic.Pointer[internal/task.Task]", baseType: !1518)
!1518 = !DICompositeType(tag: DW_TAG_structure_type, size: 64, align: 64, elements: !1519)
!1519 = !{!1520, !153, !1527}
!1520 = !DIDerivedType(tag: DW_TAG_member, name: "_", baseType: !1521, align: 64)
!1521 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1522, align: 64, elements: !594)
!1522 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1523, size: 64, align: 64, dwarfAddressSpace: 0)
!1523 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.Task", baseType: !1524)
!1524 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1525)
!1525 = !{!1526, !8, !10, !12, !16, !18, !20, !22, !23, !24, !25, !27, !28}
!1526 = !DIDerivedType(tag: DW_TAG_member, name: "Next", baseType: !1522, size: 64, align: 64)
!1527 = !DIDerivedType(tag: DW_TAG_member, name: "v", baseType: !9, size: 64, align: 64)
!1528 = !DIGlobalVariableExpression(var: !1529, expr: !DIExpression())
!1529 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !965, isLocal: true, isDefinition: true)
!1530 = !DIGlobalVariableExpression(var: !1531, expr: !DIExpression())
!1531 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !164, isLocal: true, isDefinition: true)
!1532 = !DIGlobalVariableExpression(var: !1533, expr: !DIExpression())
!1533 = distinct !DIGlobalVariable(name: "runtime.timerQueue", linkageName: "runtime.timerQueue", scope: !1534, file: !1534, line: 7, type: !1535, isLocal: false, isDefinition: true, align: 64)
!1534 = !DIFile(filename: "scheduler.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1535 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1536, size: 64, align: 64, dwarfAddressSpace: 0)
!1536 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.timerNode", baseType: !1537)
!1537 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1538)
!1538 = !{!1539, !1540, !1574, !1575, !1576}
!1539 = !DIDerivedType(tag: DW_TAG_member, name: "next", baseType: !1535, size: 64, align: 64)
!1540 = !DIDerivedType(tag: DW_TAG_member, name: "timer", baseType: !1541, size: 64, align: 64, offset: 64)
!1541 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1542, size: 64, align: 64, dwarfAddressSpace: 0)
!1542 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.timer", baseType: !1543)
!1543 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !1544)
!1544 = !{!1545, !1547, !1549, !1550, !1551, !1553}
!1545 = !DIDerivedType(tag: DW_TAG_member, name: "lock", baseType: !1546, align: 8)
!1546 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.timerLock", baseType: !1390)
!1547 = !DIDerivedType(tag: DW_TAG_member, name: "when", baseType: !1548, size: 64, align: 64)
!1548 = !DIBasicType(name: "int64", size: 64, encoding: DW_ATE_signed)
!1549 = !DIDerivedType(tag: DW_TAG_member, name: "period", baseType: !1548, size: 64, align: 64, offset: 64)
!1550 = !DIDerivedType(tag: DW_TAG_member, name: "f", baseType: !1402, size: 128, align: 64, offset: 128)
!1551 = !DIDerivedType(tag: DW_TAG_member, name: "arg", baseType: !1552, size: 128, align: 64, offset: 256)
!1552 = !DIDerivedType(tag: DW_TAG_typedef, name: "any", baseType: !259)
!1553 = !DIDerivedType(tag: DW_TAG_member, name: "synctest", baseType: !1554, size: 64, align: 64, offset: 384)
!1554 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1555, size: 64, align: 64, dwarfAddressSpace: 0)
!1555 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.synctestBubble", baseType: !1556)
!1556 = !DICompositeType(tag: DW_TAG_structure_type, size: 704, align: 64, elements: !1557)
!1557 = !{!1558, !1560, !1561, !1562, !1563, !1564, !1565, !1567, !1568, !1569, !1570, !1571, !1572, !1573}
!1558 = !DIDerivedType(tag: DW_TAG_member, name: "lock", baseType: !1559, align: 8)
!1559 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.synctestLock", baseType: !1390)
!1560 = !DIDerivedType(tag: DW_TAG_member, name: "timers", baseType: !1535, size: 64, align: 64)
!1561 = !DIDerivedType(tag: DW_TAG_member, name: "firingTimers", baseType: !1535, size: 64, align: 64, offset: 64)
!1562 = !DIDerivedType(tag: DW_TAG_member, name: "root", baseType: !1522, size: 64, align: 64, offset: 128)
!1563 = !DIDerivedType(tag: DW_TAG_member, name: "main", baseType: !1522, size: 64, align: 64, offset: 192)
!1564 = !DIDerivedType(tag: DW_TAG_member, name: "waiter", baseType: !1522, size: 64, align: 64, offset: 256)
!1565 = !DIDerivedType(tag: DW_TAG_member, name: "total", baseType: !1566, size: 64, align: 64, offset: 320)
!1566 = !DIBasicType(name: "int", size: 64, encoding: DW_ATE_signed)
!1567 = !DIDerivedType(tag: DW_TAG_member, name: "running", baseType: !1566, size: 64, align: 64, offset: 384)
!1568 = !DIDerivedType(tag: DW_TAG_member, name: "active", baseType: !1566, size: 64, align: 64, offset: 448)
!1569 = !DIDerivedType(tag: DW_TAG_member, name: "rootSleeping", baseType: !21, size: 8, align: 8, offset: 512)
!1570 = !DIDerivedType(tag: DW_TAG_member, name: "waiting", baseType: !21, size: 8, align: 8, offset: 520)
!1571 = !DIDerivedType(tag: DW_TAG_member, name: "done", baseType: !21, size: 8, align: 8, offset: 528)
!1572 = !DIDerivedType(tag: DW_TAG_member, name: "now", baseType: !1548, size: 64, align: 64, offset: 576)
!1573 = !DIDerivedType(tag: DW_TAG_member, name: "timerSeq", baseType: !32, size: 32, align: 32, offset: 640)
!1574 = !DIDerivedType(tag: DW_TAG_member, name: "callback", baseType: !1402, size: 128, align: 64, offset: 128)
!1575 = !DIDerivedType(tag: DW_TAG_member, name: "firingNext", baseType: !1535, size: 64, align: 64, offset: 256)
!1576 = !DIDerivedType(tag: DW_TAG_member, name: "stopped", baseType: !21, size: 8, align: 8, offset: 320)
!1577 = !DIGlobalVariableExpression(var: !1578, expr: !DIExpression())
!1578 = distinct !DIGlobalVariable(scope: null, file: !1534, line: 12, type: !109, isLocal: true, isDefinition: true)
!1579 = !DIGlobalVariableExpression(var: !1580, expr: !DIExpression())
!1580 = distinct !DIGlobalVariable(scope: null, file: !1534, line: 19, type: !109, isLocal: true, isDefinition: true)
!1581 = !DIGlobalVariableExpression(var: !1582, expr: !DIExpression())
!1582 = distinct !DIGlobalVariable(scope: null, file: !1534, line: 26, type: !109, isLocal: true, isDefinition: true)
!1583 = !DIGlobalVariableExpression(var: !1584, expr: !DIExpression())
!1584 = distinct !DIGlobalVariable(scope: null, file: !1534, line: 1, type: !91, isLocal: true, isDefinition: true)
!1585 = !DIGlobalVariableExpression(var: !1586, expr: !DIExpression())
!1586 = distinct !DIGlobalVariable(scope: null, file: !1534, line: 1, type: !141, isLocal: true, isDefinition: true)
!1587 = !DIGlobalVariableExpression(var: !1588, expr: !DIExpression())
!1588 = distinct !DIGlobalVariable(name: "runtime.firingTimers", linkageName: "runtime.firingTimers", scope: !1534, file: !1534, line: 60, type: !1535, isLocal: false, isDefinition: true, align: 64)
!1589 = !DIGlobalVariableExpression(var: !1590, expr: !DIExpression())
!1590 = distinct !DIGlobalVariable(name: "runtime.schedulerExit", linkageName: "runtime.schedulerExit", scope: !171, file: !171, line: 19, type: !21, isLocal: false, isDefinition: true, align: 8)
!1591 = !DIGlobalVariableExpression(var: !1592, expr: !DIExpression())
!1592 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !118, isLocal: true, isDefinition: true)
!1593 = !DIGlobalVariableExpression(var: !1594, expr: !DIExpression())
!1594 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !760, isLocal: true, isDefinition: true)
!1595 = !DIGlobalVariableExpression(var: !1596, expr: !DIExpression())
!1596 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !760, isLocal: true, isDefinition: true)
!1597 = !DIGlobalVariableExpression(var: !1598, expr: !DIExpression())
!1598 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !760, isLocal: true, isDefinition: true)
!1599 = !DIGlobalVariableExpression(var: !1600, expr: !DIExpression())
!1600 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !755, isLocal: true, isDefinition: true)
!1601 = !DIGlobalVariableExpression(var: !1602, expr: !DIExpression())
!1602 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !1603, isLocal: true, isDefinition: true)
!1603 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 536, align: 8, elements: !1604)
!1604 = !{!1605}
!1605 = !DISubrange(count: 67, lowerBound: 0)
!1606 = !DIGlobalVariableExpression(var: !1607, expr: !DIExpression())
!1607 = distinct !DIGlobalVariable(scope: null, file: !1608, line: 1, type: !130, isLocal: true, isDefinition: true)
!1608 = !DIFile(filename: "sync.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1609 = !DIGlobalVariableExpression(var: !1610, expr: !DIExpression())
!1610 = distinct !DIGlobalVariable(scope: null, file: !1608, line: 1, type: !130, isLocal: true, isDefinition: true)
!1611 = !DIGlobalVariableExpression(var: !1612, expr: !DIExpression())
!1612 = distinct !DIGlobalVariable(name: "runtime.synctestEnabled", linkageName: "runtime.synctestEnabled", scope: !1613, file: !1613, line: 10, type: !1614, isLocal: false, isDefinition: true, align: 32)
!1613 = !DIFile(filename: "synctest.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1614 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.Uint32", baseType: !1615)
!1615 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.pseudoAtomic[uint32]", baseType: !1616)
!1616 = !DICompositeType(tag: DW_TAG_structure_type, size: 32, align: 32, elements: !1617)
!1617 = !{!155}
!1618 = !DIGlobalVariableExpression(var: !1619, expr: !DIExpression())
!1619 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 181, type: !770, isLocal: true, isDefinition: true)
!1620 = !DIGlobalVariableExpression(var: !1621, expr: !DIExpression())
!1621 = distinct !DIGlobalVariable(name: "reflect/types.signature:DataAtomicUint32:func:{}{pointer:named:internal/task.pseudoAtomic[basic:uint32]}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1622 = !DIGlobalVariableExpression(var: !1623, expr: !DIExpression())
!1623 = distinct !DIGlobalVariable(name: "reflect/types.signature:DataUint32:func:{}{basic:uint32}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1624 = !DIGlobalVariableExpression(var: !1625, expr: !DIExpression())
!1625 = distinct !DIGlobalVariable(name: "reflect/types.signature:Resume:func:{}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1626 = !DIGlobalVariableExpression(var: !1627, expr: !DIExpression())
!1627 = distinct !DIGlobalVariable(name: "reflect/types.signature:SetDataUint32:func:{basic:uint32}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1628 = !DIGlobalVariableExpression(var: !1629, expr: !DIExpression())
!1629 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/task.tail:func:{}{pointer:named:internal/task.Task}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1630 = !DIGlobalVariableExpression(var: !1631, expr: !DIExpression())
!1631 = distinct !DIGlobalVariable(name: "type *struct{Next *internal/task.Task; Ptr unsafe.Pointer; Data uint64; gcData internal/task.gcData; state internal/task.state; FipsIndicator uint8; FipsOnlyBypass bool; RunState uint8; Exited bool; SynctestBlocked bool; Affinity internal/task.Affinity; DeferFrame unsafe.Pointer; SynctestBubble unsafe.Pointer}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1632 = !DIGlobalVariableExpression(var: !1633, expr: !DIExpression())
!1633 = distinct !DIGlobalVariable(name: "type *unsafe.Pointer", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1634 = !DIGlobalVariableExpression(var: !1635, expr: !DIExpression())
!1635 = distinct !DIGlobalVariable(name: "type unsafe.Pointer", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1636 = !DIGlobalVariableExpression(var: !1637, expr: !DIExpression())
!1637 = distinct !DIGlobalVariable(name: "type *uint64", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1638 = !DIGlobalVariableExpression(var: !1639, expr: !DIExpression())
!1639 = distinct !DIGlobalVariable(name: "type uint64", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1640 = !DIGlobalVariableExpression(var: !1641, expr: !DIExpression())
!1641 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/task.swap:func:{}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1642 = !DIGlobalVariableExpression(var: !1643, expr: !DIExpression())
!1643 = distinct !DIGlobalVariable(name: "type *internal/task.gcData", scope: !41, file: !41, line: 1, type: !566, isLocal: false, isDefinition: true, align: 64)
!1644 = !DIGlobalVariableExpression(var: !1645, expr: !DIExpression())
!1645 = distinct !DIGlobalVariable(name: "type *struct{}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1646 = !DIGlobalVariableExpression(var: !1647, expr: !DIExpression())
!1647 = distinct !DIGlobalVariable(name: "type struct{}", scope: !41, file: !41, line: 1, type: !582, isLocal: false, isDefinition: true, align: 64)
!1648 = !DIGlobalVariableExpression(var: !1649, expr: !DIExpression())
!1649 = distinct !DIGlobalVariable(name: "type internal/task.gcData", scope: !41, file: !41, line: 1, type: !1650, isLocal: false, isDefinition: true, align: 64)
!1650 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1651)
!1651 = !{!44, !51, !46, !683, !684, !1652}
!1652 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1653, size: 96, align: 8, offset: 256)
!1653 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 96, align: 8, elements: !354)
!1654 = !DIGlobalVariableExpression(var: !1655, expr: !DIExpression())
!1655 = distinct !DIGlobalVariable(name: "type *internal/task.state", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1656 = !DIGlobalVariableExpression(var: !1657, expr: !DIExpression())
!1657 = distinct !DIGlobalVariable(name: "type internal/task.state", scope: !41, file: !41, line: 1, type: !1658, isLocal: false, isDefinition: true, align: 64)
!1658 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1659)
!1659 = !{!44, !51, !46, !683, !684, !1660}
!1660 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1661, size: 88, align: 8, offset: 256)
!1661 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 88, align: 8, elements: !58)
!1662 = !DIGlobalVariableExpression(var: !1663, expr: !DIExpression())
!1663 = distinct !DIGlobalVariable(name: "type *uint8", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1664 = !DIGlobalVariableExpression(var: !1665, expr: !DIExpression())
!1665 = distinct !DIGlobalVariable(name: "type uint8", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1666 = !DIGlobalVariableExpression(var: !1667, expr: !DIExpression())
!1667 = distinct !DIGlobalVariable(name: "type *bool", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1668 = !DIGlobalVariableExpression(var: !1669, expr: !DIExpression())
!1669 = distinct !DIGlobalVariable(name: "type bool", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1670 = !DIGlobalVariableExpression(var: !1671, expr: !DIExpression())
!1671 = distinct !DIGlobalVariable(name: "type *internal/task.Affinity", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1672 = !DIGlobalVariableExpression(var: !1673, expr: !DIExpression())
!1673 = distinct !DIGlobalVariable(name: "type internal/task.Affinity", scope: !41, file: !41, line: 1, type: !1674, isLocal: false, isDefinition: true, align: 64)
!1674 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1675)
!1675 = !{!44, !51, !46, !683, !684, !1676}
!1676 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1677, size: 112, align: 8, offset: 256)
!1677 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 112, align: 8, elements: !553)
!1678 = !DIGlobalVariableExpression(var: !1679, expr: !DIExpression())
!1679 = distinct !DIGlobalVariable(name: "type struct{Next *internal/task.Task; Ptr unsafe.Pointer; Data uint64; gcData internal/task.gcData; state internal/task.state; FipsIndicator uint8; FipsOnlyBypass bool; RunState uint8; Exited bool; SynctestBlocked bool; Affinity internal/task.Affinity; DeferFrame unsafe.Pointer; SynctestBubble unsafe.Pointer}", scope: !41, file: !41, line: 1, type: !1680, isLocal: false, isDefinition: true, align: 64)
!1680 = !DICompositeType(tag: DW_TAG_structure_type, size: 1984, align: 64, elements: !1681)
!1681 = !{!44, !51, !46, !584, !585, !586, !587, !1682}
!1682 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !1683, size: 1664, align: 64, offset: 320)
!1683 = !DICompositeType(tag: DW_TAG_array_type, baseType: !590, size: 1664, align: 64, elements: !92)
!1684 = !DIGlobalVariableExpression(var: !1685, expr: !DIExpression())
!1685 = distinct !DIGlobalVariable(name: "type internal/task.Task", scope: !41, file: !41, line: 1, type: !1686, isLocal: false, isDefinition: true, align: 64)
!1686 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1687)
!1687 = !{!44, !51, !46, !683, !684, !1688}
!1688 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1689, size: 80, align: 8, offset: 256)
!1689 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 80, align: 8, elements: !378)
!1690 = !DIGlobalVariableExpression(var: !1691, expr: !DIExpression())
!1691 = distinct !DIGlobalVariable(name: "type *internal/task.Task", scope: !41, file: !41, line: 1, type: !1692, isLocal: false, isDefinition: true, align: 64)
!1692 = !DICompositeType(tag: DW_TAG_structure_type, size: 576, align: 64, elements: !1693)
!1693 = !{!568, !569, !570, !571, !1694}
!1694 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1695, size: 384, align: 64, offset: 192)
!1695 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1696)
!1696 = !{!575, !1697}
!1697 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1698, size: 320, align: 64, offset: 64)
!1698 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 320, align: 64, elements: !281)
!1699 = !DIGlobalVariableExpression(var: !1700, expr: !DIExpression())
!1700 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !1283, isLocal: true, isDefinition: true)
!1701 = !DIGlobalVariableExpression(var: !1702, expr: !DIExpression())
!1702 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !1283, isLocal: true, isDefinition: true)
!1703 = !DIGlobalVariableExpression(var: !1704, expr: !DIExpression())
!1704 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !884, isLocal: true, isDefinition: true)
!1705 = !DIGlobalVariableExpression(var: !1706, expr: !DIExpression())
!1706 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !765, isLocal: true, isDefinition: true)
!1707 = !DIGlobalVariableExpression(var: !1708, expr: !DIExpression())
!1708 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !1283, isLocal: true, isDefinition: true)
!1709 = !DIGlobalVariableExpression(var: !1710, expr: !DIExpression())
!1710 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !1283, isLocal: true, isDefinition: true)
!1711 = !DIGlobalVariableExpression(var: !1712, expr: !DIExpression())
!1712 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !1123, isLocal: true, isDefinition: true)
!1713 = !DIGlobalVariableExpression(var: !1714, expr: !DIExpression())
!1714 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !755, isLocal: true, isDefinition: true)
!1715 = !DIGlobalVariableExpression(var: !1716, expr: !DIExpression())
!1716 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !559, isLocal: true, isDefinition: true)
!1717 = !DIGlobalVariableExpression(var: !1718, expr: !DIExpression())
!1718 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !1719, isLocal: true, isDefinition: true)
!1719 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 576, align: 8, elements: !1720)
!1720 = !{!1721}
!1721 = !DISubrange(count: 72, lowerBound: 0)
!1722 = !DIGlobalVariableExpression(var: !1723, expr: !DIExpression())
!1723 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !1168, isLocal: true, isDefinition: true)
!1724 = !DIGlobalVariableExpression(var: !1725, expr: !DIExpression())
!1725 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !559, isLocal: true, isDefinition: true)
!1726 = !DIGlobalVariableExpression(var: !1727, expr: !DIExpression())
!1727 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !884, isLocal: true, isDefinition: true)
!1728 = !DIGlobalVariableExpression(var: !1729, expr: !DIExpression())
!1729 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !79, isLocal: true, isDefinition: true)
!1730 = !DIGlobalVariableExpression(var: !1731, expr: !DIExpression())
!1731 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !559, isLocal: true, isDefinition: true)
!1732 = !DIGlobalVariableExpression(var: !1733, expr: !DIExpression())
!1733 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.addFiringTimerLocked:func:{pointer:named:runtime.timerNode}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1734 = !DIGlobalVariableExpression(var: !1735, expr: !DIExpression())
!1735 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.addTimer:func:{pointer:named:runtime.timerNode}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1736 = !DIGlobalVariableExpression(var: !1737, expr: !DIExpression())
!1737 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.addTimerLocked:func:{pointer:named:runtime.timerNode}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1738 = !DIGlobalVariableExpression(var: !1739, expr: !DIExpression())
!1739 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.checkTimerAccess:func:{basic:string}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1740 = !DIGlobalVariableExpression(var: !1741, expr: !DIExpression())
!1741 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.finishTimer:func:{pointer:named:runtime.timerNode}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1742 = !DIGlobalVariableExpression(var: !1743, expr: !DIExpression())
!1743 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.queueTimer:func:{pointer:named:runtime.timerNode}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1744 = !DIGlobalVariableExpression(var: !1745, expr: !DIExpression())
!1745 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.removeFiringTimerLocked:func:{pointer:named:runtime.timerNode}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1746 = !DIGlobalVariableExpression(var: !1747, expr: !DIExpression())
!1747 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.removeTimer:func:{pointer:named:runtime.timer}{pointer:named:runtime.timerNode}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1748 = !DIGlobalVariableExpression(var: !1749, expr: !DIExpression())
!1749 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.stopFiringTimerLocked:func:{pointer:named:runtime.timer}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1750 = !DIGlobalVariableExpression(var: !1751, expr: !DIExpression())
!1751 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.time:func:{}{basic:int64}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1752 = !DIGlobalVariableExpression(var: !1753, expr: !DIExpression())
!1753 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.wakeLocked:func:{}{pointer:named:internal/task.Task}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1754 = !DIGlobalVariableExpression(var: !1755, expr: !DIExpression())
!1755 = distinct !DIGlobalVariable(name: "type *struct{lock runtime.synctestLock; timers *runtime.timerNode; firingTimers *runtime.timerNode; root *internal/task.Task; main *internal/task.Task; waiter *internal/task.Task; total int; running int; active int; rootSleeping bool; waiting bool; done bool; now int64; timerSeq uint32}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1756 = !DIGlobalVariableExpression(var: !1757, expr: !DIExpression())
!1757 = distinct !DIGlobalVariable(name: "reflect/types.signature:Lock:func:{}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1758 = !DIGlobalVariableExpression(var: !1759, expr: !DIExpression())
!1759 = distinct !DIGlobalVariable(name: "reflect/types.signature:Unlock:func:{}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1760 = !DIGlobalVariableExpression(var: !1761, expr: !DIExpression())
!1761 = distinct !DIGlobalVariable(name: "type *internal/task.PMutex", scope: !41, file: !41, line: 1, type: !1354, isLocal: false, isDefinition: true, align: 64)
!1762 = !DIGlobalVariableExpression(var: !1763, expr: !DIExpression())
!1763 = distinct !DIGlobalVariable(name: "type internal/task.PMutex", scope: !41, file: !41, line: 1, type: !1650, isLocal: false, isDefinition: true, align: 64)
!1764 = !DIGlobalVariableExpression(var: !1765, expr: !DIExpression())
!1765 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.whenTicks:func:{}{named:runtime.timeUnit}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1766 = !DIGlobalVariableExpression(var: !1767, expr: !DIExpression())
!1767 = distinct !DIGlobalVariable(name: "type *struct{next *runtime.timerNode; timer *runtime.timer; callback func(node *runtime.timerNode, delta int64); firingNext *runtime.timerNode; stopped bool}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1768 = !DIGlobalVariableExpression(var: !1769, expr: !DIExpression())
!1769 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.callCallback:func:{basic:int64}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1770 = !DIGlobalVariableExpression(var: !1771, expr: !DIExpression())
!1771 = distinct !DIGlobalVariable(name: "type *struct{lock runtime.timerLock; when int64; period int64; f func(arg any, seq uintptr, delta int64); arg any; synctest *runtime.synctestBubble}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1772 = !DIGlobalVariableExpression(var: !1773, expr: !DIExpression())
!1773 = distinct !DIGlobalVariable(name: "type *int64", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1774 = !DIGlobalVariableExpression(var: !1775, expr: !DIExpression())
!1775 = distinct !DIGlobalVariable(name: "type int64", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1776 = !DIGlobalVariableExpression(var: !1777, expr: !DIExpression())
!1777 = distinct !DIGlobalVariable(name: "type *func(arg any, seq uintptr, delta int64)", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1778 = !DIGlobalVariableExpression(var: !1779, expr: !DIExpression())
!1779 = distinct !DIGlobalVariable(name: "type func(arg any, seq uintptr, delta int64)", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1780 = !DIGlobalVariableExpression(var: !1781, expr: !DIExpression())
!1781 = distinct !DIGlobalVariable(name: "type *interface{}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1782 = !DIGlobalVariableExpression(var: !1783, expr: !DIExpression())
!1783 = distinct !DIGlobalVariable(name: "type interface{}", scope: !41, file: !41, line: 1, type: !1784, isLocal: false, isDefinition: true, align: 64)
!1784 = !DICompositeType(tag: DW_TAG_structure_type, size: 192, align: 64, elements: !1785)
!1785 = !{!44, !46, !1786}
!1786 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1787, size: 64, align: 64, offset: 128)
!1787 = !DICompositeType(tag: DW_TAG_structure_type, size: 64, align: 64, elements: !1788)
!1788 = !{!575, !1789}
!1789 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1790, align: 64, offset: 64)
!1790 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, align: 64, elements: !594)
!1791 = !DIGlobalVariableExpression(var: !1792, expr: !DIExpression())
!1792 = distinct !DIGlobalVariable(name: "type struct{lock runtime.timerLock; when int64; period int64; f func(arg any, seq uintptr, delta int64); arg any; synctest *runtime.synctestBubble}", scope: !41, file: !41, line: 1, type: !1793, isLocal: false, isDefinition: true, align: 64)
!1793 = !DICompositeType(tag: DW_TAG_structure_type, size: 1088, align: 64, elements: !1794)
!1794 = !{!44, !51, !46, !584, !585, !586, !587, !1795}
!1795 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !1796, size: 768, align: 64, offset: 320)
!1796 = !DICompositeType(tag: DW_TAG_array_type, baseType: !590, size: 768, align: 64, elements: !124)
!1797 = !DIGlobalVariableExpression(var: !1798, expr: !DIExpression())
!1798 = distinct !DIGlobalVariable(name: "type runtime.timer", scope: !41, file: !41, line: 1, type: !1674, isLocal: false, isDefinition: true, align: 64)
!1799 = !DIGlobalVariableExpression(var: !1800, expr: !DIExpression())
!1800 = distinct !DIGlobalVariable(name: "type *runtime.timer", scope: !41, file: !41, line: 1, type: !566, isLocal: false, isDefinition: true, align: 64)
!1801 = !DIGlobalVariableExpression(var: !1802, expr: !DIExpression())
!1802 = distinct !DIGlobalVariable(name: "type *func(node *runtime.timerNode, delta int64)", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1803 = !DIGlobalVariableExpression(var: !1804, expr: !DIExpression())
!1804 = distinct !DIGlobalVariable(name: "type func(node *runtime.timerNode, delta int64)", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1805 = !DIGlobalVariableExpression(var: !1806, expr: !DIExpression())
!1806 = distinct !DIGlobalVariable(name: "type struct{next *runtime.timerNode; timer *runtime.timer; callback func(node *runtime.timerNode, delta int64); firingNext *runtime.timerNode; stopped bool}", scope: !41, file: !41, line: 1, type: !1807, isLocal: false, isDefinition: true, align: 64)
!1807 = !DICompositeType(tag: DW_TAG_structure_type, size: 960, align: 64, elements: !1808)
!1808 = !{!44, !51, !46, !584, !585, !586, !587, !1809}
!1809 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !1810, size: 640, align: 64, offset: 320)
!1810 = !DICompositeType(tag: DW_TAG_array_type, baseType: !590, size: 640, align: 64, elements: !281)
!1811 = !DIGlobalVariableExpression(var: !1812, expr: !DIExpression())
!1812 = distinct !DIGlobalVariable(name: "type runtime.timerNode", scope: !41, file: !41, line: 1, type: !1813, isLocal: false, isDefinition: true, align: 64)
!1813 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !1814)
!1814 = !{!44, !51, !46, !683, !684, !1815}
!1815 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1816, size: 144, align: 8, offset: 256)
!1816 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 144, align: 8, elements: !68)
!1817 = !DIGlobalVariableExpression(var: !1818, expr: !DIExpression())
!1818 = distinct !DIGlobalVariable(name: "type *runtime.timerNode", scope: !41, file: !41, line: 1, type: !566, isLocal: false, isDefinition: true, align: 64)
!1819 = !DIGlobalVariableExpression(var: !1820, expr: !DIExpression())
!1820 = distinct !DIGlobalVariable(name: "type *int", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1821 = !DIGlobalVariableExpression(var: !1822, expr: !DIExpression())
!1822 = distinct !DIGlobalVariable(name: "type int", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1823 = !DIGlobalVariableExpression(var: !1824, expr: !DIExpression())
!1824 = distinct !DIGlobalVariable(name: "type *uint32", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1825 = !DIGlobalVariableExpression(var: !1826, expr: !DIExpression())
!1826 = distinct !DIGlobalVariable(name: "type uint32", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1827 = !DIGlobalVariableExpression(var: !1828, expr: !DIExpression())
!1828 = distinct !DIGlobalVariable(name: "type struct{lock runtime.synctestLock; timers *runtime.timerNode; firingTimers *runtime.timerNode; root *internal/task.Task; main *internal/task.Task; waiter *internal/task.Task; total int; running int; active int; rootSleeping bool; waiting bool; done bool; now int64; timerSeq uint32}", scope: !41, file: !41, line: 1, type: !1829, isLocal: false, isDefinition: true, align: 64)
!1829 = !DICompositeType(tag: DW_TAG_structure_type, size: 2112, align: 64, elements: !1830)
!1830 = !{!44, !51, !46, !584, !585, !586, !587, !1831}
!1831 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !1832, size: 1792, align: 64, offset: 320)
!1832 = !DICompositeType(tag: DW_TAG_array_type, baseType: !590, size: 1792, align: 64, elements: !553)
!1833 = !DIGlobalVariableExpression(var: !1834, expr: !DIExpression())
!1834 = distinct !DIGlobalVariable(name: "type runtime.synctestBubble", scope: !41, file: !41, line: 1, type: !681, isLocal: false, isDefinition: true, align: 64)
!1835 = !DIGlobalVariableExpression(var: !1836, expr: !DIExpression())
!1836 = distinct !DIGlobalVariable(name: "type *runtime.synctestBubble", scope: !41, file: !41, line: 1, type: !1837, isLocal: false, isDefinition: true, align: 64)
!1837 = !DICompositeType(tag: DW_TAG_structure_type, size: 960, align: 64, elements: !1838)
!1838 = !{!568, !569, !570, !571, !1839}
!1839 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1840, size: 768, align: 64, offset: 192)
!1840 = !DICompositeType(tag: DW_TAG_structure_type, size: 768, align: 64, elements: !1841)
!1841 = !{!575, !1842}
!1842 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1843, size: 704, align: 64, offset: 64)
!1843 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 704, align: 64, elements: !58)
!1844 = !DIGlobalVariableExpression(var: !1845, expr: !DIExpression())
!1845 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !559, isLocal: true, isDefinition: true)
!1846 = !DIGlobalVariableExpression(var: !1847, expr: !DIExpression())
!1847 = distinct !DIGlobalVariable(scope: null, file: !1613, line: 1, type: !884, isLocal: true, isDefinition: true)
!1848 = !DIGlobalVariableExpression(var: !1849, expr: !DIExpression())
!1849 = distinct !DIGlobalVariable(scope: null, file: !1850, line: 1, type: !62, isLocal: true, isDefinition: true)
!1850 = !DIFile(filename: "time.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1851 = !DIGlobalVariableExpression(var: !1852, expr: !DIExpression())
!1852 = distinct !DIGlobalVariable(scope: null, file: !1850, line: 1, type: !74, isLocal: true, isDefinition: true)
!1853 = !DIGlobalVariableExpression(var: !1854, expr: !DIExpression())
!1854 = distinct !DIGlobalVariable(scope: null, file: !1850, line: 1, type: !509, isLocal: true, isDefinition: true)
!1855 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !1856)
!1856 = !{!172}
!1857 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1401, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!1858 = distinct !DICompileUnit(language: DW_LANG_C99, file: !184, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!1859 = !{!"TinyGo version 0.44.0"}
!1860 = !{i32 2, !"Debug Info Version", i32 3}
!1861 = !{i32 7, !"Dwarf Version", i32 4}
!1862 = distinct !DISubprogram(name: "sync/atomic.SwapUint32", linkageName: "sync/atomic.SwapUint32", scope: !1863, file: !1863, line: 77, type: !1864, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !185, retainedNodes: !1867)
!1863 = !DIFile(filename: "doc.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/sync/atomic")
!1864 = !DISubroutineType(types: !1865)
!1865 = !{!1866, !32}
!1866 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!1867 = !{!1868, !1869}
!1868 = !DILocalVariable(name: "addr", arg: 1, scope: !1862, file: !1863, line: 77, type: !1866)
!1869 = !DILocalVariable(name: "new", arg: 2, scope: !1862, file: !1863, line: 77, type: !32)
!1870 = !DILocation(line: 77, column: 6, scope: !1862)
!1871 = distinct !DISubprogram(name: "sync/atomic.OrUint32", linkageName: "sync/atomic.OrUint32", scope: !1863, file: !1863, line: 164, type: !1864, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !185, retainedNodes: !1872)
!1872 = !{!1873, !1874}
!1873 = !DILocalVariable(name: "addr", arg: 1, scope: !1871, file: !1863, line: 164, type: !1866)
!1874 = !DILocalVariable(name: "mask", arg: 2, scope: !1871, file: !1863, line: 164, type: !32)
!1875 = !DILocation(line: 164, column: 6, scope: !1871)
!1876 = distinct !DISubprogram(name: "(*sync/atomic.Uint32).Or", linkageName: "(*sync/atomic.Uint32).Or", scope: !1877, file: !1877, line: 169, type: !1878, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !185, retainedNodes: !1881)
!1877 = !DIFile(filename: "type.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/sync/atomic")
!1878 = !DISubroutineType(types: !1879)
!1879 = !{!1880, !32}
!1880 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 64, align: 64, dwarfAddressSpace: 0)
!1881 = !{!1882, !1883}
!1882 = !DILocalVariable(name: "x", arg: 1, scope: !1876, file: !1877, line: 169, type: !1880)
!1883 = !DILocalVariable(name: "mask", arg: 2, scope: !1876, file: !1877, line: 169, type: !32)
!1884 = !DILocation(line: 169, column: 18, scope: !1876)
!1885 = !DILocation(line: 169, column: 66, scope: !1876)
!1886 = !DILocation(line: 169, column: 68, scope: !1876)
!1887 = !DILocation(line: 169, column: 71, scope: !1876)
!1888 = !DILocation(line: 169, column: 64, scope: !1876)
!1889 = !DILocation(line: 169, column: 49, scope: !1876)
!1890 = distinct !DISubprogram(name: "(*sync/atomic.Uint32).Swap", linkageName: "(*sync/atomic.Uint32).Swap", scope: !1877, file: !1877, line: 153, type: !1878, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !185, retainedNodes: !1891)
!1891 = !{!1892, !1893}
!1892 = !DILocalVariable(name: "x", arg: 1, scope: !1890, file: !1877, line: 153, type: !1880)
!1893 = !DILocalVariable(name: "new", arg: 2, scope: !1890, file: !1877, line: 153, type: !32)
!1894 = !DILocation(line: 153, column: 18, scope: !1890)
!1895 = !DILocation(line: 153, column: 69, scope: !1890)
!1896 = !DILocation(line: 153, column: 71, scope: !1890)
!1897 = !DILocation(line: 153, column: 74, scope: !1890)
!1898 = !DILocation(line: 153, column: 67, scope: !1890)
!1899 = !DILocation(line: 153, column: 50, scope: !1890)
!1900 = distinct !DISubprogram(name: "(*internal/futex.Futex).WakeAll", linkageName: "(*internal/futex.Futex).WakeAll", scope: !1901, file: !1901, line: 58, type: !1902, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !226, retainedNodes: !1905)
!1901 = !DIFile(filename: "futex.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/futex")
!1902 = !DISubroutineType(types: !1903)
!1903 = !{!1904}
!1904 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !146, size: 64, align: 64, dwarfAddressSpace: 0)
!1905 = !{!1906}
!1906 = !DILocalVariable(name: "f", arg: 1, scope: !1900, file: !1901, line: 58, type: !1904)
!1907 = !DILocation(line: 58, column: 17, scope: !1900)
!1908 = !DILocation(line: 59, column: 50, scope: !1900)
!1909 = !DILocation(line: 59, column: 52, scope: !1900)
!1910 = !DILocation(line: 59, column: 23, scope: !1900)
!1911 = !DILocation(line: 60, column: 2, scope: !1900)
!1912 = distinct !DISubprogram(name: "runtime/interrupt.In", linkageName: "runtime/interrupt.In", scope: !1913, file: !1913, line: 28, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1303)
!1913 = !DIFile(filename: "interrupt_none.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime/interrupt")
!1914 = !DISubroutineType(types: !15)
!1915 = !DILocation(line: 30, column: 2, scope: !1912)
!1916 = distinct !DISubprogram(name: "internal/task.Current", linkageName: "internal/task.Current", scope: !2, file: !2, line: 17, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1314)
!1917 = !DILocation(line: 19, column: 2, scope: !1916)
!1918 = distinct !DISubprogram(name: "runtime.initRand", linkageName: "runtime.initRand", scope: !31, file: !31, line: 25, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !1919)
!1919 = !{!1920, !1921, !1922}
!1920 = !DILocalVariable(name: "r", scope: !1918, file: !31, line: 26, type: !11)
!1921 = !DILocalVariable(name: "xorshift64State", scope: !1918, file: !31, line: 49, type: !11)
!1922 = !DILocalVariable(name: "xorshift32State", scope: !1918, file: !31, line: 31, type: !32)
!1923 = !DILocation(line: 26, column: 22, scope: !1918)
!1924 = !DILocation(line: 26, column: 2, scope: !1918)
!1925 = !DILocation(line: 27, column: 27, scope: !1918)
!1926 = !DILocation(line: 27, column: 29, scope: !1918)
!1927 = !DILocation(line: 27, column: 2, scope: !1918)
!1928 = !DILocation(line: 28, column: 27, scope: !1918)
!1929 = !DILocation(line: 28, column: 26, scope: !1918)
!1930 = !DILocation(line: 28, column: 2, scope: !1918)
!1931 = !DILocation(line: 29, column: 2, scope: !1918)
!1932 = distinct !DISubprogram(name: "runtime.hardwareRand", linkageName: "runtime.hardwareRand", scope: !1432, file: !1432, line: 34, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !1933)
!1933 = !{!1934}
!1934 = !DILocalVariable(name: "n", scope: !1932, file: !1432, line: 34, type: !11)
!1935 = !DILocation(line: 35, column: 29, scope: !1932)
!1936 = !DILocation(line: 35, column: 13, scope: !1932)
!1937 = !DILocation(line: 35, column: 2, scope: !1932)
!1938 = !DILocation(line: 36, column: 29, scope: !1932)
!1939 = !DILocation(line: 36, column: 13, scope: !1932)
!1940 = !DILocation(line: 36, column: 33, scope: !1932)
!1941 = !DILocation(line: 36, column: 2, scope: !1932)
!1942 = !DILocation(line: 37, column: 9, scope: !1932)
!1943 = !DILocation(line: 37, column: 2, scope: !1932)
!1944 = distinct !DISubprogram(name: "runtime.getCurrentStackPointer", linkageName: "runtime.getCurrentStackPointer", scope: !1945, file: !1945, line: 25, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!1945 = !DIFile(filename: "arch_arm64.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1946 = !DILocation(line: 26, column: 26, scope: !1944)
!1947 = !DILocation(line: 26, column: 16, scope: !1944)
!1948 = !DILocation(line: 26, column: 2, scope: !1944)
!1949 = distinct !DISubprogram(name: "runtime.stacksave", linkageName: "runtime.stacksave", scope: !1401, file: !1401, line: 60, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!1950 = !DILocation(line: 60, column: 6, scope: !1949)
!1951 = distinct !DISubprogram(name: "runtime.nilPanic", linkageName: "runtime.nilPanic", scope: !90, file: !90, line: 240, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!1952 = !DILocation(line: 241, column: 30, scope: !1951)
!1953 = !DILocation(line: 241, column: 16, scope: !1951)
!1954 = !DILocation(line: 242, column: 2, scope: !1951)
!1955 = distinct !DISubprogram(name: "runtime.runtimePanicAt", linkageName: "runtime.runtimePanicAt", scope: !90, file: !90, line: 123, type: !1956, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !1959)
!1956 = !DISubroutineType(types: !1957)
!1957 = !{!9, !1958}
!1958 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.Error", baseType: !259)
!1959 = !{!1960, !1961}
!1960 = !DILocalVariable(name: "addr", arg: 1, scope: !1955, file: !90, line: 123, type: !9)
!1961 = !DILocalVariable(name: "err", arg: 2, scope: !1955, file: !90, line: 123, type: !1958)
!1962 = !DILocation(line: 123, column: 6, scope: !1955)
!1963 = !DILocation(line: 124, column: 18, scope: !1955)
!1964 = !DILocation(line: 0, scope: !1955)
!1965 = !DILocation(line: 126, column: 7, scope: !1955)
!1966 = !DILocation(line: 130, column: 22, scope: !1955)
!1967 = !DILocation(line: 130, column: 21, scope: !1955)
!1968 = !DILocation(line: 131, column: 3, scope: !1955)
!1969 = !DILocation(line: 133, column: 13, scope: !1955)
!1970 = !DILocation(line: 134, column: 14, scope: !1955)
!1971 = !DILocation(line: 134, column: 23, scope: !1955)
!1972 = !DILocation(line: 134, column: 13, scope: !1955)
!1973 = !DILocation(line: 136, column: 14, scope: !1955)
!1974 = !DILocation(line: 137, column: 20, scope: !1955)
!1975 = !DILocation(line: 137, column: 19, scope: !1955)
!1976 = !DILocation(line: 137, column: 26, scope: !1955)
!1977 = !DILocation(line: 137, column: 11, scope: !1955)
!1978 = !DILocation(line: 139, column: 9, scope: !1955)
!1979 = !DILocation(line: 140, column: 7, scope: !1955)
!1980 = !DILocation(line: 141, column: 2, scope: !1955)
!1981 = distinct !DISubprogram(name: "runtime.clearPanicReplay", linkageName: "runtime.clearPanicReplay", scope: !1982, file: !1982, line: 10, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!1982 = !DIFile(filename: "panic_unwind_setjmp.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1983 = !DILocation(line: 11, column: 2, scope: !1981)
!1984 = distinct !DISubprogram(name: "runtime.startPanicUnwind", linkageName: "runtime.startPanicUnwind", scope: !90, file: !90, line: 60, type: !1985, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !1988)
!1985 = !DISubroutineType(types: !1986)
!1986 = !{!259, !1987}
!1987 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.panicState", baseType: !19)
!1988 = !{!1989, !1990, !1991, !2003, !2004}
!1989 = !DILocalVariable(name: "message", arg: 1, scope: !1984, file: !90, line: 60, type: !259)
!1990 = !DILocalVariable(name: "state", arg: 2, scope: !1984, file: !90, line: 60, type: !1987)
!1991 = !DILocalVariable(name: "frame", scope: !1984, file: !90, line: 66, type: !1992)
!1992 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1993, size: 64, align: 64, dwarfAddressSpace: 0)
!1993 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.deferFrame", baseType: !1994)
!1994 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !1995)
!1995 = !{!1996, !1997, !1998, !1999, !2000, !2001, !2002}
!1996 = !DIDerivedType(tag: DW_TAG_member, name: "JumpSP", baseType: !9, size: 64, align: 64)
!1997 = !DIDerivedType(tag: DW_TAG_member, name: "JumpPC", baseType: !9, size: 64, align: 64, offset: 64)
!1998 = !DIDerivedType(tag: DW_TAG_member, name: "ExtraRegs", baseType: !1790, align: 64, offset: 128)
!1999 = !DIDerivedType(tag: DW_TAG_member, name: "Previous", baseType: !1992, size: 64, align: 64, offset: 128)
!2000 = !DIDerivedType(tag: DW_TAG_member, name: "PanicState", baseType: !1987, size: 8, align: 8, offset: 192)
!2001 = !DIDerivedType(tag: DW_TAG_member, name: "PanicValue", baseType: !259, size: 128, align: 64, offset: 256)
!2002 = !DIDerivedType(tag: DW_TAG_member, name: "DeferPtr", baseType: !9, size: 64, align: 64, offset: 384)
!2003 = !DILocalVariable(name: "PanicValue", scope: !1984, file: !90, line: 42, type: !259)
!2004 = !DILocalVariable(name: "PanicState", scope: !1984, file: !90, line: 41, type: !1987)
!2005 = !DILocation(line: 60, column: 6, scope: !1984)
!2006 = !DILocation(line: 0, scope: !1984)
!2007 = !DILocation(line: 63, column: 39, scope: !1984)
!2008 = !DILocation(line: 66, column: 28, scope: !1984)
!2009 = !DILocation(line: 66, column: 2, scope: !1984)
!2010 = !DILocation(line: 67, column: 5, scope: !1984)
!2011 = !DILocation(line: 67, column: 11, scope: !1984)
!2012 = !DILocation(line: 68, column: 3, scope: !1984)
!2013 = !DILocation(line: 70, column: 5, scope: !1984)
!2014 = !DILocation(line: 70, column: 10, scope: !1984)
!2015 = !DILocation(line: 70, column: 21, scope: !1984)
!2016 = !DILocation(line: 73, column: 12, scope: !1984)
!2017 = !DILocation(line: 73, column: 18, scope: !1984)
!2018 = !DILocation(line: 73, column: 29, scope: !1984)
!2019 = !DILocation(line: 73, column: 3, scope: !1984)
!2020 = !DILocation(line: 60, column: 44, scope: !1984)
!2021 = !DILocation(line: 75, column: 2, scope: !1984)
!2022 = !DILocation(line: 75, column: 21, scope: !1984)
!2023 = !DILocation(line: 75, column: 8, scope: !1984)
!2024 = !DILocation(line: 76, column: 2, scope: !1984)
!2025 = !DILocation(line: 76, column: 21, scope: !1984)
!2026 = !DILocation(line: 76, column: 8, scope: !1984)
!2027 = !DILocation(line: 77, column: 21, scope: !1984)
!2028 = !DILocation(line: 77, column: 20, scope: !1984)
!2029 = !DILocation(line: 77, column: 2, scope: !1984)
!2030 = !DILocation(line: 64, column: 3, scope: !1984)
!2031 = distinct !DISubprogram(name: "runtime.printstring", linkageName: "runtime.printstring", scope: !108, file: !108, line: 12, type: !2032, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2034)
!2032 = !DISubroutineType(types: !2033)
!2033 = !{!498}
!2034 = !{!2035, !2036}
!2035 = !DILocalVariable(name: "s", arg: 1, scope: !2031, file: !108, line: 12, type: !498)
!2036 = !DILocalVariable(name: "i", scope: !2031, file: !108, line: 13, type: !1566)
!2037 = !DILocation(line: 12, column: 6, scope: !2031)
!2038 = !DILocation(line: 13, column: 6, scope: !2031)
!2039 = !DILocation(line: 0, scope: !2031)
!2040 = !DILocation(line: 13, column: 14, scope: !2031)
!2041 = !DILocation(line: 13, column: 22, scope: !2031)
!2042 = !DILocation(line: 13, column: 21, scope: !2031)
!2043 = !DILocation(line: 13, column: 16, scope: !2031)
!2044 = !DILocation(line: 14, column: 13, scope: !2031)
!2045 = !DILocation(line: 14, column: 11, scope: !2031)
!2046 = !DILocation(line: 14, column: 12, scope: !2031)
!2047 = !DILocation(line: 14, column: 10, scope: !2031)
!2048 = !DILocation(line: 13, column: 26, scope: !2031)
!2049 = !DILocation(line: 16, column: 2, scope: !2031)
!2050 = distinct !DISubprogram(name: "(Go interface method)", scope: !2051, file: !2051, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1858)
!2051 = !DIFile(filename: "<Go interface method>", directory: "")
!2052 = !DILocation(line: 0, scope: !2050)
!2053 = distinct !DISubprogram(name: "runtime.printptr", linkageName: "runtime.printptr", scope: !108, file: !108, line: 375, type: !2054, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2056)
!2054 = !DISubroutineType(types: !2055)
!2055 = !{!38}
!2056 = !{!2057, !2058, !2059}
!2057 = !DILocalVariable(name: "ptr", arg: 1, scope: !2053, file: !108, line: 375, type: !38)
!2058 = !DILocalVariable(name: "i", scope: !2053, file: !108, line: 382, type: !1566)
!2059 = !DILocalVariable(name: "nibble", scope: !2053, file: !108, line: 383, type: !200)
!2060 = !DILocation(line: 375, column: 6, scope: !2053)
!2061 = !DILocation(line: 376, column: 5, scope: !2053)
!2062 = !DILocation(line: 376, column: 9, scope: !2053)
!2063 = !DILocation(line: 0, scope: !2053)
!2064 = !DILocation(line: 377, column: 14, scope: !2053)
!2065 = !DILocation(line: 378, column: 3, scope: !2053)
!2066 = !DILocation(line: 380, column: 9, scope: !2053)
!2067 = !DILocation(line: 381, column: 9, scope: !2053)
!2068 = !DILocation(line: 382, column: 6, scope: !2053)
!2069 = !DILocation(line: 375, column: 15, scope: !2053)
!2070 = !DILocation(line: 382, column: 14, scope: !2053)
!2071 = !DILocation(line: 382, column: 16, scope: !2053)
!2072 = !DILocation(line: 383, column: 18, scope: !2053)
!2073 = !DILocation(line: 383, column: 22, scope: !2053)
!2074 = !DILocation(line: 383, column: 17, scope: !2053)
!2075 = !DILocation(line: 383, column: 3, scope: !2053)
!2076 = !DILocation(line: 384, column: 6, scope: !2053)
!2077 = !DILocation(line: 384, column: 13, scope: !2053)
!2078 = !DILocation(line: 385, column: 12, scope: !2053)
!2079 = !DILocation(line: 385, column: 19, scope: !2053)
!2080 = !DILocation(line: 385, column: 11, scope: !2053)
!2081 = !DILocation(line: 389, column: 3, scope: !2053)
!2082 = !DILocation(line: 382, column: 45, scope: !2053)
!2083 = !DILocation(line: 387, column: 12, scope: !2053)
!2084 = !DILocation(line: 387, column: 19, scope: !2053)
!2085 = !DILocation(line: 387, column: 24, scope: !2053)
!2086 = !DILocation(line: 387, column: 11, scope: !2053)
!2087 = !DILocation(line: 391, column: 2, scope: !2053)
!2088 = distinct !DISubprogram(name: "runtime.printnl", linkageName: "runtime.printnl", scope: !108, file: !108, line: 286, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!2089 = !DILocation(line: 0, scope: !2088)
!2090 = !DILocation(line: 288, column: 10, scope: !2088)
!2091 = !DILocation(line: 290, column: 9, scope: !2088)
!2092 = !DILocation(line: 291, column: 2, scope: !2088)
!2093 = distinct !DISubprogram(name: "runtime.putchar", linkageName: "runtime.putchar", scope: !37, file: !37, line: 234, type: !2094, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2096)
!2094 = !DISubroutineType(types: !2095)
!2095 = !{!200}
!2096 = !{!2097, !2098}
!2097 = !DILocalVariable(name: "c", arg: 1, scope: !2093, file: !37, line: 234, type: !200)
!2098 = !DILocalVariable(name: "buf", scope: !2093, file: !37, line: 235, type: !2099)
!2099 = !DICompositeType(tag: DW_TAG_array_type, baseType: !200, size: 8, align: 8, elements: !234)
!2100 = !DILocation(line: 234, column: 6, scope: !2093)
!2101 = !DILocation(line: 235, column: 2, scope: !2093)
!2102 = !DILocation(line: 235, column: 16, scope: !2093)
!2103 = !DILocation(line: 235, column: 17, scope: !2093)
!2104 = !DILocation(line: 236, column: 35, scope: !2093)
!2105 = !DILocation(line: 236, column: 12, scope: !2093)
!2106 = !DILocation(line: 237, column: 2, scope: !2093)
!2107 = distinct !DISubprogram(name: "runtime.currentDeferFrame", linkageName: "runtime.currentDeferFrame", scope: !90, file: !90, line: 148, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2108)
!2108 = !{!2109}
!2109 = !DILocalVariable(name: "currentTask", scope: !2107, file: !90, line: 149, type: !1522)
!2110 = !DILocation(line: 149, column: 29, scope: !2107)
!2111 = !DILocation(line: 149, column: 2, scope: !2107)
!2112 = !DILocation(line: 150, column: 5, scope: !2107)
!2113 = !DILocation(line: 150, column: 17, scope: !2107)
!2114 = !DILocation(line: 0, scope: !2107)
!2115 = !DILocation(line: 151, column: 3, scope: !2107)
!2116 = !DILocation(line: 153, column: 23, scope: !2107)
!2117 = !DILocation(line: 153, column: 35, scope: !2107)
!2118 = !DILocation(line: 153, column: 2, scope: !2107)
!2119 = distinct !DISubprogram(name: "runtime.startUnwind", linkageName: "runtime.startUnwind", scope: !1982, file: !1982, line: 5, type: !2120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2122)
!2120 = !DISubroutineType(types: !2121)
!2121 = !{!1992}
!2122 = !{!2123}
!2123 = !DILocalVariable(name: "frame", arg: 1, scope: !2119, file: !1982, line: 5, type: !1992)
!2124 = !DILocation(line: 5, column: 6, scope: !2119)
!2125 = !DILocation(line: 6, column: 17, scope: !2119)
!2126 = !DILocation(line: 6, column: 16, scope: !2119)
!2127 = !DILocation(line: 7, column: 2, scope: !2119)
!2128 = distinct !DISubprogram(name: "(*runtime.plainError).Error", linkageName: "(*runtime.plainError).Error", scope: !1345, file: !1345, line: 13, type: !2129, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!2129 = !DISubroutineType(types: !2130)
!2130 = !{!2131}
!2131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2132, size: 64, align: 64, dwarfAddressSpace: 0)
!2132 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.plainError", baseType: !498)
!2133 = !DILocation(line: 0, scope: !2128)
!2134 = distinct !DISubprogram(name: "(runtime.plainError).Error", linkageName: "(runtime.plainError).Error", scope: !1345, file: !1345, line: 13, type: !2135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2137)
!2135 = !DISubroutineType(types: !2136)
!2136 = !{!2132}
!2137 = !{!2138}
!2138 = !DILocalVariable(name: "e", arg: 1, scope: !2134, file: !1345, line: 13, type: !2132)
!2139 = !DILocation(line: 13, column: 21, scope: !2134)
!2140 = !DILocation(line: 13, column: 52, scope: !2134)
!2141 = !DILocation(line: 13, column: 38, scope: !2134)
!2142 = distinct !DISubprogram(name: "(runtime.plainError).Error$invoke", linkageName: "(runtime.plainError).Error$invoke", scope: !1345, file: !1345, line: 13, type: !2135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!2143 = !DILocation(line: 13, column: 21, scope: !2142)
!2144 = distinct !DISubprogram(name: "runtime.runtimeFatal", linkageName: "runtime.runtimeFatal", scope: !90, file: !90, line: 113, type: !2032, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2145)
!2145 = !{!2146}
!2146 = !DILocalVariable(name: "msg", arg: 1, scope: !2144, file: !90, line: 113, type: !498)
!2147 = !DILocation(line: 113, column: 6, scope: !2144)
!2148 = !DILocation(line: 0, scope: !2144)
!2149 = !DILocation(line: 115, column: 7, scope: !2144)
!2150 = !DILocation(line: 117, column: 13, scope: !2144)
!2151 = !DILocation(line: 118, column: 14, scope: !2144)
!2152 = !DILocation(line: 118, column: 13, scope: !2144)
!2153 = !DILocation(line: 119, column: 9, scope: !2144)
!2154 = !DILocation(line: 120, column: 7, scope: !2144)
!2155 = !DILocation(line: 121, column: 2, scope: !2144)
!2156 = distinct !DISubprogram(name: "runtime.runtimePanic", linkageName: "runtime.runtimePanic", scope: !90, file: !90, line: 105, type: !2157, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2159)
!2157 = !DISubroutineType(types: !2158)
!2158 = !{!1958}
!2159 = !{!2160}
!2160 = !DILocalVariable(name: "err", arg: 1, scope: !2156, file: !90, line: 105, type: !1958)
!2161 = !DILocation(line: 105, column: 6, scope: !2156)
!2162 = !DILocation(line: 108, column: 30, scope: !2156)
!2163 = !DILocation(line: 108, column: 35, scope: !2156)
!2164 = !DILocation(line: 108, column: 16, scope: !2156)
!2165 = !DILocation(line: 109, column: 2, scope: !2156)
!2166 = distinct !DISubprogram(name: "runtime.printint32", linkageName: "runtime.printint32", scope: !108, file: !108, line: 65, type: !2167, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2169)
!2167 = !DISubroutineType(types: !2168)
!2168 = !{!87}
!2169 = !{!2170}
!2170 = !DILocalVariable(name: "n", arg: 1, scope: !2166, file: !108, line: 65, type: !87)
!2171 = !DILocation(line: 65, column: 6, scope: !2166)
!2172 = !DILocation(line: 68, column: 5, scope: !2166)
!2173 = !DILocation(line: 68, column: 7, scope: !2166)
!2174 = !DILocation(line: 0, scope: !2166)
!2175 = !DILocation(line: 69, column: 10, scope: !2166)
!2176 = !DILocation(line: 70, column: 8, scope: !2166)
!2177 = !DILocation(line: 70, column: 7, scope: !2166)
!2178 = !DILocation(line: 70, column: 3, scope: !2166)
!2179 = !DILocation(line: 65, column: 17, scope: !2166)
!2180 = !DILocation(line: 72, column: 21, scope: !2166)
!2181 = !DILocation(line: 72, column: 13, scope: !2166)
!2182 = !DILocation(line: 73, column: 2, scope: !2166)
!2183 = distinct !DISubprogram(name: "runtime.printuint64", linkageName: "runtime.printuint64", scope: !108, file: !108, line: 76, type: !2184, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2186)
!2184 = !DISubroutineType(types: !2185)
!2185 = !{!11}
!2186 = !{!2187, !2188, !2190, !2191, !2192, !2193}
!2187 = !DILocalVariable(name: "n", arg: 1, scope: !2183, file: !108, line: 76, type: !11)
!2188 = !DILocalVariable(name: "digits", scope: !2183, file: !108, line: 77, type: !2189)
!2189 = !DICompositeType(tag: DW_TAG_array_type, baseType: !200, size: 160, align: 8, elements: !142)
!2190 = !DILocalVariable(name: "firstdigit", scope: !2183, file: !108, line: 79, type: !1566)
!2191 = !DILocalVariable(name: "i", scope: !2183, file: !108, line: 80, type: !1566)
!2192 = !DILocalVariable(name: "digit", scope: !2183, file: !108, line: 81, type: !200)
!2193 = !DILocalVariable(name: "i", scope: !2183, file: !108, line: 89, type: !1566)
!2194 = !DILocation(line: 76, column: 6, scope: !2183)
!2195 = !DILocation(line: 77, column: 2, scope: !2183)
!2196 = !DILocation(line: 79, column: 2, scope: !2183)
!2197 = !DILocation(line: 80, column: 6, scope: !2183)
!2198 = !DILocation(line: 0, scope: !2183)
!2199 = !DILocation(line: 76, column: 18, scope: !2183)
!2200 = !DILocation(line: 80, column: 15, scope: !2183)
!2201 = !DILocation(line: 80, column: 17, scope: !2183)
!2202 = !DILocation(line: 81, column: 17, scope: !2183)
!2203 = !DILocation(line: 81, column: 18, scope: !2183)
!2204 = !DILocation(line: 81, column: 22, scope: !2183)
!2205 = !DILocation(line: 81, column: 16, scope: !2183)
!2206 = !DILocation(line: 81, column: 3, scope: !2183)
!2207 = !DILocation(line: 82, column: 10, scope: !2183)
!2208 = !DILocation(line: 82, column: 15, scope: !2183)
!2209 = !DILocation(line: 82, column: 9, scope: !2183)
!2210 = !DILocation(line: 83, column: 6, scope: !2183)
!2211 = !DILocation(line: 83, column: 12, scope: !2183)
!2212 = !DILocation(line: 84, column: 17, scope: !2183)
!2213 = !DILocation(line: 84, column: 4, scope: !2183)
!2214 = !DILocation(line: 86, column: 3, scope: !2183)
!2215 = !DILocation(line: 80, column: 23, scope: !2183)
!2216 = !DILocation(line: 89, column: 11, scope: !2183)
!2217 = !DILocation(line: 89, column: 6, scope: !2183)
!2218 = !DILocation(line: 89, column: 23, scope: !2183)
!2219 = !DILocation(line: 89, column: 25, scope: !2183)
!2220 = !DILocation(line: 90, column: 18, scope: !2183)
!2221 = !DILocation(line: 90, column: 17, scope: !2183)
!2222 = !DILocation(line: 90, column: 10, scope: !2183)
!2223 = !DILocation(line: 89, column: 31, scope: !2183)
!2224 = !DILocation(line: 92, column: 2, scope: !2183)
!2225 = distinct !DISubprogram(name: "runtime.printuint32", linkageName: "runtime.printuint32", scope: !108, file: !108, line: 61, type: !2226, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2228)
!2226 = !DISubroutineType(types: !2227)
!2227 = !{!32}
!2228 = !{!2229}
!2229 = !DILocalVariable(name: "n", arg: 1, scope: !2225, file: !108, line: 61, type: !32)
!2230 = !DILocation(line: 61, column: 6, scope: !2225)
!2231 = !DILocation(line: 62, column: 21, scope: !2225)
!2232 = !DILocation(line: 62, column: 20, scope: !2225)
!2233 = !DILocation(line: 62, column: 13, scope: !2225)
!2234 = !DILocation(line: 63, column: 2, scope: !2225)
!2235 = distinct !DISubprogram(name: "runtime.dynamicLoader", linkageName: "__dynamic_loader", scope: !56, file: !56, line: 30, type: !2236, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2244)
!2236 = !DISubroutineType(types: !2237)
!2237 = !{!38, !2238}
!2238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2239, size: 64, align: 64, dwarfAddressSpace: 0)
!2239 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.dyn64", baseType: !2240)
!2240 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !2241)
!2241 = !{!2242, !2243}
!2242 = !DIDerivedType(tag: DW_TAG_member, name: "Tag", baseType: !1548, size: 64, align: 64)
!2243 = !DIDerivedType(tag: DW_TAG_member, name: "Val", baseType: !11, size: 64, align: 64, offset: 64)
!2244 = !{!2245, !2246, !2247, !2255, !2256, !2257, !2259}
!2245 = !DILocalVariable(name: "base", arg: 1, scope: !2235, file: !56, line: 30, type: !38)
!2246 = !DILocalVariable(name: "dyn", arg: 2, scope: !2235, file: !56, line: 30, type: !2238)
!2247 = !DILocalVariable(name: "rela", scope: !2235, file: !56, line: 31, type: !2248)
!2248 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2249, size: 64, align: 64, dwarfAddressSpace: 0)
!2249 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.rela64", baseType: !2250)
!2250 = !DICompositeType(tag: DW_TAG_structure_type, size: 192, align: 64, elements: !2251)
!2251 = !{!2252, !2253, !2254}
!2252 = !DIDerivedType(tag: DW_TAG_member, name: "Off", baseType: !11, size: 64, align: 64)
!2253 = !DIDerivedType(tag: DW_TAG_member, name: "Info", baseType: !11, size: 64, align: 64, offset: 64)
!2254 = !DIDerivedType(tag: DW_TAG_member, name: "Addend", baseType: !1548, size: 64, align: 64, offset: 128)
!2255 = !DILocalVariable(name: "relasz", scope: !2235, file: !56, line: 32, type: !11)
!2256 = !DILocalVariable(name: "ptr", scope: !2235, file: !56, line: 46, type: !9)
!2257 = !DILocalVariable(name: "ptr", scope: !2235, file: !56, line: 65, type: !2258)
!2258 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64, align: 64, dwarfAddressSpace: 0)
!2259 = !DILocalVariable(name: "rptr", scope: !2235, file: !56, line: 73, type: !9)
!2260 = !DILocation(line: 30, column: 6, scope: !2235)
!2261 = !DILocation(line: 31, column: 6, scope: !2235)
!2262 = !DILocation(line: 32, column: 2, scope: !2235)
!2263 = !DILocation(line: 0, scope: !2235)
!2264 = !DILocation(line: 35, column: 26, scope: !2235)
!2265 = !DILocation(line: 35, column: 10, scope: !2235)
!2266 = !DILocation(line: 30, column: 34, scope: !2235)
!2267 = !DILocation(line: 38, column: 6, scope: !2235)
!2268 = !DILocation(line: 38, column: 10, scope: !2235)
!2269 = !DILocation(line: 38, column: 14, scope: !2235)
!2270 = !DILocation(line: 39, column: 10, scope: !2235)
!2271 = !DILocation(line: 39, column: 14, scope: !2235)
!2272 = !DILocation(line: 40, column: 8, scope: !2235)
!2273 = !DILocation(line: 41, column: 36, scope: !2235)
!2274 = !DILocation(line: 41, column: 51, scope: !2235)
!2275 = !DILocation(line: 41, column: 55, scope: !2235)
!2276 = !DILocation(line: 41, column: 41, scope: !2235)
!2277 = !DILocation(line: 41, column: 35, scope: !2235)
!2278 = !DILocation(line: 41, column: 4, scope: !2235)
!2279 = !DILocation(line: 46, column: 25, scope: !2235)
!2280 = !DILocation(line: 46, column: 3, scope: !2235)
!2281 = !DILocation(line: 47, column: 20, scope: !2235)
!2282 = !DILocation(line: 47, column: 19, scope: !2235)
!2283 = !DILocation(line: 47, column: 3, scope: !2235)
!2284 = !DILocation(line: 48, column: 18, scope: !2235)
!2285 = !DILocation(line: 48, column: 3, scope: !2235)
!2286 = !DILocation(line: 42, column: 8, scope: !2235)
!2287 = !DILocation(line: 43, column: 20, scope: !2235)
!2288 = !DILocation(line: 43, column: 24, scope: !2235)
!2289 = !DILocation(line: 43, column: 29, scope: !2235)
!2290 = !DILocation(line: 43, column: 4, scope: !2235)
!2291 = !DILocation(line: 51, column: 5, scope: !2235)
!2292 = !DILocation(line: 51, column: 10, scope: !2235)
!2293 = !DILocation(line: 52, column: 15, scope: !2235)
!2294 = !DILocation(line: 56, column: 33, scope: !2235)
!2295 = !DILocation(line: 56, column: 10, scope: !2235)
!2296 = !DILocation(line: 59, column: 6, scope: !2235)
!2297 = !DILocation(line: 59, column: 13, scope: !2235)
!2298 = !DILocation(line: 59, column: 20, scope: !2235)
!2299 = !DILocation(line: 59, column: 25, scope: !2235)
!2300 = !DILocation(line: 60, column: 10, scope: !2235)
!2301 = !DILocation(line: 60, column: 15, scope: !2235)
!2302 = !DILocation(line: 61, column: 8, scope: !2235)
!2303 = !DILocation(line: 63, column: 36, scope: !2235)
!2304 = !DILocation(line: 63, column: 41, scope: !2235)
!2305 = !DILocation(line: 63, column: 58, scope: !2235)
!2306 = !DILocation(line: 63, column: 71, scope: !2235)
!2307 = !DILocation(line: 63, column: 76, scope: !2235)
!2308 = !DILocation(line: 63, column: 62, scope: !2235)
!2309 = !DILocation(line: 63, column: 12, scope: !2235)
!2310 = !DILocation(line: 65, column: 36, scope: !2235)
!2311 = !DILocation(line: 65, column: 51, scope: !2235)
!2312 = !DILocation(line: 65, column: 56, scope: !2235)
!2313 = !DILocation(line: 65, column: 41, scope: !2235)
!2314 = !DILocation(line: 65, column: 35, scope: !2235)
!2315 = !DILocation(line: 65, column: 4, scope: !2235)
!2316 = !DILocation(line: 66, column: 5, scope: !2235)
!2317 = !DILocation(line: 66, column: 18, scope: !2235)
!2318 = !DILocation(line: 66, column: 33, scope: !2235)
!2319 = !DILocation(line: 66, column: 38, scope: !2235)
!2320 = !DILocation(line: 66, column: 23, scope: !2235)
!2321 = !DILocation(line: 66, column: 4, scope: !2235)
!2322 = !DILocation(line: 73, column: 26, scope: !2235)
!2323 = !DILocation(line: 73, column: 3, scope: !2235)
!2324 = !DILocation(line: 74, column: 21, scope: !2235)
!2325 = !DILocation(line: 74, column: 20, scope: !2235)
!2326 = !DILocation(line: 74, column: 3, scope: !2235)
!2327 = !DILocation(line: 75, column: 20, scope: !2235)
!2328 = !DILocation(line: 75, column: 3, scope: !2235)
!2329 = !DILocation(line: 76, column: 3, scope: !2235)
!2330 = !DILocation(line: 69, column: 41, scope: !2235)
!2331 = !DILocation(line: 69, column: 46, scope: !2235)
!2332 = !DILocation(line: 69, column: 12, scope: !2235)
!2333 = !DILocation(line: 78, column: 2, scope: !2235)
!2334 = distinct !DISubprogram(name: "runtime.printlock", linkageName: "runtime.printlock", scope: !171, file: !171, line: 99, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!2335 = !DILocation(line: 101, column: 2, scope: !2334)
!2336 = distinct !DISubprogram(name: "runtime.printspace", linkageName: "runtime.printspace", scope: !108, file: !108, line: 282, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!2337 = !DILocation(line: 283, column: 9, scope: !2336)
!2338 = !DILocation(line: 284, column: 2, scope: !2336)
!2339 = distinct !DISubprogram(name: "runtime.printunlock", linkageName: "runtime.printunlock", scope: !171, file: !171, line: 103, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!2340 = !DILocation(line: 105, column: 2, scope: !2339)
!2341 = distinct !DISubprogram(name: "runtime.fminimum", linkageName: "fminimum", scope: !1332, file: !1332, line: 60, type: !2342, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2344)
!2342 = !DISubroutineType(types: !2343)
!2343 = !{!272, !272}
!2344 = !{!2345, !2346}
!2345 = !DILocalVariable(name: "x", arg: 1, scope: !2341, file: !1332, line: 60, type: !272)
!2346 = !DILocalVariable(name: "y", arg: 2, scope: !2341, file: !1332, line: 60, type: !272)
!2347 = !DILocation(line: 60, column: 6, scope: !2341)
!2348 = !DILocation(line: 61, column: 24, scope: !2341)
!2349 = !DILocation(line: 61, column: 27, scope: !2341)
!2350 = !DILocation(line: 61, column: 23, scope: !2341)
!2351 = !DILocation(line: 61, column: 2, scope: !2341)
!2352 = distinct !DISubprogram(name: "runtime.minimumFloat64", linkageName: "runtime.minimumFloat64", scope: !1332, file: !1332, line: 87, type: !2342, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2353)
!2353 = !{!2354, !2355}
!2354 = !DILocalVariable(name: "x", arg: 1, scope: !2352, file: !1332, line: 87, type: !272)
!2355 = !DILocalVariable(name: "y", arg: 2, scope: !2352, file: !1332, line: 87, type: !272)
!2356 = !DILocation(line: 87, column: 6, scope: !2352)
!2357 = !DILocation(line: 88, column: 38, scope: !2352)
!2358 = !DILocation(line: 88, column: 41, scope: !2352)
!2359 = !DILocation(line: 88, column: 37, scope: !2352)
!2360 = !DILocation(line: 88, column: 2, scope: !2352)
!2361 = distinct !DISubprogram(name: "runtime.minimumFloat[float64, int64]", linkageName: "runtime.minimumFloat[basic:float64,basic:int64]", scope: !1332, file: !1332, line: 101, type: !2362, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2364)
!2362 = !DISubroutineType(types: !2363)
!2363 = !{!272, !272, !1548, !1548}
!2364 = !{!2365, !2366, !2367, !2368, !2369, !2370}
!2365 = !DILocalVariable(name: "x", arg: 1, scope: !2361, file: !1332, line: 101, type: !272)
!2366 = !DILocalVariable(name: "y", arg: 2, scope: !2361, file: !1332, line: 101, type: !272)
!2367 = !DILocalVariable(name: "minPosNaN", arg: 3, scope: !2361, file: !1332, line: 101, type: !1548)
!2368 = !DILocalVariable(name: "magMask", arg: 4, scope: !2361, file: !1332, line: 101, type: !1548)
!2369 = !DILocalVariable(name: "xBits", scope: !2361, file: !1332, line: 102, type: !259)
!2370 = !DILocalVariable(name: "yBits", scope: !2361, file: !1332, line: 103, type: !259)
!2371 = !DILocation(line: 101, column: 6, scope: !2361)
!2372 = !DILocation(line: 101, column: 40, scope: !2361)
!2373 = !DILocation(line: 101, column: 43, scope: !2361)
!2374 = !DILocation(line: 102, column: 11, scope: !2361)
!2375 = !DILocation(line: 102, column: 2, scope: !2361)
!2376 = !DILocation(line: 103, column: 11, scope: !2361)
!2377 = !DILocation(line: 103, column: 2, scope: !2361)
!2378 = !DILocation(line: 107, column: 7, scope: !2361)
!2379 = !DILocation(line: 107, column: 16, scope: !2361)
!2380 = !DILocation(line: 107, column: 13, scope: !2361)
!2381 = !DILocation(line: 0, scope: !2361)
!2382 = !DILocation(line: 108, column: 10, scope: !2361)
!2383 = !DILocation(line: 108, column: 3, scope: !2361)
!2384 = !DILocation(line: 109, column: 7, scope: !2361)
!2385 = !DILocation(line: 109, column: 16, scope: !2361)
!2386 = !DILocation(line: 109, column: 13, scope: !2361)
!2387 = !DILocation(line: 110, column: 10, scope: !2361)
!2388 = !DILocation(line: 110, column: 3, scope: !2361)
!2389 = !DILocation(line: 118, column: 5, scope: !2361)
!2390 = !DILocation(line: 118, column: 11, scope: !2361)
!2391 = !DILocation(line: 119, column: 12, scope: !2361)
!2392 = !DILocation(line: 119, column: 3, scope: !2361)
!2393 = !DILocation(line: 121, column: 5, scope: !2361)
!2394 = !DILocation(line: 121, column: 11, scope: !2361)
!2395 = !DILocation(line: 122, column: 12, scope: !2361)
!2396 = !DILocation(line: 122, column: 3, scope: !2361)
!2397 = !DILocation(line: 124, column: 5, scope: !2361)
!2398 = !DILocation(line: 124, column: 14, scope: !2361)
!2399 = !DILocation(line: 124, column: 11, scope: !2361)
!2400 = !DILocation(line: 125, column: 10, scope: !2361)
!2401 = !DILocation(line: 125, column: 3, scope: !2361)
!2402 = !DILocation(line: 127, column: 10, scope: !2361)
!2403 = !DILocation(line: 127, column: 3, scope: !2361)
!2404 = distinct !DISubprogram(name: "runtime.fminimumf", linkageName: "fminimumf", scope: !1332, file: !1332, line: 65, type: !2405, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2408)
!2405 = !DISubroutineType(types: !2406)
!2406 = !{!2407, !2407}
!2407 = !DIBasicType(name: "float32", size: 32, encoding: DW_ATE_float)
!2408 = !{!2409, !2410}
!2409 = !DILocalVariable(name: "x", arg: 1, scope: !2404, file: !1332, line: 65, type: !2407)
!2410 = !DILocalVariable(name: "y", arg: 2, scope: !2404, file: !1332, line: 65, type: !2407)
!2411 = !DILocation(line: 65, column: 6, scope: !2404)
!2412 = !DILocation(line: 66, column: 24, scope: !2404)
!2413 = !DILocation(line: 66, column: 27, scope: !2404)
!2414 = !DILocation(line: 66, column: 23, scope: !2404)
!2415 = !DILocation(line: 66, column: 2, scope: !2404)
!2416 = distinct !DISubprogram(name: "runtime.minimumFloat32", linkageName: "runtime.minimumFloat32", scope: !1332, file: !1332, line: 83, type: !2405, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2417)
!2417 = !{!2418, !2419}
!2418 = !DILocalVariable(name: "x", arg: 1, scope: !2416, file: !1332, line: 83, type: !2407)
!2419 = !DILocalVariable(name: "y", arg: 2, scope: !2416, file: !1332, line: 83, type: !2407)
!2420 = !DILocation(line: 83, column: 6, scope: !2416)
!2421 = !DILocation(line: 84, column: 38, scope: !2416)
!2422 = !DILocation(line: 84, column: 41, scope: !2416)
!2423 = !DILocation(line: 84, column: 37, scope: !2416)
!2424 = !DILocation(line: 84, column: 2, scope: !2416)
!2425 = distinct !DISubprogram(name: "runtime.minimumFloat[float32, int32]", linkageName: "runtime.minimumFloat[basic:float32,basic:int32]", scope: !1332, file: !1332, line: 101, type: !2426, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2428)
!2426 = !DISubroutineType(types: !2427)
!2427 = !{!2407, !2407, !87, !87}
!2428 = !{!2429, !2430, !2431, !2432, !2433, !2434}
!2429 = !DILocalVariable(name: "x", arg: 1, scope: !2425, file: !1332, line: 101, type: !2407)
!2430 = !DILocalVariable(name: "y", arg: 2, scope: !2425, file: !1332, line: 101, type: !2407)
!2431 = !DILocalVariable(name: "minPosNaN", arg: 3, scope: !2425, file: !1332, line: 101, type: !87)
!2432 = !DILocalVariable(name: "magMask", arg: 4, scope: !2425, file: !1332, line: 101, type: !87)
!2433 = !DILocalVariable(name: "xBits", scope: !2425, file: !1332, line: 102, type: !259)
!2434 = !DILocalVariable(name: "yBits", scope: !2425, file: !1332, line: 103, type: !259)
!2435 = !DILocation(line: 101, column: 6, scope: !2425)
!2436 = !DILocation(line: 101, column: 40, scope: !2425)
!2437 = !DILocation(line: 101, column: 43, scope: !2425)
!2438 = !DILocation(line: 102, column: 11, scope: !2425)
!2439 = !DILocation(line: 102, column: 2, scope: !2425)
!2440 = !DILocation(line: 103, column: 11, scope: !2425)
!2441 = !DILocation(line: 103, column: 2, scope: !2425)
!2442 = !DILocation(line: 107, column: 7, scope: !2425)
!2443 = !DILocation(line: 107, column: 16, scope: !2425)
!2444 = !DILocation(line: 107, column: 13, scope: !2425)
!2445 = !DILocation(line: 0, scope: !2425)
!2446 = !DILocation(line: 108, column: 10, scope: !2425)
!2447 = !DILocation(line: 108, column: 3, scope: !2425)
!2448 = !DILocation(line: 109, column: 7, scope: !2425)
!2449 = !DILocation(line: 109, column: 16, scope: !2425)
!2450 = !DILocation(line: 109, column: 13, scope: !2425)
!2451 = !DILocation(line: 110, column: 10, scope: !2425)
!2452 = !DILocation(line: 110, column: 3, scope: !2425)
!2453 = !DILocation(line: 118, column: 5, scope: !2425)
!2454 = !DILocation(line: 118, column: 11, scope: !2425)
!2455 = !DILocation(line: 119, column: 12, scope: !2425)
!2456 = !DILocation(line: 119, column: 3, scope: !2425)
!2457 = !DILocation(line: 121, column: 5, scope: !2425)
!2458 = !DILocation(line: 121, column: 11, scope: !2425)
!2459 = !DILocation(line: 122, column: 12, scope: !2425)
!2460 = !DILocation(line: 122, column: 3, scope: !2425)
!2461 = !DILocation(line: 124, column: 5, scope: !2425)
!2462 = !DILocation(line: 124, column: 14, scope: !2425)
!2463 = !DILocation(line: 124, column: 11, scope: !2425)
!2464 = !DILocation(line: 125, column: 10, scope: !2425)
!2465 = !DILocation(line: 125, column: 3, scope: !2425)
!2466 = !DILocation(line: 127, column: 10, scope: !2425)
!2467 = !DILocation(line: 127, column: 3, scope: !2425)
!2468 = distinct !DISubprogram(name: "runtime.fmaximum", linkageName: "fmaximum", scope: !1332, file: !1332, line: 70, type: !2342, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2469)
!2469 = !{!2470, !2471}
!2470 = !DILocalVariable(name: "x", arg: 1, scope: !2468, file: !1332, line: 70, type: !272)
!2471 = !DILocalVariable(name: "y", arg: 2, scope: !2468, file: !1332, line: 70, type: !272)
!2472 = !DILocation(line: 70, column: 6, scope: !2468)
!2473 = !DILocation(line: 71, column: 24, scope: !2468)
!2474 = !DILocation(line: 71, column: 27, scope: !2468)
!2475 = !DILocation(line: 71, column: 23, scope: !2468)
!2476 = !DILocation(line: 71, column: 2, scope: !2468)
!2477 = distinct !DISubprogram(name: "runtime.maximumFloat64", linkageName: "runtime.maximumFloat64", scope: !1332, file: !1332, line: 95, type: !2342, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2478)
!2478 = !{!2479, !2480}
!2479 = !DILocalVariable(name: "x", arg: 1, scope: !2477, file: !1332, line: 95, type: !272)
!2480 = !DILocalVariable(name: "y", arg: 2, scope: !2477, file: !1332, line: 95, type: !272)
!2481 = !DILocation(line: 95, column: 6, scope: !2477)
!2482 = !DILocation(line: 96, column: 38, scope: !2477)
!2483 = !DILocation(line: 96, column: 41, scope: !2477)
!2484 = !DILocation(line: 96, column: 37, scope: !2477)
!2485 = !DILocation(line: 96, column: 2, scope: !2477)
!2486 = distinct !DISubprogram(name: "runtime.maximumFloat[float64, int64]", linkageName: "runtime.maximumFloat[basic:float64,basic:int64]", scope: !1332, file: !1332, line: 133, type: !2362, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2487)
!2487 = !{!2488, !2489, !2490, !2491, !2492, !2493, !2494}
!2488 = !DILocalVariable(name: "x", arg: 1, scope: !2486, file: !1332, line: 133, type: !272)
!2489 = !DILocalVariable(name: "y", arg: 2, scope: !2486, file: !1332, line: 133, type: !272)
!2490 = !DILocalVariable(name: "minPosNaN", arg: 3, scope: !2486, file: !1332, line: 133, type: !1548)
!2491 = !DILocalVariable(name: "magMask", arg: 4, scope: !2486, file: !1332, line: 133, type: !1548)
!2492 = !DILocalVariable(name: "xBits", scope: !2486, file: !1332, line: 134, type: !259)
!2493 = !DILocalVariable(name: "yBits", scope: !2486, file: !1332, line: 135, type: !259)
!2494 = !DILocalVariable(name: "maxNegNaN", scope: !2486, file: !1332, line: 149, type: !259)
!2495 = !DILocation(line: 133, column: 6, scope: !2486)
!2496 = !DILocation(line: 133, column: 40, scope: !2486)
!2497 = !DILocation(line: 133, column: 43, scope: !2486)
!2498 = !DILocation(line: 134, column: 11, scope: !2486)
!2499 = !DILocation(line: 134, column: 2, scope: !2486)
!2500 = !DILocation(line: 135, column: 11, scope: !2486)
!2501 = !DILocation(line: 135, column: 2, scope: !2486)
!2502 = !DILocation(line: 142, column: 5, scope: !2486)
!2503 = !DILocation(line: 142, column: 11, scope: !2486)
!2504 = !DILocation(line: 0, scope: !2486)
!2505 = !DILocation(line: 143, column: 12, scope: !2486)
!2506 = !DILocation(line: 143, column: 3, scope: !2486)
!2507 = !DILocation(line: 145, column: 5, scope: !2486)
!2508 = !DILocation(line: 145, column: 11, scope: !2486)
!2509 = !DILocation(line: 146, column: 12, scope: !2486)
!2510 = !DILocation(line: 146, column: 3, scope: !2486)
!2511 = !DILocation(line: 149, column: 16, scope: !2486)
!2512 = !DILocation(line: 149, column: 15, scope: !2486)
!2513 = !DILocation(line: 149, column: 2, scope: !2486)
!2514 = !DILocation(line: 151, column: 7, scope: !2486)
!2515 = !DILocation(line: 151, column: 16, scope: !2486)
!2516 = !DILocation(line: 151, column: 13, scope: !2486)
!2517 = !DILocation(line: 152, column: 10, scope: !2486)
!2518 = !DILocation(line: 152, column: 3, scope: !2486)
!2519 = !DILocation(line: 153, column: 7, scope: !2486)
!2520 = !DILocation(line: 153, column: 16, scope: !2486)
!2521 = !DILocation(line: 153, column: 13, scope: !2486)
!2522 = !DILocation(line: 154, column: 10, scope: !2486)
!2523 = !DILocation(line: 154, column: 3, scope: !2486)
!2524 = !DILocation(line: 156, column: 5, scope: !2486)
!2525 = !DILocation(line: 156, column: 14, scope: !2486)
!2526 = !DILocation(line: 156, column: 11, scope: !2486)
!2527 = !DILocation(line: 157, column: 10, scope: !2486)
!2528 = !DILocation(line: 157, column: 3, scope: !2486)
!2529 = !DILocation(line: 159, column: 10, scope: !2486)
!2530 = !DILocation(line: 159, column: 3, scope: !2486)
!2531 = distinct !DISubprogram(name: "runtime.fmaximumf", linkageName: "fmaximumf", scope: !1332, file: !1332, line: 75, type: !2405, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2532)
!2532 = !{!2533, !2534}
!2533 = !DILocalVariable(name: "x", arg: 1, scope: !2531, file: !1332, line: 75, type: !2407)
!2534 = !DILocalVariable(name: "y", arg: 2, scope: !2531, file: !1332, line: 75, type: !2407)
!2535 = !DILocation(line: 75, column: 6, scope: !2531)
!2536 = !DILocation(line: 76, column: 24, scope: !2531)
!2537 = !DILocation(line: 76, column: 27, scope: !2531)
!2538 = !DILocation(line: 76, column: 23, scope: !2531)
!2539 = !DILocation(line: 76, column: 2, scope: !2531)
!2540 = distinct !DISubprogram(name: "runtime.maximumFloat32", linkageName: "runtime.maximumFloat32", scope: !1332, file: !1332, line: 91, type: !2405, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2541)
!2541 = !{!2542, !2543}
!2542 = !DILocalVariable(name: "x", arg: 1, scope: !2540, file: !1332, line: 91, type: !2407)
!2543 = !DILocalVariable(name: "y", arg: 2, scope: !2540, file: !1332, line: 91, type: !2407)
!2544 = !DILocation(line: 91, column: 6, scope: !2540)
!2545 = !DILocation(line: 92, column: 38, scope: !2540)
!2546 = !DILocation(line: 92, column: 41, scope: !2540)
!2547 = !DILocation(line: 92, column: 37, scope: !2540)
!2548 = !DILocation(line: 92, column: 2, scope: !2540)
!2549 = distinct !DISubprogram(name: "runtime.maximumFloat[float32, int32]", linkageName: "runtime.maximumFloat[basic:float32,basic:int32]", scope: !1332, file: !1332, line: 133, type: !2426, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2550)
!2550 = !{!2551, !2552, !2553, !2554, !2555, !2556, !2557}
!2551 = !DILocalVariable(name: "x", arg: 1, scope: !2549, file: !1332, line: 133, type: !2407)
!2552 = !DILocalVariable(name: "y", arg: 2, scope: !2549, file: !1332, line: 133, type: !2407)
!2553 = !DILocalVariable(name: "minPosNaN", arg: 3, scope: !2549, file: !1332, line: 133, type: !87)
!2554 = !DILocalVariable(name: "magMask", arg: 4, scope: !2549, file: !1332, line: 133, type: !87)
!2555 = !DILocalVariable(name: "xBits", scope: !2549, file: !1332, line: 134, type: !259)
!2556 = !DILocalVariable(name: "yBits", scope: !2549, file: !1332, line: 135, type: !259)
!2557 = !DILocalVariable(name: "maxNegNaN", scope: !2549, file: !1332, line: 149, type: !259)
!2558 = !DILocation(line: 133, column: 6, scope: !2549)
!2559 = !DILocation(line: 133, column: 40, scope: !2549)
!2560 = !DILocation(line: 133, column: 43, scope: !2549)
!2561 = !DILocation(line: 134, column: 11, scope: !2549)
!2562 = !DILocation(line: 134, column: 2, scope: !2549)
!2563 = !DILocation(line: 135, column: 11, scope: !2549)
!2564 = !DILocation(line: 135, column: 2, scope: !2549)
!2565 = !DILocation(line: 142, column: 5, scope: !2549)
!2566 = !DILocation(line: 142, column: 11, scope: !2549)
!2567 = !DILocation(line: 0, scope: !2549)
!2568 = !DILocation(line: 143, column: 12, scope: !2549)
!2569 = !DILocation(line: 143, column: 3, scope: !2549)
!2570 = !DILocation(line: 145, column: 5, scope: !2549)
!2571 = !DILocation(line: 145, column: 11, scope: !2549)
!2572 = !DILocation(line: 146, column: 12, scope: !2549)
!2573 = !DILocation(line: 146, column: 3, scope: !2549)
!2574 = !DILocation(line: 149, column: 16, scope: !2549)
!2575 = !DILocation(line: 149, column: 15, scope: !2549)
!2576 = !DILocation(line: 149, column: 2, scope: !2549)
!2577 = !DILocation(line: 151, column: 7, scope: !2549)
!2578 = !DILocation(line: 151, column: 16, scope: !2549)
!2579 = !DILocation(line: 151, column: 13, scope: !2549)
!2580 = !DILocation(line: 152, column: 10, scope: !2549)
!2581 = !DILocation(line: 152, column: 3, scope: !2549)
!2582 = !DILocation(line: 153, column: 7, scope: !2549)
!2583 = !DILocation(line: 153, column: 16, scope: !2549)
!2584 = !DILocation(line: 153, column: 13, scope: !2549)
!2585 = !DILocation(line: 154, column: 10, scope: !2549)
!2586 = !DILocation(line: 154, column: 3, scope: !2549)
!2587 = !DILocation(line: 156, column: 5, scope: !2549)
!2588 = !DILocation(line: 156, column: 14, scope: !2549)
!2589 = !DILocation(line: 156, column: 11, scope: !2549)
!2590 = !DILocation(line: 157, column: 10, scope: !2549)
!2591 = !DILocation(line: 157, column: 3, scope: !2549)
!2592 = !DILocation(line: 159, column: 10, scope: !2549)
!2593 = !DILocation(line: 159, column: 3, scope: !2549)
!2594 = distinct !DISubprogram(name: "runtime.free", linkageName: "runtime.free", scope: !1411, file: !1411, line: 25, type: !2595, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2597)
!2595 = !DISubroutineType(types: !2596)
!2596 = !{!9}
!2597 = !{!2598}
!2598 = !DILocalVariable(name: "ptr", arg: 1, scope: !2594, file: !1411, line: 25, type: !9)
!2599 = !DILocation(line: 25, column: 6, scope: !2594)
!2600 = !DILocation(line: 27, column: 2, scope: !2594)
!2601 = distinct !DISubprogram(name: "runtime.initHeap", linkageName: "runtime.initHeap", scope: !1411, file: !1411, line: 49, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!2602 = !DILocation(line: 51, column: 2, scope: !2601)
!2603 = distinct !DISubprogram(name: "runtime.main", linkageName: "main", scope: !37, file: !37, line: 80, type: !2604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2606)
!2604 = !DISubroutineType(types: !2605)
!2605 = !{!87, !84}
!2606 = !{!2607, !2608, !2609, !2610, !2611}
!2607 = !DILocalVariable(name: "argc", arg: 1, scope: !2603, file: !37, line: 80, type: !87)
!2608 = !DILocalVariable(name: "argv", arg: 2, scope: !2603, file: !37, line: 80, type: !84)
!2609 = !DILocalVariable(name: "main_argc", scope: !2603, file: !37, line: 105, type: !87)
!2610 = !DILocalVariable(name: "main_argv", scope: !2603, file: !37, line: 106, type: !84)
!2611 = !DILocalVariable(name: "stackTop", scope: !2603, file: !37, line: 75, type: !38)
!2612 = !DILocation(line: 80, column: 6, scope: !2603)
!2613 = !DILocation(line: 0, scope: !2603)
!2614 = !DILocation(line: 83, column: 15, scope: !2603)
!2615 = !DILocation(line: 87, column: 14, scope: !2603)
!2616 = !DILocation(line: 87, column: 2, scope: !2603)
!2617 = !DILocation(line: 88, column: 14, scope: !2603)
!2618 = !DILocation(line: 88, column: 2, scope: !2603)
!2619 = !DILocation(line: 92, column: 31, scope: !2603)
!2620 = !DILocation(line: 97, column: 35, scope: !2603)
!2621 = !DILocation(line: 97, column: 2, scope: !2603)
!2622 = !DILocation(line: 98, column: 9, scope: !2603)
!2623 = !DILocation(line: 101, column: 2, scope: !2603)
!2624 = distinct !DISubprogram(name: "runtime.allocateHeap", linkageName: "runtime.allocateHeap", scope: !37, file: !37, line: 323, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2625)
!2625 = !{!2626, !2627, !2628, !2629, !2630}
!2626 = !DILocalVariable(name: "heapMaxSize", scope: !2624, file: !37, line: 319, type: !38)
!2627 = !DILocalVariable(name: "addr", scope: !2624, file: !37, line: 329, type: !9)
!2628 = !DILocalVariable(name: "heapStart", scope: !2624, file: !37, line: 321, type: !38)
!2629 = !DILocalVariable(name: "heapSize", scope: !2624, file: !37, line: 318, type: !38)
!2630 = !DILocalVariable(name: "heapEnd", scope: !2624, file: !37, line: 321, type: !38)
!2631 = !DILocation(line: 327, column: 2, scope: !2624)
!2632 = !DILocation(line: 0, scope: !2624)
!2633 = !DILocation(line: 329, column: 21, scope: !2624)
!2634 = !DILocation(line: 329, column: 15, scope: !2624)
!2635 = !DILocation(line: 329, column: 3, scope: !2624)
!2636 = !DILocation(line: 330, column: 6, scope: !2624)
!2637 = !DILocation(line: 330, column: 11, scope: !2624)
!2638 = !DILocation(line: 335, column: 4, scope: !2624)
!2639 = !DILocation(line: 336, column: 7, scope: !2624)
!2640 = !DILocation(line: 336, column: 19, scope: !2624)
!2641 = !DILocation(line: 337, column: 17, scope: !2624)
!2642 = !DILocation(line: 341, column: 23, scope: !2624)
!2643 = !DILocation(line: 341, column: 22, scope: !2624)
!2644 = !DILocation(line: 341, column: 3, scope: !2624)
!2645 = !DILocation(line: 342, column: 13, scope: !2624)
!2646 = !DILocation(line: 342, column: 25, scope: !2624)
!2647 = !DILocation(line: 342, column: 23, scope: !2624)
!2648 = !DILocation(line: 342, column: 3, scope: !2624)
!2649 = !DILocation(line: 345, column: 2, scope: !2624)
!2650 = distinct !DISubprogram(name: "runtime.runMain", linkageName: "runtime.runMain", scope: !37, file: !37, line: 135, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328)
!2651 = !DILocation(line: 136, column: 5, scope: !2650)
!2652 = !DILocation(line: 137, column: 2, scope: !2650)
!2653 = distinct !DISubprogram(name: "runtime.run", linkageName: "runtime.run", scope: !171, file: !171, line: 23, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2654)
!2654 = !{!2655}
!2655 = !DILocalVariable(name: "mainExited", scope: !2653, file: !171, line: 16, type: !21)
!2656 = !DILocation(line: 24, column: 10, scope: !2653)
!2657 = !DILocation(line: 25, column: 10, scope: !2653)
!2658 = !DILocation(line: 26, column: 9, scope: !2653)
!2659 = !DILocation(line: 27, column: 10, scope: !2653)
!2660 = !DILocation(line: 28, column: 2, scope: !2653)
!2661 = !DILocation(line: 29, column: 2, scope: !2653)
!2662 = distinct !DISubprogram(name: "runtime.initAll", linkageName: "runtime.initAll", scope: !1401, file: !1401, line: 24, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1857)
!2663 = !DILocation(line: 24, scope: !2662)
!2664 = distinct !DISubprogram(name: "runtime.tinygo_sigpanic", linkageName: "tinygo_sigpanic", scope: !37, file: !37, line: 150, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2665)
!2665 = !{!2666, !2667}
!2666 = !DILocalVariable(name: "tinygo_caught_signal", scope: !2664, file: !37, line: 143, type: !87)
!2667 = !DILocalVariable(name: "sig", scope: !2664, file: !37, line: 151, type: !87)
!2668 = !DILocation(line: 151, column: 9, scope: !2664)
!2669 = !DILocation(line: 151, column: 2, scope: !2664)
!2670 = !DILocation(line: 152, column: 9, scope: !2664)
!2671 = !DILocation(line: 153, column: 7, scope: !2664)
!2672 = !DILocation(line: 0, scope: !2664)
!2673 = !DILocation(line: 154, column: 15, scope: !2664)
!2674 = !DILocation(line: 160, column: 2, scope: !2664)
!2675 = !DILocation(line: 153, column: 20, scope: !2664)
!2676 = !DILocation(line: 155, column: 7, scope: !2664)
!2677 = !DILocation(line: 156, column: 15, scope: !2664)
!2678 = !DILocation(line: 158, column: 15, scope: !2664)
!2679 = distinct !DISubprogram(name: "runtime.tinygo_handle_fatal_signal", linkageName: "tinygo_handle_fatal_signal", scope: !37, file: !37, line: 168, type: !2680, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2682)
!2680 = !DISubroutineType(types: !2681)
!2681 = !{!87, !38}
!2682 = !{!2683, !2684}
!2683 = !DILocalVariable(name: "sig", arg: 1, scope: !2679, file: !37, line: 168, type: !87)
!2684 = !DILocalVariable(name: "addr", arg: 2, scope: !2679, file: !37, line: 168, type: !38)
!2685 = !DILocation(line: 168, column: 6, scope: !2679)
!2686 = !DILocation(line: 0, scope: !2679)
!2687 = !DILocation(line: 170, column: 7, scope: !2679)
!2688 = !DILocation(line: 174, column: 5, scope: !2679)
!2689 = !DILocation(line: 174, column: 10, scope: !2679)
!2690 = !DILocation(line: 175, column: 14, scope: !2679)
!2691 = !DILocation(line: 176, column: 12, scope: !2679)
!2692 = !DILocation(line: 176, column: 11, scope: !2679)
!2693 = !DILocation(line: 180, column: 13, scope: !2679)
!2694 = !DILocation(line: 181, column: 9, scope: !2679)
!2695 = !DILocation(line: 182, column: 7, scope: !2679)
!2696 = !DILocation(line: 183, column: 10, scope: !2679)
!2697 = !DILocation(line: 200, column: 8, scope: !2679)
!2698 = !DILocation(line: 200, column: 7, scope: !2679)
!2699 = !DILocation(line: 201, column: 2, scope: !2679)
!2700 = !DILocation(line: 184, column: 7, scope: !2679)
!2701 = !DILocation(line: 185, column: 10, scope: !2679)
!2702 = !DILocation(line: 186, column: 7, scope: !2679)
!2703 = !DILocation(line: 187, column: 10, scope: !2679)
!2704 = !DILocation(line: 189, column: 11, scope: !2679)
!2705 = !DILocation(line: 189, column: 10, scope: !2679)
!2706 = !DILocation(line: 178, column: 14, scope: !2679)
!2707 = distinct !DISubprogram(name: "runtime.tinygo_signal_handler", linkageName: "tinygo_signal_handler", scope: !37, file: !37, line: 464, type: !2167, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1328, retainedNodes: !2708)
!2708 = !{!2709}
!2709 = !DILocalVariable(name: "s", arg: 1, scope: !2707, file: !37, line: 464, type: !87)
!2710 = !DILocation(line: 464, column: 6, scope: !2707)
!2711 = !DILocation(line: 465, column: 41, scope: !2707)
!2712 = !DILocation(line: 465, column: 31, scope: !2707)
!2713 = !DILocation(line: 465, column: 20, scope: !2707)
!2714 = !DILocation(line: 469, column: 21, scope: !2707)
!2715 = !DILocation(line: 469, column: 25, scope: !2707)
!2716 = !DILocation(line: 0, scope: !2707)
!2717 = !DILocation(line: 473, column: 22, scope: !2707)
!2718 = !DILocation(line: 475, column: 2, scope: !2707)
!2719 = distinct !DISubprogram(name: "main.handle_connect", linkageName: "handle_connect", scope: !174, file: !174, line: 62, type: !2595, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1855, retainedNodes: !2720)
!2720 = !{!2721, !2722, !2730, !2731}
!2721 = !DILocalVariable(name: "ctx", arg: 1, scope: !2719, file: !174, line: 62, type: !9)
!2722 = !DILocalVariable(name: "args", scope: !2719, file: !174, line: 63, type: !2723)
!2723 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2724, size: 64, align: 64, dwarfAddressSpace: 0)
!2724 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.tpConnectArgs", baseType: !2725)
!2725 = !DICompositeType(tag: DW_TAG_structure_type, size: 256, align: 64, elements: !2726)
!2726 = !{!2727, !2729}
!2727 = !DIDerivedType(tag: DW_TAG_member, name: "_", baseType: !2728, size: 192, align: 8)
!2728 = !DICompositeType(tag: DW_TAG_array_type, baseType: !200, size: 192, align: 8, elements: !80)
!2729 = !DIDerivedType(tag: DW_TAG_member, name: "Uservaddr", baseType: !11, size: 64, align: 64, offset: 192)
!2730 = !DILocalVariable(name: "pid", scope: !2719, file: !174, line: 76, type: !32)
!2731 = !DILocalVariable(name: "ev", scope: !2719, file: !174, line: 77, type: !2732)
!2732 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.connectEvent", baseType: !2733)
!2733 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 32, elements: !2734)
!2734 = !{!2735, !2736, !2737, !2738, !2739, !2740}
!2735 = !DIDerivedType(tag: DW_TAG_member, name: "PID", baseType: !32, size: 32, align: 32)
!2736 = !DIDerivedType(tag: DW_TAG_member, name: "DstAddrBE", baseType: !32, size: 32, align: 32, offset: 32)
!2737 = !DIDerivedType(tag: DW_TAG_member, name: "DstPortBE", baseType: !52, size: 16, align: 16, offset: 64)
!2738 = !DIDerivedType(tag: DW_TAG_member, name: "Proto", baseType: !19, size: 8, align: 8, offset: 80)
!2739 = !DIDerivedType(tag: DW_TAG_member, name: "_", baseType: !19, size: 8, align: 8, offset: 88)
!2740 = !DIDerivedType(tag: DW_TAG_member, name: "Comm", baseType: !2741, size: 32, align: 8, offset: 96)
!2741 = !DICompositeType(tag: DW_TAG_array_type, baseType: !200, size: 32, align: 8, elements: !75)
!2742 = !DILocation(line: 62, column: 6, scope: !2719)
!2743 = !DILocation(line: 63, column: 27, scope: !2719)
!2744 = !DILocation(line: 63, column: 2, scope: !2719)
!2745 = !DILocation(line: 64, column: 5, scope: !2719)
!2746 = !DILocation(line: 64, column: 10, scope: !2719)
!2747 = !DILocation(line: 0, scope: !2719)
!2748 = !DILocation(line: 65, column: 3, scope: !2719)
!2749 = !DILocation(line: 64, column: 20, scope: !2719)
!2750 = !DILocation(line: 64, column: 25, scope: !2719)
!2751 = !DILocation(line: 64, column: 35, scope: !2719)
!2752 = !DILocation(line: 68, column: 6, scope: !2719)
!2753 = !DILocation(line: 69, column: 93, scope: !2719)
!2754 = !DILocation(line: 69, column: 98, scope: !2719)
!2755 = !DILocation(line: 69, column: 84, scope: !2719)
!2756 = !DILocation(line: 69, column: 21, scope: !2719)
!2757 = !DILocation(line: 69, column: 111, scope: !2719)
!2758 = !DILocation(line: 70, column: 3, scope: !2719)
!2759 = !DILocation(line: 72, column: 8, scope: !2719)
!2760 = !DILocation(line: 72, column: 15, scope: !2719)
!2761 = !DILocation(line: 73, column: 3, scope: !2719)
!2762 = !DILocation(line: 76, column: 36, scope: !2719)
!2763 = !DILocation(line: 76, column: 39, scope: !2719)
!2764 = !DILocation(line: 76, column: 15, scope: !2719)
!2765 = !DILocation(line: 76, column: 2, scope: !2719)
!2766 = !DILocation(line: 77, column: 2, scope: !2719)
!2767 = !DILocation(line: 78, column: 6, scope: !2719)
!2768 = !DILocation(line: 78, column: 14, scope: !2719)
!2769 = !DILocation(line: 79, column: 12, scope: !2719)
!2770 = !DILocation(line: 79, column: 17, scope: !2719)
!2771 = !DILocation(line: 80, column: 12, scope: !2719)
!2772 = !DILocation(line: 80, column: 17, scope: !2719)
!2773 = !DILocation(line: 81, column: 8, scope: !2719)
!2774 = !DILocation(line: 82, column: 7, scope: !2719)
!2775 = !DILocation(line: 82, column: 21, scope: !2719)
!2776 = !DILocation(line: 82, column: 22, scope: !2719)
!2777 = !DILocation(line: 82, column: 27, scope: !2719)
!2778 = !DILocation(line: 82, column: 32, scope: !2719)
!2779 = !DILocation(line: 82, column: 37, scope: !2719)
!2780 = !DILocation(line: 77, column: 20, scope: !2719)
!2781 = !DILocation(line: 85, column: 22, scope: !2719)
!2782 = !DILocation(line: 86, column: 2, scope: !2719)
!2783 = distinct !DISubprogram(name: "main.main", linkageName: "main.main", scope: !174, file: !174, line: 89, type: !1914, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1855)
!2784 = !DILocation(line: 89, column: 15, scope: !2783)

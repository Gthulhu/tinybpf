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
%main.bpfCoreTaskStruct = type { i32, i32, ptr }
%main.event = type { i32, i32, i32, i64, [16 x i8], [127 x i8], i1 }
%"internal/task.pseudoAtomic[uint32]" = type { i32 }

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
@main.execStart = internal global %main.bpfMapDef { i32 1, i32 4, i32 8, i32 8192, i32 0 }, align 4, !dbg !172
@main.rb = internal global %main.bpfMapDef { i32 27, i32 0, i32 0, i32 262144, i32 0 }, align 4, !dbg !183
@main.minDurationNs = internal global i64 0, align 8, !dbg !185
@"reflect/types.type:named:runtime.plainError" = internal constant { i8, i16, ptr, ptr, ptr, [19 x i8] } { i8 113, i16 2, ptr @"reflect/types.type:pointer:named:runtime.plainError", ptr @"reflect/types.type:basic:string", ptr @"reflect/types.type.pkgpath:runtime", [19 x i8] c"runtime.plainError\00" }, align 8
@"reflect/types.type:pointer:named:runtime.plainError" = internal constant { i8, i16, ptr } { i8 -43, i16 2, ptr @"reflect/types.type:named:runtime.plainError" }, align 8

; Function Attrs: nounwind
define internal i32 @"sync/atomic.SwapUint32"(ptr captures(none) dereferenceable_or_null(4) %addr, i32 %new, ptr %context) unnamed_addr #0 !dbg !1866 {
entry:
    #dbg_value(ptr %addr, !1872, !DIExpression(), !1874)
    #dbg_value(i32 %new, !1873, !DIExpression(), !1874)
  %0 = atomicrmw xchg ptr %addr, i32 %new syncscope("singlethread") seq_cst, align 4, !dbg !1874
  ret i32 %0, !dbg !1874
}

; Function Attrs: nounwind
define internal i32 @"sync/atomic.OrUint32"(ptr captures(none) dereferenceable_or_null(4) %addr, i32 %mask, ptr %context) unnamed_addr #0 !dbg !1875 {
entry:
    #dbg_value(ptr %addr, !1877, !DIExpression(), !1879)
    #dbg_value(i32 %mask, !1878, !DIExpression(), !1879)
  %0 = atomicrmw or ptr %addr, i32 %mask syncscope("singlethread") seq_cst, align 4, !dbg !1879
  ret i32 %0, !dbg !1879
}

; Function Attrs: nounwind
define internal i32 @"(*sync/atomic.Uint32).Or"(ptr dereferenceable_or_null(4) %x, i32 %mask, ptr %context) #0 !dbg !1880 {
entry:
    #dbg_value(ptr %x, !1886, !DIExpression(), !1888)
    #dbg_value(i32 %mask, !1887, !DIExpression(), !1888)
    #dbg_value(ptr %x, !1886, !DIExpression(), !1889)
  %0 = icmp eq ptr %x, null, !dbg !1890
  br i1 %0, label %gep.throw, label %gep.next, !dbg !1890

gep.next:                                         ; preds = %entry
  %1 = getelementptr inbounds %"sync/atomic.Bool", ptr %x, i32 0, i32 1, !dbg !1890
    #dbg_value(i32 %mask, !1887, !DIExpression(), !1891)
  %2 = call i32 @"sync/atomic.OrUint32"(ptr %1, i32 %mask, ptr undef), !dbg !1892
  ret i32 %2, !dbg !1893

gep.throw:                                        ; preds = %entry
  call void @runtime.nilPanic(ptr undef), !dbg !1890
  unreachable, !dbg !1890
}

; Function Attrs: nounwind
define internal i32 @"(*sync/atomic.Uint32).Swap"(ptr dereferenceable_or_null(4) %x, i32 %new, ptr %context) #0 !dbg !1894 {
entry:
    #dbg_value(ptr %x, !1896, !DIExpression(), !1898)
    #dbg_value(i32 %new, !1897, !DIExpression(), !1898)
    #dbg_value(ptr %x, !1896, !DIExpression(), !1899)
  %0 = icmp eq ptr %x, null, !dbg !1900
  br i1 %0, label %gep.throw, label %gep.next, !dbg !1900

gep.next:                                         ; preds = %entry
  %1 = getelementptr inbounds %"sync/atomic.Bool", ptr %x, i32 0, i32 1, !dbg !1900
    #dbg_value(i32 %new, !1897, !DIExpression(), !1901)
  %2 = call i32 @"sync/atomic.SwapUint32"(ptr %1, i32 %new, ptr undef), !dbg !1902
  ret i32 %2, !dbg !1903

gep.throw:                                        ; preds = %entry
  call void @runtime.nilPanic(ptr undef), !dbg !1900
  unreachable, !dbg !1900
}

; Function Attrs: allockind("alloc,zeroed") allocsize(0)
declare noalias nonnull ptr @runtime.alloc(i64, ptr, ptr) #1

; Function Attrs: nounwind
define internal void @"(*internal/futex.Futex).WakeAll"(ptr dereferenceable_or_null(4) %f, ptr %context) #0 !dbg !1904 {
entry:
    #dbg_value(ptr %f, !1910, !DIExpression(), !1911)
    #dbg_value(ptr %f, !1910, !DIExpression(), !1912)
  %0 = icmp eq ptr %f, null, !dbg !1913
  br i1 %0, label %gep.throw, label %gep.next, !dbg !1913

gep.next:                                         ; preds = %entry
  %1 = getelementptr inbounds %"internal/futex.Futex", ptr %f, i32 0, i32 0, !dbg !1913
  call void @tinygo_futex_wake_all(ptr %1), !dbg !1914
  ret void, !dbg !1915

gep.throw:                                        ; preds = %entry
  call void @runtime.nilPanic(ptr undef), !dbg !1913
  unreachable, !dbg !1913
}

declare void @tinygo_futex_wake_all(ptr captures(none) dereferenceable_or_null(4)) #2

; Function Attrs: nounwind
define internal i1 @"runtime/interrupt.In"(ptr %context) #0 !dbg !1916 {
entry:
  ret i1 false, !dbg !1919
}

; Function Attrs: nounwind
define internal ptr @"internal/task.Current"(ptr %context) #0 !dbg !1920 {
entry:
  ret ptr @"internal/task.mainTask", !dbg !1921
}

; Function Attrs: nounwind
define internal void @runtime.initRand(ptr %context) unnamed_addr #0 !dbg !1922 {
entry:
  %0 = call { i64, i1 } @runtime.hardwareRand(ptr undef), !dbg !1927
  %1 = extractvalue { i64, i1 } %0, 0, !dbg !1927
    #dbg_value(i64 %1, !1924, !DIExpression(), !1928)
  %2 = extractvalue { i64, i1 } %0, 1, !dbg !1927
    #dbg_value(i64 %1, !1924, !DIExpression(), !1929)
  %3 = or i64 %1, 1, !dbg !1930
  store i64 %3, ptr @runtime.xorshift64State, align 8, !dbg !1931
    #dbg_value(i64 %3, !1925, !DIExpression(), !1931)
  %4 = load i64, ptr @runtime.xorshift64State, align 8, !dbg !1932
    #dbg_value(i64 %4, !1925, !DIExpression(), !1932)
  %5 = trunc i64 %4 to i32, !dbg !1933
  store i32 %5, ptr @runtime.xorshift32State, align 4, !dbg !1934
    #dbg_value(i32 %5, !1926, !DIExpression(), !1934)
  ret void, !dbg !1935
}

; Function Attrs: nounwind
define internal { i64, i1 } @runtime.hardwareRand(ptr %context) unnamed_addr #0 !dbg !1936 {
entry:
  %0 = call i32 @arc4random(), !dbg !1939
  %1 = zext i32 %0 to i64, !dbg !1940
  %2 = or i64 0, %1, !dbg !1941
    #dbg_value(i64 %2, !1938, !DIExpression(), !1941)
  %3 = call i32 @arc4random(), !dbg !1942
  %4 = zext i32 %3 to i64, !dbg !1943
  %5 = shl i64 %4, 32, !dbg !1944
  %shift.result = select i1 false, i64 0, i64 %5, !dbg !1944
  %6 = or i64 %2, %shift.result, !dbg !1945
    #dbg_value(i64 %6, !1938, !DIExpression(), !1945)
    #dbg_value(i64 %6, !1938, !DIExpression(), !1946)
  %7 = insertvalue { i64, i1 } zeroinitializer, i64 %6, 0, !dbg !1947
  %8 = insertvalue { i64, i1 } %7, i1 true, 1, !dbg !1947
  ret { i64, i1 } %8, !dbg !1947
}

declare i32 @arc4random() #2

; Function Attrs: nounwind
define internal i64 @runtime.getCurrentStackPointer(ptr %context) unnamed_addr #0 !dbg !1948 {
entry:
  %0 = call ptr @runtime.stacksave(ptr undef), !dbg !1950
  %1 = ptrtoint ptr %0 to i64, !dbg !1951
  ret i64 %1, !dbg !1952
}

; Function Attrs: nounwind
define internal ptr @runtime.stacksave(ptr %context) unnamed_addr #0 !dbg !1953 {
entry:
  %0 = call ptr @llvm.stacksave.p0(), !dbg !1954
  ret ptr %0, !dbg !1954
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare ptr @llvm.stacksave.p0() #3

; Function Attrs: nounwind
define internal void @runtime.nilPanic(ptr %context) #0 !dbg !1955 {
entry:
  %0 = call ptr @llvm.returnaddress(i32 0), !dbg !1956
  call void @runtime.runtimePanicAt(ptr %0, ptr @"reflect/types.type:named:runtime.plainError", ptr @"runtime$pack.46", ptr undef), !dbg !1957
  ret void, !dbg !1958
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.returnaddress(i32 immarg) #4

; Function Attrs: nounwind
define internal void @runtime.runtimePanicAt(ptr %addr, ptr %err.typecode, ptr %err.value, ptr %context) unnamed_addr #0 !dbg !1959 {
entry:
    #dbg_value(ptr %addr, !1964, !DIExpression(), !1966)
  %0 = insertvalue %runtime._interface zeroinitializer, ptr %err.typecode, 0, !dbg !1966
  %1 = insertvalue %runtime._interface %0, ptr %err.value, 1, !dbg !1966
    #dbg_value(ptr %err.typecode, !1965, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1966)
    #dbg_value(ptr %err.value, !1965, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1966)
  call void @runtime.clearPanicReplay(ptr undef), !dbg !1967
  br i1 true, label %if.then, label %if.done, !dbg !1968

if.then:                                          ; preds = %entry
  call void @llvm.trap(), !dbg !1969
  br label %if.done, !dbg !1968

if.done:                                          ; preds = %if.then, %entry
    #dbg_value(%runtime._interface %1, !1965, !DIExpression(), !1970)
  %2 = extractvalue %runtime._interface %1, 0, !dbg !1971
  %3 = extractvalue %runtime._interface %1, 1, !dbg !1971
  %4 = call i1 @runtime.startPanicUnwind(ptr %2, ptr %3, i8 1, ptr undef), !dbg !1971
  br i1 %4, label %if.then1, label %if.done2, !dbg !1968

if.then1:                                         ; preds = %if.done
  ret void, !dbg !1972

if.done2:                                         ; preds = %if.done
  call void @runtime.printstring(ptr @"runtime$string.40", i64 7, ptr undef), !dbg !1973
    #dbg_value(%runtime._interface %1, !1965, !DIExpression(), !1974)
  %invoke.func.typecode = extractvalue %runtime._interface %1, 0, !dbg !1975
  %invoke.func.value = extractvalue %runtime._interface %1, 1, !dbg !1975
  %5 = call %runtime._string @"interface:{Error:func:{}{basic:string},RuntimeError:func:{}{}}.Error$invoke"(ptr %invoke.func.value, ptr %invoke.func.typecode, ptr undef), !dbg !1975
  %6 = extractvalue %runtime._string %5, 0, !dbg !1976
  %7 = extractvalue %runtime._string %5, 1, !dbg !1976
  call void @runtime.printstring(ptr %6, i64 %7, ptr undef), !dbg !1976
  br i1 true, label %if.then3, label %if.done4, !dbg !1968

if.then3:                                         ; preds = %if.done2
  call void @runtime.printstring(ptr @"runtime$string.41", i64 4, ptr undef), !dbg !1977
    #dbg_value(ptr %addr, !1964, !DIExpression(), !1978)
  %8 = ptrtoint ptr %addr to i64, !dbg !1979
  %9 = sub i64 %8, 4, !dbg !1980
  call void @runtime.printptr(i64 %9, ptr undef), !dbg !1981
  br label %if.done4, !dbg !1968

if.done4:                                         ; preds = %if.then3, %if.done2
  call void @runtime.printnl(ptr undef), !dbg !1982
  call void @abort(), !dbg !1983
  ret void, !dbg !1984
}

; Function Attrs: nounwind
define internal void @runtime.clearPanicReplay(ptr %context) unnamed_addr #0 !dbg !1985 {
entry:
  ret void, !dbg !1987
}

; Function Attrs: cold noreturn nounwind memory(inaccessiblemem: write)
declare void @llvm.trap() #5

; Function Attrs: nounwind
define internal i1 @runtime.startPanicUnwind(ptr %message.typecode, ptr %message.value, i8 %state, ptr %context) unnamed_addr #0 !dbg !1988 {
entry:
  %0 = insertvalue %runtime._interface zeroinitializer, ptr %message.typecode, 0, !dbg !2009
  %1 = insertvalue %runtime._interface %0, ptr %message.value, 1, !dbg !2009
    #dbg_value(ptr %message.typecode, !1993, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2009)
    #dbg_value(ptr %message.value, !1993, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2009)
    #dbg_value(i8 %state, !1994, !DIExpression(), !2009)
  br i1 true, label %cond.false, label %if.then4, !dbg !2010

cond.false:                                       ; preds = %entry
  %2 = call i1 @"runtime/interrupt.In"(ptr undef), !dbg !2011
  br i1 %2, label %if.then4, label %if.done, !dbg !2010

if.done:                                          ; preds = %cond.false
  %3 = call ptr @runtime.currentDeferFrame(ptr undef), !dbg !2012
    #dbg_value(ptr %3, !1995, !DIExpression(), !2013)
    #dbg_value(ptr %3, !1995, !DIExpression(), !2014)
  %4 = icmp eq ptr %3, null, !dbg !2015
  br i1 %4, label %if.then, label %if.done1, !dbg !2010

if.then:                                          ; preds = %if.done
  ret i1 false, !dbg !2016

if.done1:                                         ; preds = %if.done
    #dbg_value(i8 %state, !1994, !DIExpression(), !2017)
  %5 = and i8 %state, 1, !dbg !2018
  %6 = icmp ne i8 %5, 0, !dbg !2019
  br i1 %6, label %if.then2, label %if.done3, !dbg !2010

if.then2:                                         ; preds = %if.done1
    #dbg_value(ptr %3, !1995, !DIExpression(), !2020)
  %7 = icmp eq ptr %3, null, !dbg !2021
  br i1 %7, label %gep.throw, label %gep.next, !dbg !2021

gep.next:                                         ; preds = %if.then2
  %8 = getelementptr inbounds %runtime.deferFrame, ptr %3, i32 0, i32 4, !dbg !2021
  %9 = icmp eq ptr %8, null, !dbg !2021
  br i1 %9, label %gep.throw, label %deref.next, !dbg !2021

deref.next:                                       ; preds = %gep.next
  %10 = load i8, ptr %8, align 1, !dbg !2021
  %11 = and i8 %10, 2, !dbg !2022
  %12 = or i8 %state, %11, !dbg !2023
    #dbg_value(i8 %12, !1994, !DIExpression(), !2023)
  br label %if.done3, !dbg !2010

if.done3:                                         ; preds = %deref.next, %if.done1
  %13 = phi i8 [ %state, %if.done1 ], [ %12, %deref.next ], !dbg !2024
    #dbg_value(ptr %3, !1995, !DIExpression(), !2025)
    #dbg_value(%runtime._interface %1, !1993, !DIExpression(), !2026)
  %14 = icmp eq ptr %3, null, !dbg !2027
  br i1 %14, label %gep.throw, label %gep.next5, !dbg !2027

gep.next5:                                        ; preds = %if.done3
  %15 = getelementptr inbounds %runtime.deferFrame, ptr %3, i32 0, i32 5, !dbg !2027
  %16 = icmp eq ptr %15, null, !dbg !2027
  br i1 %16, label %gep.throw, label %store.next, !dbg !2027

store.next:                                       ; preds = %gep.next5
  store %runtime._interface %1, ptr %15, align 8, !dbg !2027
    #dbg_value(%runtime._interface %1, !2007, !DIExpression(), !2027)
    #dbg_value(ptr %3, !1995, !DIExpression(), !2028)
    #dbg_value(i8 %13, !1994, !DIExpression(), !2029)
  %17 = icmp eq ptr %3, null, !dbg !2030
  br i1 %17, label %gep.throw, label %gep.next6, !dbg !2030

gep.next6:                                        ; preds = %store.next
  %18 = getelementptr inbounds %runtime.deferFrame, ptr %3, i32 0, i32 4, !dbg !2030
  %19 = icmp eq ptr %18, null, !dbg !2030
  br i1 %19, label %gep.throw, label %store.next7, !dbg !2030

store.next7:                                      ; preds = %gep.next6
  store i8 %13, ptr %18, align 1, !dbg !2030
    #dbg_value(i8 %13, !2008, !DIExpression(), !2030)
    #dbg_value(ptr %3, !1995, !DIExpression(), !2031)
  %20 = call i1 @runtime.startUnwind(ptr %3, ptr undef), !dbg !2032
  ret i1 %20, !dbg !2033

if.then4:                                         ; preds = %cond.false, %entry
  ret i1 false, !dbg !2034

gep.throw:                                        ; preds = %gep.next6, %store.next, %gep.next5, %if.done3, %gep.next, %if.then2
  call void @runtime.nilPanic(ptr undef), !dbg !2021
  unreachable, !dbg !2021
}

; Function Attrs: nounwind
define internal void @runtime.printstring(ptr readonly %s.data, i64 %s.len, ptr %context) unnamed_addr #0 !dbg !2035 {
entry:
  %0 = insertvalue %runtime._string zeroinitializer, ptr %s.data, 0, !dbg !2041
  %1 = insertvalue %runtime._string %0, i64 %s.len, 1, !dbg !2041
    #dbg_value(ptr %s.data, !2039, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2041)
    #dbg_value(i64 %s.len, !2039, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2041)
    #dbg_value(i64 0, !2040, !DIExpression(), !2042)
  br label %for.loop, !dbg !2043

for.loop:                                         ; preds = %for.body, %entry
  %2 = phi i64 [ 0, %entry ], [ %7, %for.body ], !dbg !2042
    #dbg_value(i64 %2, !2040, !DIExpression(), !2044)
    #dbg_value(%runtime._string %1, !2039, !DIExpression(), !2045)
  %len = extractvalue %runtime._string %1, 1, !dbg !2046
  %3 = icmp slt i64 %2, %len, !dbg !2047
  br i1 %3, label %for.body, label %for.done, !dbg !2043

for.body:                                         ; preds = %for.loop
    #dbg_value(i64 %2, !2040, !DIExpression(), !2048)
    #dbg_value(%runtime._string %1, !2039, !DIExpression(), !2049)
  %len1 = extractvalue %runtime._string %1, 1, !dbg !2050
  %4 = extractvalue %runtime._string %1, 0, !dbg !2050
  %5 = getelementptr inbounds i8, ptr %4, i64 %2, !dbg !2050
  %6 = load i8, ptr %5, align 1, !dbg !2050
  call void @runtime.putchar(i8 %6, ptr undef), !dbg !2051
  %7 = add i64 %2, 1, !dbg !2052
    #dbg_value(i64 %7, !2040, !DIExpression(), !2052)
  br label %for.loop, !dbg !2043

for.done:                                         ; preds = %for.loop
  ret void, !dbg !2053
}

define internal %runtime._string @"interface:{Error:func:{}{basic:string},RuntimeError:func:{}{}}.Error$invoke"(ptr %0, ptr %actualType, ptr %context) unnamed_addr #6 !dbg !2054 {
entry:
  %"pointer:named:runtime.plainError.icmp" = icmp eq ptr %actualType, @"reflect/types.type:pointer:named:runtime.plainError", !dbg !2056
  br i1 %"pointer:named:runtime.plainError.icmp", label %"pointer:named:runtime.plainError", label %"pointer:named:runtime.plainError.next", !dbg !2056

"pointer:named:runtime.plainError":               ; preds = %entry
  %1 = call %runtime._string @"(*runtime.plainError).Error"(ptr %0, ptr undef), !dbg !2056
  ret %runtime._string %1, !dbg !2056

"pointer:named:runtime.plainError.next":          ; preds = %entry
  %"named:runtime.plainError.icmp" = icmp eq ptr %actualType, @"reflect/types.type:named:runtime.plainError", !dbg !2056
  br i1 %"named:runtime.plainError.icmp", label %"named:runtime.plainError", label %"named:runtime.plainError.next", !dbg !2056

"named:runtime.plainError":                       ; preds = %"pointer:named:runtime.plainError.next"
  %2 = call %runtime._string @"(runtime.plainError).Error$invoke"(ptr %0, ptr undef), !dbg !2056
  ret %runtime._string %2, !dbg !2056

"named:runtime.plainError.next":                  ; preds = %"pointer:named:runtime.plainError.next"
  call void @runtime.nilPanic(ptr undef), !dbg !2056
  unreachable, !dbg !2056
}

; Function Attrs: nounwind
define internal void @runtime.printptr(i64 %ptr, ptr %context) unnamed_addr #0 !dbg !2057 {
entry:
    #dbg_value(i64 %ptr, !2061, !DIExpression(), !2064)
    #dbg_value(i64 %ptr, !2061, !DIExpression(), !2065)
  %0 = icmp eq i64 %ptr, 0, !dbg !2066
  br i1 %0, label %if.then, label %if.done, !dbg !2067

if.then:                                          ; preds = %entry
  call void @runtime.printstring(ptr @"runtime$string.83", i64 3, ptr undef), !dbg !2068
  ret void, !dbg !2069

if.done:                                          ; preds = %entry
  call void @runtime.putchar(i8 48, ptr undef), !dbg !2070
  call void @runtime.putchar(i8 120, ptr undef), !dbg !2071
    #dbg_value(i64 0, !2062, !DIExpression(), !2072)
  br label %for.loop, !dbg !2067

for.loop:                                         ; preds = %if.done2, %if.done
  %1 = phi i64 [ %ptr, %if.done ], [ %shift.result3, %if.done2 ], !dbg !2073
  %2 = phi i64 [ 0, %if.done ], [ %9, %if.done2 ], !dbg !2072
    #dbg_value(i64 %2, !2062, !DIExpression(), !2074)
  %3 = icmp slt i64 %2, 16, !dbg !2075
  br i1 %3, label %for.body, label %for.done, !dbg !2067

for.body:                                         ; preds = %for.loop
    #dbg_value(i64 %1, !2061, !DIExpression(), !2076)
  %4 = lshr i64 %1, 60, !dbg !2077
  %shift.result = select i1 false, i64 0, i64 %4, !dbg !2077
  %5 = trunc i64 %shift.result to i8, !dbg !2078
    #dbg_value(i8 %5, !2063, !DIExpression(), !2079)
    #dbg_value(i8 %5, !2063, !DIExpression(), !2080)
  %6 = icmp ult i8 %5, 10, !dbg !2081
  br i1 %6, label %if.then1, label %if.else, !dbg !2067

if.then1:                                         ; preds = %for.body
    #dbg_value(i8 %5, !2063, !DIExpression(), !2082)
  %7 = add i8 %5, 48, !dbg !2083
  call void @runtime.putchar(i8 %7, ptr undef), !dbg !2084
  br label %if.done2, !dbg !2067

if.done2:                                         ; preds = %if.else, %if.then1
  %8 = shl i64 %1, 4, !dbg !2085
  %shift.result3 = select i1 false, i64 0, i64 %8, !dbg !2085
    #dbg_value(i64 %shift.result3, !2061, !DIExpression(), !2085)
  %9 = add i64 %2, 1, !dbg !2086
    #dbg_value(i64 %9, !2062, !DIExpression(), !2086)
  br label %for.loop, !dbg !2067

if.else:                                          ; preds = %for.body
    #dbg_value(i8 %5, !2063, !DIExpression(), !2087)
  %10 = sub i8 %5, 10, !dbg !2088
  %11 = add i8 %10, 97, !dbg !2089
  call void @runtime.putchar(i8 %11, ptr undef), !dbg !2090
  br label %if.done2, !dbg !2067

for.done:                                         ; preds = %for.loop
  ret void, !dbg !2091
}

; Function Attrs: nounwind
define internal void @runtime.printnl(ptr %context) unnamed_addr #0 !dbg !2092 {
entry:
  br i1 false, label %if.then, label %if.done, !dbg !2093

if.then:                                          ; preds = %entry
  call void @runtime.putchar(i8 13, ptr undef), !dbg !2094
  br label %if.done, !dbg !2093

if.done:                                          ; preds = %if.then, %entry
  call void @runtime.putchar(i8 10, ptr undef), !dbg !2095
  ret void, !dbg !2096
}

; Function Attrs: noreturn
declare void @abort() #7

; Function Attrs: nounwind
define internal void @runtime.putchar(i8 %c, ptr %context) unnamed_addr #0 !dbg !2097 {
entry:
    #dbg_value(i8 %c, !2101, !DIExpression(), !2104)
  %complit = alloca [1 x i8], align 1, !dbg !2105
  %buf = call align 1 ptr @runtime.alloc(i64 1, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2105
  store [1 x i8] zeroinitializer, ptr %complit, align 1, !dbg !2105
  %0 = getelementptr inbounds [1 x i8], ptr %complit, i32 0, i64 0, !dbg !2106
    #dbg_value(i8 %c, !2101, !DIExpression(), !2107)
  store i8 %c, ptr %0, align 1, !dbg !2107
    #dbg_value(i8 %c, !2101, !DIExpression(), !2107)
  %1 = load [1 x i8], ptr %complit, align 1, !dbg !2106
  store [1 x i8] %1, ptr %buf, align 1, !dbg !2105
    #dbg_value([1 x i8] %1, !2102, !DIExpression(), !2105)
  %2 = getelementptr inbounds [1 x i8], ptr %buf, i32 0, i64 0, !dbg !2108
  %3 = call i64 @write(i32 1, ptr %2, i64 1), !dbg !2109
  ret void, !dbg !2110
}

declare i64 @write(i32, ptr captures(none), i64) #2

; Function Attrs: inlinehint nounwind
define internal ptr @runtime.currentDeferFrame(ptr %context) unnamed_addr #8 !dbg !2111 {
entry:
  %0 = call ptr @"internal/task.Current"(ptr undef), !dbg !2114
    #dbg_value(ptr %0, !2113, !DIExpression(), !2115)
    #dbg_value(ptr %0, !2113, !DIExpression(), !2116)
  %1 = icmp eq ptr %0, null, !dbg !2117
  br i1 %1, label %if.then, label %if.done, !dbg !2118

if.then:                                          ; preds = %entry
  ret ptr null, !dbg !2119

if.done:                                          ; preds = %entry
    #dbg_value(ptr %0, !2113, !DIExpression(), !2120)
  %2 = icmp eq ptr %0, null, !dbg !2121
  br i1 %2, label %gep.throw, label %gep.next, !dbg !2121

gep.next:                                         ; preds = %if.done
  %3 = getelementptr inbounds %"internal/task.Task", ptr %0, i32 0, i32 11, !dbg !2121
  %4 = icmp eq ptr %3, null, !dbg !2121
  br i1 %4, label %gep.throw, label %deref.next, !dbg !2121

deref.next:                                       ; preds = %gep.next
  %5 = load ptr, ptr %3, align 8, !dbg !2121
  ret ptr %5, !dbg !2122

gep.throw:                                        ; preds = %gep.next, %if.done
  call void @runtime.nilPanic(ptr undef), !dbg !2121
  unreachable, !dbg !2121
}

; Function Attrs: nounwind
define internal i1 @runtime.startUnwind(ptr dereferenceable_or_null(56) %frame, ptr %context) unnamed_addr #0 !dbg !2123 {
entry:
    #dbg_value(ptr %frame, !2127, !DIExpression(), !2128)
    #dbg_value(ptr %frame, !2127, !DIExpression(), !2129)
  call void @tinygo_longjmp(ptr %frame), !dbg !2130
  ret i1 false, !dbg !2131
}

declare void @tinygo_longjmp(ptr captures(none) dereferenceable_or_null(56)) #2

; Function Attrs: nounwind
define internal %runtime._string @"(*runtime.plainError).Error"(ptr dereferenceable_or_null(16) %e, ptr %context) unnamed_addr #0 !dbg !2132 {
entry:
  %0 = icmp eq ptr %e, null, !dbg !2137
  br i1 %0, label %deref.throw, label %deref.next, !dbg !2137

deref.next:                                       ; preds = %entry
  %1 = load %runtime._string, ptr %e, align 8, !dbg !2137
  %2 = extractvalue %runtime._string %1, 0, !dbg !2137
  %3 = extractvalue %runtime._string %1, 1, !dbg !2137
  %4 = call %runtime._string @"(runtime.plainError).Error"(ptr %2, i64 %3, ptr undef), !dbg !2137
  ret %runtime._string %4, !dbg !2137

deref.throw:                                      ; preds = %entry
  call void @runtime.nilPanic(ptr undef), !dbg !2137
  unreachable, !dbg !2137
}

; Function Attrs: nounwind
define internal %runtime._string @"(runtime.plainError).Error"(ptr readonly %e.data, i64 %e.len, ptr %context) unnamed_addr #0 !dbg !2138 {
entry:
  %0 = insertvalue %runtime._string zeroinitializer, ptr %e.data, 0, !dbg !2143
  %1 = insertvalue %runtime._string %0, i64 %e.len, 1, !dbg !2143
    #dbg_value(ptr %e.data, !2142, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2143)
    #dbg_value(i64 %e.len, !2142, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2143)
    #dbg_value(%runtime._string %1, !2142, !DIExpression(), !2144)
  ret %runtime._string %1, !dbg !2145
}

; Function Attrs: nounwind
define internal %runtime._string @"(runtime.plainError).Error$invoke"(ptr %0, ptr %1) unnamed_addr #0 !dbg !2146 {
entry:
  %2 = getelementptr inbounds { %runtime._string }, ptr %0, i32 0, i32 0, !dbg !2147
  %3 = load %runtime._string, ptr %2, align 8, !dbg !2147
  %4 = extractvalue %runtime._string %3, 0, !dbg !2147
  %5 = extractvalue %runtime._string %3, 1, !dbg !2147
  %ret = call %runtime._string @"(runtime.plainError).Error"(ptr %4, i64 %5, ptr %1), !dbg !2147
  ret %runtime._string %ret, !dbg !2147
}

; Function Attrs: nounwind
define internal void @runtime.runtimeFatal(ptr readonly %msg.data, i64 %msg.len, ptr %context) #0 !dbg !2148 {
entry:
  %0 = insertvalue %runtime._string zeroinitializer, ptr %msg.data, 0, !dbg !2151
  %1 = insertvalue %runtime._string %0, i64 %msg.len, 1, !dbg !2151
    #dbg_value(ptr %msg.data, !2150, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2151)
    #dbg_value(i64 %msg.len, !2150, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2151)
  br i1 true, label %if.then, label %if.done, !dbg !2152

if.then:                                          ; preds = %entry
  call void @llvm.trap(), !dbg !2153
  br label %if.done, !dbg !2152

if.done:                                          ; preds = %if.then, %entry
  call void @runtime.printstring(ptr @"runtime$string.39", i64 13, ptr undef), !dbg !2154
    #dbg_value(%runtime._string %1, !2150, !DIExpression(), !2155)
  %2 = extractvalue %runtime._string %1, 0, !dbg !2156
  %3 = extractvalue %runtime._string %1, 1, !dbg !2156
  call void @runtime.printstring(ptr %2, i64 %3, ptr undef), !dbg !2156
  call void @runtime.printnl(ptr undef), !dbg !2157
  call void @abort(), !dbg !2158
  ret void, !dbg !2159
}

; Function Attrs: nounwind
define internal void @runtime.runtimePanic(ptr %err.typecode, ptr %err.value, ptr %context) unnamed_addr #0 !dbg !2160 {
entry:
  %0 = insertvalue %runtime._interface zeroinitializer, ptr %err.typecode, 0, !dbg !2165
  %1 = insertvalue %runtime._interface %0, ptr %err.value, 1, !dbg !2165
    #dbg_value(ptr %err.typecode, !2164, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2165)
    #dbg_value(ptr %err.value, !2164, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2165)
  %2 = call ptr @llvm.returnaddress(i32 0), !dbg !2166
    #dbg_value(%runtime._interface %1, !2164, !DIExpression(), !2167)
  %3 = extractvalue %runtime._interface %1, 0, !dbg !2168
  %4 = extractvalue %runtime._interface %1, 1, !dbg !2168
  call void @runtime.runtimePanicAt(ptr %2, ptr %3, ptr %4, ptr undef), !dbg !2168
  ret void, !dbg !2169
}

; Function Attrs: nounwind
define internal void @runtime.printint32(i32 %n, ptr %context) unnamed_addr #0 !dbg !2170 {
entry:
    #dbg_value(i32 %n, !2174, !DIExpression(), !2175)
    #dbg_value(i32 %n, !2174, !DIExpression(), !2176)
  %0 = icmp slt i32 %n, 0, !dbg !2177
  br i1 %0, label %if.then, label %if.done, !dbg !2178

if.then:                                          ; preds = %entry
  call void @runtime.putchar(i8 45, ptr undef), !dbg !2179
    #dbg_value(i32 %n, !2174, !DIExpression(), !2180)
  %1 = sub i32 0, %n, !dbg !2181
    #dbg_value(i32 %1, !2174, !DIExpression(), !2182)
  br label %if.done, !dbg !2178

if.done:                                          ; preds = %if.then, %entry
  %2 = phi i32 [ %n, %entry ], [ %1, %if.then ], !dbg !2183
    #dbg_value(i32 %2, !2174, !DIExpression(), !2184)
  call void @runtime.printuint32(i32 %2, ptr undef), !dbg !2185
  ret void, !dbg !2186
}

; Function Attrs: nounwind
define internal void @runtime.printuint64(i64 %n, ptr %context) unnamed_addr #0 !dbg !2187 {
entry:
    #dbg_value(i64 %n, !2191, !DIExpression(), !2198)
  %digits = alloca [20 x i8], align 1, !dbg !2199
  store [20 x i8] zeroinitializer, ptr %digits, align 1, !dbg !2199
  store [20 x i8] zeroinitializer, ptr %digits, align 1, !dbg !2199
    #dbg_value([20 x i8] zeroinitializer, !2192, !DIExpression(), !2199)
    #dbg_value(i64 19, !2194, !DIExpression(), !2200)
    #dbg_value(i64 19, !2195, !DIExpression(), !2201)
  br label %for.loop, !dbg !2202

for.loop:                                         ; preds = %if.done, %entry
  %0 = phi i64 [ %n, %entry ], [ %10, %if.done ], !dbg !2203
  %1 = phi i64 [ 19, %entry ], [ %9, %if.done ], !dbg !2200
  %2 = phi i64 [ 19, %entry ], [ %11, %if.done ], !dbg !2201
    #dbg_value(i64 %2, !2195, !DIExpression(), !2204)
  %3 = icmp sge i64 %2, 0, !dbg !2205
  br i1 %3, label %for.body, label %for.done, !dbg !2202

for.body:                                         ; preds = %for.loop
    #dbg_value(i64 %0, !2191, !DIExpression(), !2206)
  %4 = urem i64 %0, 10, !dbg !2207
  %5 = add i64 %4, 48, !dbg !2208
  %6 = trunc i64 %5 to i8, !dbg !2209
    #dbg_value(i8 %6, !2196, !DIExpression(), !2210)
    #dbg_value(i64 %2, !2195, !DIExpression(), !2211)
    #dbg_value(i8 %6, !2196, !DIExpression(), !2212)
  %7 = getelementptr inbounds [20 x i8], ptr %digits, i32 0, i64 %2, !dbg !2213
  store i8 %6, ptr %7, align 1, !dbg !2213
    #dbg_value(i8 %6, !2196, !DIExpression(), !2214)
  %8 = icmp ne i8 %6, 48, !dbg !2215
  br i1 %8, label %if.then, label %if.done, !dbg !2202

if.then:                                          ; preds = %for.body
    #dbg_value(i64 %2, !2195, !DIExpression(), !2216)
    #dbg_value(i64 %2, !2194, !DIExpression(), !2217)
  br label %if.done, !dbg !2202

if.done:                                          ; preds = %if.then, %for.body
  %9 = phi i64 [ %1, %for.body ], [ %2, %if.then ], !dbg !2200
  %10 = udiv i64 %0, 10, !dbg !2218
    #dbg_value(i64 %10, !2191, !DIExpression(), !2218)
  %11 = sub i64 %2, 1, !dbg !2219
    #dbg_value(i64 %11, !2195, !DIExpression(), !2219)
  br label %for.loop, !dbg !2202

for.done:                                         ; preds = %for.loop
    #dbg_value(i64 %1, !2194, !DIExpression(), !2220)
    #dbg_value(i64 %1, !2197, !DIExpression(), !2221)
  br label %for.loop1, !dbg !2202

for.loop1:                                        ; preds = %for.body2, %for.done
  %12 = phi i64 [ %1, %for.done ], [ %16, %for.body2 ], !dbg !2221
    #dbg_value(i64 %12, !2197, !DIExpression(), !2222)
  %13 = icmp slt i64 %12, 20, !dbg !2223
  br i1 %13, label %for.body2, label %for.done3, !dbg !2202

for.body2:                                        ; preds = %for.loop1
    #dbg_value(i64 %12, !2197, !DIExpression(), !2224)
  %14 = getelementptr inbounds [20 x i8], ptr %digits, i32 0, i64 %12, !dbg !2225
  %15 = load i8, ptr %14, align 1, !dbg !2225
  call void @runtime.putchar(i8 %15, ptr undef), !dbg !2226
  %16 = add i64 %12, 1, !dbg !2227
    #dbg_value(i64 %16, !2197, !DIExpression(), !2227)
  br label %for.loop1, !dbg !2202

for.done3:                                        ; preds = %for.loop1
  ret void, !dbg !2228
}

; Function Attrs: nounwind
define internal void @runtime.printuint32(i32 %n, ptr %context) unnamed_addr #0 !dbg !2229 {
entry:
    #dbg_value(i32 %n, !2233, !DIExpression(), !2234)
    #dbg_value(i32 %n, !2233, !DIExpression(), !2235)
  %0 = zext i32 %n to i64, !dbg !2236
  call void @runtime.printuint64(i64 %0, ptr undef), !dbg !2237
  ret void, !dbg !2238
}

; Function Attrs: nounwind
define void @__dynamic_loader(i64 %base, ptr captures(none) dereferenceable_or_null(16) %dyn) #0 !dbg !2239 {
entry:
    #dbg_value(i64 %base, !2249, !DIExpression(), !2264)
    #dbg_value(ptr %dyn, !2250, !DIExpression(), !2264)
    #dbg_value(ptr null, !2251, !DIExpression(), !2265)
    #dbg_value(i64 0, !2259, !DIExpression(), !2266)
  br i1 false, label %if.then, label %for.loop, !dbg !2267

if.then:                                          ; preds = %entry
    #dbg_value(i64 %base, !2249, !DIExpression(), !2268)
  call void @runtime.printlock(ptr undef), !dbg !2269
  call void @runtime.printstring(ptr @"runtime$string.20", i64 11, ptr undef), !dbg !2269
  call void @runtime.printspace(ptr undef), !dbg !2269
  call void @runtime.printptr(i64 %base, ptr undef), !dbg !2269
  call void @runtime.printnl(ptr undef), !dbg !2269
  call void @runtime.printunlock(ptr undef), !dbg !2269
  br label %for.loop, !dbg !2267

for.loop:                                         ; preds = %switch.done, %if.then, %entry
  %0 = phi ptr [ %dyn, %entry ], [ %21, %switch.done ], [ %dyn, %if.then ], !dbg !2270
  %1 = phi ptr [ null, %entry ], [ %19, %switch.done ], [ null, %if.then ], !dbg !2265
  %2 = phi i64 [ 0, %entry ], [ %20, %switch.done ], [ 0, %if.then ], !dbg !2266
    #dbg_value(ptr %0, !2250, !DIExpression(), !2271)
  %3 = icmp eq ptr %0, null, !dbg !2272
  br i1 %3, label %gep.throw, label %gep.next, !dbg !2272

gep.next:                                         ; preds = %for.loop
  %4 = getelementptr inbounds %"runtime/interrupt.Checkpoint", ptr %0, i32 0, i32 0, !dbg !2272
  %5 = icmp eq ptr %4, null, !dbg !2272
  br i1 %5, label %gep.throw, label %deref.next, !dbg !2272

deref.next:                                       ; preds = %gep.next
  %6 = load i64, ptr %4, align 8, !dbg !2272
  %7 = icmp ne i64 %6, 0, !dbg !2273
  br i1 %7, label %for.body, label %for.done, !dbg !2267

for.body:                                         ; preds = %deref.next
    #dbg_value(ptr %0, !2250, !DIExpression(), !2274)
  %8 = icmp eq ptr %0, null, !dbg !2275
  br i1 %8, label %gep.throw, label %gep.next13, !dbg !2275

gep.next13:                                       ; preds = %for.body
  %9 = getelementptr inbounds %"runtime/interrupt.Checkpoint", ptr %0, i32 0, i32 0, !dbg !2275
  %10 = icmp eq ptr %9, null, !dbg !2275
  br i1 %10, label %gep.throw, label %deref.next14, !dbg !2275

deref.next14:                                     ; preds = %gep.next13
  %11 = load i64, ptr %9, align 8, !dbg !2275
  %12 = icmp eq i64 %11, 7, !dbg !2276
  br i1 %12, label %switch.body, label %switch.next, !dbg !2267

switch.body:                                      ; preds = %deref.next14
    #dbg_value(i64 %base, !2249, !DIExpression(), !2277)
    #dbg_value(ptr %0, !2250, !DIExpression(), !2278)
  %13 = icmp eq ptr %0, null, !dbg !2279
  br i1 %13, label %gep.throw, label %gep.next15, !dbg !2279

gep.next15:                                       ; preds = %switch.body
  %14 = getelementptr inbounds %"runtime/interrupt.Checkpoint", ptr %0, i32 0, i32 1, !dbg !2279
  %15 = icmp eq ptr %14, null, !dbg !2279
  br i1 %15, label %gep.throw, label %deref.next16, !dbg !2279

deref.next16:                                     ; preds = %gep.next15
  %16 = load i64, ptr %14, align 8, !dbg !2279
  %17 = add i64 %base, %16, !dbg !2280
  %18 = inttoptr i64 %17 to ptr, !dbg !2281
    #dbg_value(ptr %18, !2251, !DIExpression(), !2282)
  br label %switch.done, !dbg !2267

switch.done:                                      ; preds = %deref.next18, %switch.next, %deref.next16
  %19 = phi ptr [ %18, %deref.next16 ], [ %1, %deref.next18 ], [ %1, %switch.next ], !dbg !2265
  %20 = phi i64 [ %2, %deref.next16 ], [ %27, %deref.next18 ], [ %2, %switch.next ], !dbg !2266
    #dbg_value(ptr %0, !2250, !DIExpression(), !2283)
    #dbg_value(ptr %0, !2260, !DIExpression(), !2284)
    #dbg_value(ptr %0, !2260, !DIExpression(), !2285)
  %21 = getelementptr i8, ptr %0, i64 16, !dbg !2286
    #dbg_value(ptr %21, !2260, !DIExpression(), !2287)
    #dbg_value(ptr %21, !2260, !DIExpression(), !2288)
    #dbg_value(ptr %21, !2250, !DIExpression(), !2289)
  br label %for.loop, !dbg !2267

switch.next:                                      ; preds = %deref.next14
  %22 = icmp eq i64 %11, 8, !dbg !2290
  br i1 %22, label %switch.body1, label %switch.done, !dbg !2267

switch.body1:                                     ; preds = %switch.next
    #dbg_value(ptr %0, !2250, !DIExpression(), !2291)
  %23 = icmp eq ptr %0, null, !dbg !2292
  br i1 %23, label %gep.throw, label %gep.next17, !dbg !2292

gep.next17:                                       ; preds = %switch.body1
  %24 = getelementptr inbounds %"runtime/interrupt.Checkpoint", ptr %0, i32 0, i32 1, !dbg !2292
  %25 = icmp eq ptr %24, null, !dbg !2292
  br i1 %25, label %gep.throw, label %deref.next18, !dbg !2292

deref.next18:                                     ; preds = %gep.next17
  %26 = load i64, ptr %24, align 8, !dbg !2292
  %27 = udiv i64 %26, 24, !dbg !2293
    #dbg_value(i64 %27, !2259, !DIExpression(), !2294)
  br label %switch.done, !dbg !2267

for.done:                                         ; preds = %deref.next
    #dbg_value(ptr %1, !2251, !DIExpression(), !2295)
  %28 = icmp eq ptr %1, null, !dbg !2296
  br i1 %28, label %if.then2, label %if.done, !dbg !2267

if.then2:                                         ; preds = %for.done
  call void @runtime.runtimeFatal(ptr @"runtime$string.21", i64 9, ptr undef), !dbg !2297
  br label %if.done, !dbg !2267

if.done:                                          ; preds = %if.then2, %for.done
  br i1 false, label %if.then3, label %for.loop4, !dbg !2267

if.then3:                                         ; preds = %if.done
    #dbg_value(i64 %2, !2259, !DIExpression(), !2298)
  call void @runtime.printlock(ptr undef), !dbg !2299
  call void @runtime.printstring(ptr @"runtime$string.22", i64 18, ptr undef), !dbg !2299
  call void @runtime.printspace(ptr undef), !dbg !2299
  call void @runtime.printuint64(i64 %2, ptr undef), !dbg !2299
  call void @runtime.printnl(ptr undef), !dbg !2299
  call void @runtime.printunlock(ptr undef), !dbg !2299
  br label %for.loop4, !dbg !2267

for.loop4:                                        ; preds = %switch.done9, %if.then3, %if.done
  %29 = phi ptr [ %1, %if.done ], [ %58, %switch.done9 ], [ %1, %if.then3 ], !dbg !2265
  %30 = phi i64 [ %2, %if.done ], [ %59, %switch.done9 ], [ %2, %if.then3 ], !dbg !2266
    #dbg_value(i64 %30, !2259, !DIExpression(), !2300)
  %31 = icmp ugt i64 %30, 0, !dbg !2301
  br i1 %31, label %cond.true, label %for.done12, !dbg !2267

cond.true:                                        ; preds = %for.loop4
    #dbg_value(ptr %29, !2251, !DIExpression(), !2302)
  %32 = icmp ne ptr %29, null, !dbg !2303
  br i1 %32, label %for.body5, label %for.done12, !dbg !2267

for.body5:                                        ; preds = %cond.true
    #dbg_value(ptr %29, !2251, !DIExpression(), !2304)
  %33 = icmp eq ptr %29, null, !dbg !2305
  br i1 %33, label %gep.throw, label %gep.next19, !dbg !2305

gep.next19:                                       ; preds = %for.body5
  %34 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 1, !dbg !2305
  %35 = icmp eq ptr %34, null, !dbg !2305
  br i1 %35, label %gep.throw, label %deref.next20, !dbg !2305

deref.next20:                                     ; preds = %gep.next19
  %36 = load i64, ptr %34, align 8, !dbg !2305
  %37 = icmp eq i64 %36, 1027, !dbg !2306
  br i1 %37, label %switch.body6, label %switch.next10, !dbg !2267

switch.body6:                                     ; preds = %deref.next20
  br i1 false, label %if.then7, label %if.done8, !dbg !2267

if.then7:                                         ; preds = %switch.body6
    #dbg_value(ptr %29, !2251, !DIExpression(), !2307)
  %38 = icmp eq ptr %29, null, !dbg !2308
  br i1 %38, label %gep.throw, label %gep.next21, !dbg !2308

gep.next21:                                       ; preds = %if.then7
  %39 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 2, !dbg !2308
  %40 = icmp eq ptr %39, null, !dbg !2308
  br i1 %40, label %gep.throw, label %deref.next22, !dbg !2308

deref.next22:                                     ; preds = %gep.next21
  %41 = load i64, ptr %39, align 8, !dbg !2308
    #dbg_value(i64 %base, !2249, !DIExpression(), !2309)
    #dbg_value(ptr %29, !2251, !DIExpression(), !2310)
  %42 = icmp eq ptr %29, null, !dbg !2311
  br i1 %42, label %gep.throw, label %gep.next23, !dbg !2311

gep.next23:                                       ; preds = %deref.next22
  %43 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 2, !dbg !2311
  %44 = icmp eq ptr %43, null, !dbg !2311
  br i1 %44, label %gep.throw, label %deref.next24, !dbg !2311

deref.next24:                                     ; preds = %gep.next23
  %45 = load i64, ptr %43, align 8, !dbg !2311
  %46 = add i64 %base, %45, !dbg !2312
  call void @runtime.printlock(ptr undef), !dbg !2313
  call void @runtime.printstring(ptr @"runtime$string.23", i64 11, ptr undef), !dbg !2313
  call void @runtime.printspace(ptr undef), !dbg !2313
  call void @runtime.printptr(i64 %41, ptr undef), !dbg !2313
  call void @runtime.printspace(ptr undef), !dbg !2313
  call void @runtime.printstring(ptr @"runtime$string.24", i64 4, ptr undef), !dbg !2313
  call void @runtime.printspace(ptr undef), !dbg !2313
  call void @runtime.printptr(i64 %46, ptr undef), !dbg !2313
  call void @runtime.printnl(ptr undef), !dbg !2313
  call void @runtime.printunlock(ptr undef), !dbg !2313
  br label %if.done8, !dbg !2267

if.done8:                                         ; preds = %deref.next24, %switch.body6
    #dbg_value(i64 %base, !2249, !DIExpression(), !2314)
    #dbg_value(ptr %29, !2251, !DIExpression(), !2315)
  %47 = icmp eq ptr %29, null, !dbg !2316
  br i1 %47, label %gep.throw, label %gep.next25, !dbg !2316

gep.next25:                                       ; preds = %if.done8
  %48 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 0, !dbg !2316
  %49 = icmp eq ptr %48, null, !dbg !2316
  br i1 %49, label %gep.throw, label %deref.next26, !dbg !2316

deref.next26:                                     ; preds = %gep.next25
  %50 = load i64, ptr %48, align 8, !dbg !2316
  %51 = add i64 %base, %50, !dbg !2317
  %52 = inttoptr i64 %51 to ptr, !dbg !2318
    #dbg_value(ptr %52, !2261, !DIExpression(), !2319)
    #dbg_value(ptr %52, !2261, !DIExpression(), !2320)
    #dbg_value(i64 %base, !2249, !DIExpression(), !2321)
    #dbg_value(ptr %29, !2251, !DIExpression(), !2322)
  %53 = icmp eq ptr %29, null, !dbg !2323
  br i1 %53, label %gep.throw, label %gep.next27, !dbg !2323

gep.next27:                                       ; preds = %deref.next26
  %54 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 2, !dbg !2323
  %55 = icmp eq ptr %54, null, !dbg !2323
  br i1 %55, label %gep.throw, label %deref.next28, !dbg !2323

deref.next28:                                     ; preds = %gep.next27
  %56 = load i64, ptr %54, align 8, !dbg !2323
  %57 = add i64 %base, %56, !dbg !2324
  store i64 %57, ptr %52, align 8, !dbg !2325
  br label %switch.done9, !dbg !2267

switch.done9:                                     ; preds = %deref.next30, %switch.next10, %deref.next28
    #dbg_value(ptr %29, !2251, !DIExpression(), !2326)
    #dbg_value(ptr %29, !2263, !DIExpression(), !2327)
    #dbg_value(ptr %29, !2263, !DIExpression(), !2328)
  %58 = getelementptr i8, ptr %29, i64 24, !dbg !2329
    #dbg_value(ptr %58, !2263, !DIExpression(), !2330)
    #dbg_value(ptr %58, !2263, !DIExpression(), !2331)
    #dbg_value(ptr %58, !2251, !DIExpression(), !2332)
  %59 = sub i64 %30, 1, !dbg !2333
    #dbg_value(i64 %59, !2259, !DIExpression(), !2333)
  br label %for.loop4, !dbg !2267

switch.next10:                                    ; preds = %deref.next20
  br i1 false, label %if.then11, label %switch.done9, !dbg !2267

if.then11:                                        ; preds = %switch.next10
    #dbg_value(ptr %29, !2251, !DIExpression(), !2334)
  %60 = icmp eq ptr %29, null, !dbg !2335
  br i1 %60, label %gep.throw, label %gep.next29, !dbg !2335

gep.next29:                                       ; preds = %if.then11
  %61 = getelementptr inbounds %runtime.rela64, ptr %29, i32 0, i32 1, !dbg !2335
  %62 = icmp eq ptr %61, null, !dbg !2335
  br i1 %62, label %gep.throw, label %deref.next30, !dbg !2335

deref.next30:                                     ; preds = %gep.next29
  %63 = load i64, ptr %61, align 8, !dbg !2335
  call void @runtime.printlock(ptr undef), !dbg !2336
  call void @runtime.printstring(ptr @"runtime$string.25", i64 24, ptr undef), !dbg !2336
  call void @runtime.printspace(ptr undef), !dbg !2336
  call void @runtime.printuint64(i64 %63, ptr undef), !dbg !2336
  call void @runtime.printnl(ptr undef), !dbg !2336
  call void @runtime.printunlock(ptr undef), !dbg !2336
  br label %switch.done9, !dbg !2267

for.done12:                                       ; preds = %cond.true, %for.loop4
  ret void, !dbg !2337

gep.throw:                                        ; preds = %gep.next29, %if.then11, %gep.next27, %deref.next26, %gep.next25, %if.done8, %gep.next23, %deref.next22, %gep.next21, %if.then7, %gep.next19, %for.body5, %gep.next17, %switch.body1, %gep.next15, %switch.body, %gep.next13, %for.body, %gep.next, %for.loop
  call void @runtime.nilPanic(ptr undef), !dbg !2272
  unreachable, !dbg !2272
}

; Function Attrs: nounwind
define internal void @runtime.printlock(ptr %context) unnamed_addr #0 !dbg !2338 {
entry:
  ret void, !dbg !2339
}

; Function Attrs: nounwind
define internal void @runtime.printspace(ptr %context) unnamed_addr #0 !dbg !2340 {
entry:
  call void @runtime.putchar(i8 32, ptr undef), !dbg !2341
  ret void, !dbg !2342
}

; Function Attrs: nounwind
define internal void @runtime.printunlock(ptr %context) unnamed_addr #0 !dbg !2343 {
entry:
  ret void, !dbg !2344
}

; Function Attrs: nounwind
define double @fminimum(double %x, double %y) #0 !dbg !2345 {
entry:
    #dbg_value(double %x, !2349, !DIExpression(), !2351)
    #dbg_value(double %y, !2350, !DIExpression(), !2351)
    #dbg_value(double %x, !2349, !DIExpression(), !2352)
    #dbg_value(double %y, !2350, !DIExpression(), !2353)
  %0 = call double @runtime.minimumFloat64(double %x, double %y, ptr undef), !dbg !2354
  ret double %0, !dbg !2355
}

; Function Attrs: nounwind
define internal double @runtime.minimumFloat64(double %x, double %y, ptr %context) unnamed_addr #0 !dbg !2356 {
entry:
    #dbg_value(double %x, !2358, !DIExpression(), !2360)
    #dbg_value(double %y, !2359, !DIExpression(), !2360)
    #dbg_value(double %x, !2358, !DIExpression(), !2361)
    #dbg_value(double %y, !2359, !DIExpression(), !2362)
  %0 = call double @"runtime.minimumFloat[basic:float64,basic:int64]"(double %x, double %y, i64 9218868437227405313, i64 9223372036854775807, ptr undef), !dbg !2363
  ret double %0, !dbg !2364
}

; Function Attrs: nounwind
define internal double @"runtime.minimumFloat[basic:float64,basic:int64]"(double %x, double %y, i64 %minPosNaN, i64 %magMask, ptr %context) unnamed_addr #0 !dbg !2365 {
entry:
    #dbg_value(double %x, !2369, !DIExpression(), !2375)
    #dbg_value(double %y, !2370, !DIExpression(), !2375)
    #dbg_value(i64 %minPosNaN, !2371, !DIExpression(), !2375)
    #dbg_value(i64 %magMask, !2372, !DIExpression(), !2375)
  %x6 = call align 8 ptr @runtime.alloc(i64 8, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2376
  store double %x, ptr %x6, align 8, !dbg !2376
  %y7 = call align 8 ptr @runtime.alloc(i64 8, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2377
  store double %y, ptr %y7, align 8, !dbg !2377
  %0 = load i64, ptr %x6, align 8, !dbg !2378
    #dbg_value(i64 %0, !2373, !DIExpression(), !2379)
  %1 = load i64, ptr %y7, align 8, !dbg !2380
    #dbg_value(i64 %1, !2374, !DIExpression(), !2381)
    #dbg_value(i64 %0, !2373, !DIExpression(), !2382)
    #dbg_value(i64 %minPosNaN, !2371, !DIExpression(), !2383)
  %2 = icmp sge i64 %0, %minPosNaN, !dbg !2384
  br i1 %2, label %switch.body, label %switch.next, !dbg !2385

switch.body:                                      ; preds = %entry
  %3 = load double, ptr %x6, align 8, !dbg !2386
    #dbg_value(double %3, !2369, !DIExpression(), !2386)
  ret double %3, !dbg !2387

switch.next:                                      ; preds = %entry
    #dbg_value(i64 %1, !2374, !DIExpression(), !2388)
    #dbg_value(i64 %minPosNaN, !2371, !DIExpression(), !2389)
  %4 = icmp sge i64 %1, %minPosNaN, !dbg !2390
  br i1 %4, label %switch.body1, label %switch.next2, !dbg !2385

switch.body1:                                     ; preds = %switch.next
  %5 = load double, ptr %y7, align 8, !dbg !2391
    #dbg_value(double %5, !2370, !DIExpression(), !2391)
  ret double %5, !dbg !2392

switch.next2:                                     ; preds = %switch.next
    #dbg_value(i64 %0, !2373, !DIExpression(), !2393)
  %6 = icmp slt i64 %0, 0, !dbg !2394
  br i1 %6, label %if.then, label %if.done, !dbg !2385

if.then:                                          ; preds = %switch.next2
    #dbg_value(i64 %magMask, !2372, !DIExpression(), !2395)
  %7 = xor i64 %0, %magMask, !dbg !2396
    #dbg_value(i64 %7, !2373, !DIExpression(), !2396)
  br label %if.done, !dbg !2385

if.done:                                          ; preds = %if.then, %switch.next2
  %8 = phi i64 [ %0, %switch.next2 ], [ %7, %if.then ], !dbg !2379
    #dbg_value(i64 %1, !2374, !DIExpression(), !2397)
  %9 = icmp slt i64 %1, 0, !dbg !2398
  br i1 %9, label %if.then3, label %if.done4, !dbg !2385

if.then3:                                         ; preds = %if.done
    #dbg_value(i64 %magMask, !2372, !DIExpression(), !2399)
  %10 = xor i64 %1, %magMask, !dbg !2400
    #dbg_value(i64 %10, !2374, !DIExpression(), !2400)
  br label %if.done4, !dbg !2385

if.done4:                                         ; preds = %if.then3, %if.done
  %11 = phi i64 [ %1, %if.done ], [ %10, %if.then3 ], !dbg !2381
    #dbg_value(i64 %8, !2373, !DIExpression(), !2401)
    #dbg_value(i64 %11, !2374, !DIExpression(), !2402)
  %12 = icmp sle i64 %8, %11, !dbg !2403
  br i1 %12, label %if.then5, label %if.else, !dbg !2385

if.then5:                                         ; preds = %if.done4
  %13 = load double, ptr %x6, align 8, !dbg !2404
    #dbg_value(double %13, !2369, !DIExpression(), !2404)
  ret double %13, !dbg !2405

if.else:                                          ; preds = %if.done4
  %14 = load double, ptr %y7, align 8, !dbg !2406
    #dbg_value(double %14, !2370, !DIExpression(), !2406)
  ret double %14, !dbg !2407
}

; Function Attrs: nounwind
define float @fminimumf(float %x, float %y) #0 !dbg !2408 {
entry:
    #dbg_value(float %x, !2413, !DIExpression(), !2415)
    #dbg_value(float %y, !2414, !DIExpression(), !2415)
    #dbg_value(float %x, !2413, !DIExpression(), !2416)
    #dbg_value(float %y, !2414, !DIExpression(), !2417)
  %0 = call float @runtime.minimumFloat32(float %x, float %y, ptr undef), !dbg !2418
  ret float %0, !dbg !2419
}

; Function Attrs: nounwind
define internal float @runtime.minimumFloat32(float %x, float %y, ptr %context) unnamed_addr #0 !dbg !2420 {
entry:
    #dbg_value(float %x, !2422, !DIExpression(), !2424)
    #dbg_value(float %y, !2423, !DIExpression(), !2424)
    #dbg_value(float %x, !2422, !DIExpression(), !2425)
    #dbg_value(float %y, !2423, !DIExpression(), !2426)
  %0 = call float @"runtime.minimumFloat[basic:float32,basic:int32]"(float %x, float %y, i32 2139095041, i32 2147483647, ptr undef), !dbg !2427
  ret float %0, !dbg !2428
}

; Function Attrs: nounwind
define internal float @"runtime.minimumFloat[basic:float32,basic:int32]"(float %x, float %y, i32 %minPosNaN, i32 %magMask, ptr %context) unnamed_addr #0 !dbg !2429 {
entry:
    #dbg_value(float %x, !2433, !DIExpression(), !2439)
    #dbg_value(float %y, !2434, !DIExpression(), !2439)
    #dbg_value(i32 %minPosNaN, !2435, !DIExpression(), !2439)
    #dbg_value(i32 %magMask, !2436, !DIExpression(), !2439)
  %x6 = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2440
  store float %x, ptr %x6, align 4, !dbg !2440
  %y7 = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2441
  store float %y, ptr %y7, align 4, !dbg !2441
  %0 = load i32, ptr %x6, align 4, !dbg !2442
    #dbg_value(i32 %0, !2437, !DIExpression(), !2443)
  %1 = load i32, ptr %y7, align 4, !dbg !2444
    #dbg_value(i32 %1, !2438, !DIExpression(), !2445)
    #dbg_value(i32 %0, !2437, !DIExpression(), !2446)
    #dbg_value(i32 %minPosNaN, !2435, !DIExpression(), !2447)
  %2 = icmp sge i32 %0, %minPosNaN, !dbg !2448
  br i1 %2, label %switch.body, label %switch.next, !dbg !2449

switch.body:                                      ; preds = %entry
  %3 = load float, ptr %x6, align 4, !dbg !2450
    #dbg_value(float %3, !2433, !DIExpression(), !2450)
  ret float %3, !dbg !2451

switch.next:                                      ; preds = %entry
    #dbg_value(i32 %1, !2438, !DIExpression(), !2452)
    #dbg_value(i32 %minPosNaN, !2435, !DIExpression(), !2453)
  %4 = icmp sge i32 %1, %minPosNaN, !dbg !2454
  br i1 %4, label %switch.body1, label %switch.next2, !dbg !2449

switch.body1:                                     ; preds = %switch.next
  %5 = load float, ptr %y7, align 4, !dbg !2455
    #dbg_value(float %5, !2434, !DIExpression(), !2455)
  ret float %5, !dbg !2456

switch.next2:                                     ; preds = %switch.next
    #dbg_value(i32 %0, !2437, !DIExpression(), !2457)
  %6 = icmp slt i32 %0, 0, !dbg !2458
  br i1 %6, label %if.then, label %if.done, !dbg !2449

if.then:                                          ; preds = %switch.next2
    #dbg_value(i32 %magMask, !2436, !DIExpression(), !2459)
  %7 = xor i32 %0, %magMask, !dbg !2460
    #dbg_value(i32 %7, !2437, !DIExpression(), !2460)
  br label %if.done, !dbg !2449

if.done:                                          ; preds = %if.then, %switch.next2
  %8 = phi i32 [ %0, %switch.next2 ], [ %7, %if.then ], !dbg !2443
    #dbg_value(i32 %1, !2438, !DIExpression(), !2461)
  %9 = icmp slt i32 %1, 0, !dbg !2462
  br i1 %9, label %if.then3, label %if.done4, !dbg !2449

if.then3:                                         ; preds = %if.done
    #dbg_value(i32 %magMask, !2436, !DIExpression(), !2463)
  %10 = xor i32 %1, %magMask, !dbg !2464
    #dbg_value(i32 %10, !2438, !DIExpression(), !2464)
  br label %if.done4, !dbg !2449

if.done4:                                         ; preds = %if.then3, %if.done
  %11 = phi i32 [ %1, %if.done ], [ %10, %if.then3 ], !dbg !2445
    #dbg_value(i32 %8, !2437, !DIExpression(), !2465)
    #dbg_value(i32 %11, !2438, !DIExpression(), !2466)
  %12 = icmp sle i32 %8, %11, !dbg !2467
  br i1 %12, label %if.then5, label %if.else, !dbg !2449

if.then5:                                         ; preds = %if.done4
  %13 = load float, ptr %x6, align 4, !dbg !2468
    #dbg_value(float %13, !2433, !DIExpression(), !2468)
  ret float %13, !dbg !2469

if.else:                                          ; preds = %if.done4
  %14 = load float, ptr %y7, align 4, !dbg !2470
    #dbg_value(float %14, !2434, !DIExpression(), !2470)
  ret float %14, !dbg !2471
}

; Function Attrs: nounwind
define double @fmaximum(double %x, double %y) #0 !dbg !2472 {
entry:
    #dbg_value(double %x, !2474, !DIExpression(), !2476)
    #dbg_value(double %y, !2475, !DIExpression(), !2476)
    #dbg_value(double %x, !2474, !DIExpression(), !2477)
    #dbg_value(double %y, !2475, !DIExpression(), !2478)
  %0 = call double @runtime.maximumFloat64(double %x, double %y, ptr undef), !dbg !2479
  ret double %0, !dbg !2480
}

; Function Attrs: nounwind
define internal double @runtime.maximumFloat64(double %x, double %y, ptr %context) unnamed_addr #0 !dbg !2481 {
entry:
    #dbg_value(double %x, !2483, !DIExpression(), !2485)
    #dbg_value(double %y, !2484, !DIExpression(), !2485)
    #dbg_value(double %x, !2483, !DIExpression(), !2486)
    #dbg_value(double %y, !2484, !DIExpression(), !2487)
  %0 = call double @"runtime.maximumFloat[basic:float64,basic:int64]"(double %x, double %y, i64 9218868437227405313, i64 9223372036854775807, ptr undef), !dbg !2488
  ret double %0, !dbg !2489
}

; Function Attrs: nounwind
define internal double @"runtime.maximumFloat[basic:float64,basic:int64]"(double %x, double %y, i64 %minPosNaN, i64 %magMask, ptr %context) unnamed_addr #0 !dbg !2490 {
entry:
    #dbg_value(double %x, !2492, !DIExpression(), !2499)
    #dbg_value(double %y, !2493, !DIExpression(), !2499)
    #dbg_value(i64 %minPosNaN, !2494, !DIExpression(), !2499)
    #dbg_value(i64 %magMask, !2495, !DIExpression(), !2499)
  %x6 = call align 8 ptr @runtime.alloc(i64 8, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2500
  store double %x, ptr %x6, align 8, !dbg !2500
  %y7 = call align 8 ptr @runtime.alloc(i64 8, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2501
  store double %y, ptr %y7, align 8, !dbg !2501
  %0 = load i64, ptr %x6, align 8, !dbg !2502
    #dbg_value(i64 %0, !2496, !DIExpression(), !2503)
  %1 = load i64, ptr %y7, align 8, !dbg !2504
    #dbg_value(i64 %1, !2497, !DIExpression(), !2505)
    #dbg_value(i64 %0, !2496, !DIExpression(), !2506)
  %2 = icmp slt i64 %0, 0, !dbg !2507
  br i1 %2, label %if.then, label %if.done, !dbg !2508

if.then:                                          ; preds = %entry
    #dbg_value(i64 %magMask, !2495, !DIExpression(), !2509)
  %3 = xor i64 %0, %magMask, !dbg !2510
    #dbg_value(i64 %3, !2496, !DIExpression(), !2510)
  br label %if.done, !dbg !2508

if.done:                                          ; preds = %if.then, %entry
  %4 = phi i64 [ %0, %entry ], [ %3, %if.then ], !dbg !2503
    #dbg_value(i64 %1, !2497, !DIExpression(), !2511)
  %5 = icmp slt i64 %1, 0, !dbg !2512
  br i1 %5, label %if.then1, label %if.done2, !dbg !2508

if.then1:                                         ; preds = %if.done
    #dbg_value(i64 %magMask, !2495, !DIExpression(), !2513)
  %6 = xor i64 %1, %magMask, !dbg !2514
    #dbg_value(i64 %6, !2497, !DIExpression(), !2514)
  br label %if.done2, !dbg !2508

if.done2:                                         ; preds = %if.then1, %if.done
  %7 = phi i64 [ %1, %if.done ], [ %6, %if.then1 ], !dbg !2505
    #dbg_value(i64 %minPosNaN, !2494, !DIExpression(), !2515)
  %8 = xor i64 %minPosNaN, -1, !dbg !2516
    #dbg_value(i64 %8, !2498, !DIExpression(), !2517)
    #dbg_value(i64 %4, !2496, !DIExpression(), !2518)
    #dbg_value(i64 %8, !2498, !DIExpression(), !2519)
  %9 = icmp sle i64 %4, %8, !dbg !2520
  br i1 %9, label %switch.body, label %switch.next, !dbg !2508

switch.body:                                      ; preds = %if.done2
  %10 = load double, ptr %x6, align 8, !dbg !2521
    #dbg_value(double %10, !2492, !DIExpression(), !2521)
  ret double %10, !dbg !2522

switch.next:                                      ; preds = %if.done2
    #dbg_value(i64 %7, !2497, !DIExpression(), !2523)
    #dbg_value(i64 %8, !2498, !DIExpression(), !2524)
  %11 = icmp sle i64 %7, %8, !dbg !2525
  br i1 %11, label %switch.body3, label %switch.next4, !dbg !2508

switch.body3:                                     ; preds = %switch.next
  %12 = load double, ptr %y7, align 8, !dbg !2526
    #dbg_value(double %12, !2493, !DIExpression(), !2526)
  ret double %12, !dbg !2527

switch.next4:                                     ; preds = %switch.next
    #dbg_value(i64 %4, !2496, !DIExpression(), !2528)
    #dbg_value(i64 %7, !2497, !DIExpression(), !2529)
  %13 = icmp sge i64 %4, %7, !dbg !2530
  br i1 %13, label %if.then5, label %if.else, !dbg !2508

if.then5:                                         ; preds = %switch.next4
  %14 = load double, ptr %x6, align 8, !dbg !2531
    #dbg_value(double %14, !2492, !DIExpression(), !2531)
  ret double %14, !dbg !2532

if.else:                                          ; preds = %switch.next4
  %15 = load double, ptr %y7, align 8, !dbg !2533
    #dbg_value(double %15, !2493, !DIExpression(), !2533)
  ret double %15, !dbg !2534
}

; Function Attrs: nounwind
define float @fmaximumf(float %x, float %y) #0 !dbg !2535 {
entry:
    #dbg_value(float %x, !2537, !DIExpression(), !2539)
    #dbg_value(float %y, !2538, !DIExpression(), !2539)
    #dbg_value(float %x, !2537, !DIExpression(), !2540)
    #dbg_value(float %y, !2538, !DIExpression(), !2541)
  %0 = call float @runtime.maximumFloat32(float %x, float %y, ptr undef), !dbg !2542
  ret float %0, !dbg !2543
}

; Function Attrs: nounwind
define internal float @runtime.maximumFloat32(float %x, float %y, ptr %context) unnamed_addr #0 !dbg !2544 {
entry:
    #dbg_value(float %x, !2546, !DIExpression(), !2548)
    #dbg_value(float %y, !2547, !DIExpression(), !2548)
    #dbg_value(float %x, !2546, !DIExpression(), !2549)
    #dbg_value(float %y, !2547, !DIExpression(), !2550)
  %0 = call float @"runtime.maximumFloat[basic:float32,basic:int32]"(float %x, float %y, i32 2139095041, i32 2147483647, ptr undef), !dbg !2551
  ret float %0, !dbg !2552
}

; Function Attrs: nounwind
define internal float @"runtime.maximumFloat[basic:float32,basic:int32]"(float %x, float %y, i32 %minPosNaN, i32 %magMask, ptr %context) unnamed_addr #0 !dbg !2553 {
entry:
    #dbg_value(float %x, !2555, !DIExpression(), !2562)
    #dbg_value(float %y, !2556, !DIExpression(), !2562)
    #dbg_value(i32 %minPosNaN, !2557, !DIExpression(), !2562)
    #dbg_value(i32 %magMask, !2558, !DIExpression(), !2562)
  %x6 = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2563
  store float %x, ptr %x6, align 4, !dbg !2563
  %y7 = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2564
  store float %y, ptr %y7, align 4, !dbg !2564
  %0 = load i32, ptr %x6, align 4, !dbg !2565
    #dbg_value(i32 %0, !2559, !DIExpression(), !2566)
  %1 = load i32, ptr %y7, align 4, !dbg !2567
    #dbg_value(i32 %1, !2560, !DIExpression(), !2568)
    #dbg_value(i32 %0, !2559, !DIExpression(), !2569)
  %2 = icmp slt i32 %0, 0, !dbg !2570
  br i1 %2, label %if.then, label %if.done, !dbg !2571

if.then:                                          ; preds = %entry
    #dbg_value(i32 %magMask, !2558, !DIExpression(), !2572)
  %3 = xor i32 %0, %magMask, !dbg !2573
    #dbg_value(i32 %3, !2559, !DIExpression(), !2573)
  br label %if.done, !dbg !2571

if.done:                                          ; preds = %if.then, %entry
  %4 = phi i32 [ %0, %entry ], [ %3, %if.then ], !dbg !2566
    #dbg_value(i32 %1, !2560, !DIExpression(), !2574)
  %5 = icmp slt i32 %1, 0, !dbg !2575
  br i1 %5, label %if.then1, label %if.done2, !dbg !2571

if.then1:                                         ; preds = %if.done
    #dbg_value(i32 %magMask, !2558, !DIExpression(), !2576)
  %6 = xor i32 %1, %magMask, !dbg !2577
    #dbg_value(i32 %6, !2560, !DIExpression(), !2577)
  br label %if.done2, !dbg !2571

if.done2:                                         ; preds = %if.then1, %if.done
  %7 = phi i32 [ %1, %if.done ], [ %6, %if.then1 ], !dbg !2568
    #dbg_value(i32 %minPosNaN, !2557, !DIExpression(), !2578)
  %8 = xor i32 %minPosNaN, -1, !dbg !2579
    #dbg_value(i32 %8, !2561, !DIExpression(), !2580)
    #dbg_value(i32 %4, !2559, !DIExpression(), !2581)
    #dbg_value(i32 %8, !2561, !DIExpression(), !2582)
  %9 = icmp sle i32 %4, %8, !dbg !2583
  br i1 %9, label %switch.body, label %switch.next, !dbg !2571

switch.body:                                      ; preds = %if.done2
  %10 = load float, ptr %x6, align 4, !dbg !2584
    #dbg_value(float %10, !2555, !DIExpression(), !2584)
  ret float %10, !dbg !2585

switch.next:                                      ; preds = %if.done2
    #dbg_value(i32 %7, !2560, !DIExpression(), !2586)
    #dbg_value(i32 %8, !2561, !DIExpression(), !2587)
  %11 = icmp sle i32 %7, %8, !dbg !2588
  br i1 %11, label %switch.body3, label %switch.next4, !dbg !2571

switch.body3:                                     ; preds = %switch.next
  %12 = load float, ptr %y7, align 4, !dbg !2589
    #dbg_value(float %12, !2556, !DIExpression(), !2589)
  ret float %12, !dbg !2590

switch.next4:                                     ; preds = %switch.next
    #dbg_value(i32 %4, !2559, !DIExpression(), !2591)
    #dbg_value(i32 %7, !2560, !DIExpression(), !2592)
  %13 = icmp sge i32 %4, %7, !dbg !2593
  br i1 %13, label %if.then5, label %if.else, !dbg !2571

if.then5:                                         ; preds = %switch.next4
  %14 = load float, ptr %x6, align 4, !dbg !2594
    #dbg_value(float %14, !2555, !DIExpression(), !2594)
  ret float %14, !dbg !2595

if.else:                                          ; preds = %switch.next4
  %15 = load float, ptr %y7, align 4, !dbg !2596
    #dbg_value(float %15, !2556, !DIExpression(), !2596)
  ret float %15, !dbg !2597
}

; Function Attrs: nounwind
define internal void @runtime.free(ptr %ptr, ptr %context) unnamed_addr #0 !dbg !2598 {
entry:
    #dbg_value(ptr %ptr, !2602, !DIExpression(), !2603)
  ret void, !dbg !2604
}

; Function Attrs: nounwind
define internal void @runtime.initHeap(ptr %context) unnamed_addr #0 !dbg !2605 {
entry:
  ret void, !dbg !2606
}

; Function Attrs: nounwind
define i64 @main(i32 %argc, ptr captures(none) dereferenceable_or_null(8) %argv) #0 !dbg !2607 {
entry:
    #dbg_value(i32 %argc, !2611, !DIExpression(), !2616)
    #dbg_value(ptr %argv, !2612, !DIExpression(), !2616)
  br i1 false, label %if.then, label %if.done, !dbg !2617

if.then:                                          ; preds = %entry
  call void @runtime.allocateHeap(ptr undef), !dbg !2618
  br label %if.done, !dbg !2617

if.done:                                          ; preds = %if.then, %entry
    #dbg_value(i32 %argc, !2611, !DIExpression(), !2619)
  store i32 %argc, ptr @runtime.main_argc, align 4, !dbg !2620
    #dbg_value(i32 %argc, !2613, !DIExpression(), !2620)
    #dbg_value(ptr %argv, !2612, !DIExpression(), !2621)
  store ptr %argv, ptr @runtime.main_argv, align 8, !dbg !2622
    #dbg_value(ptr %argv, !2614, !DIExpression(), !2622)
  call void @tinygo_register_fatal_signals(), !dbg !2623
  %0 = call i64 @runtime.getCurrentStackPointer(ptr undef), !dbg !2624
  store i64 %0, ptr @runtime.stackTop, align 8, !dbg !2625
    #dbg_value(i64 %0, !2615, !DIExpression(), !2625)
  call void @runtime.runMain(ptr undef), !dbg !2626
  ret i64 0, !dbg !2627
}

; Function Attrs: nounwind
define internal void @runtime.allocateHeap(ptr %context) unnamed_addr #0 !dbg !2628 {
entry:
  store i64 1073741824, ptr @runtime.heapMaxSize, align 8, !dbg !2635
    #dbg_value(i64 1073741824, !2630, !DIExpression(), !2635)
  br label %for.body, !dbg !2636

for.body:                                         ; preds = %if.then1, %if.then, %entry
  %0 = load i64, ptr @runtime.heapMaxSize, align 8, !dbg !2637
    #dbg_value(i64 %0, !2630, !DIExpression(), !2637)
  %1 = call ptr @mmap(ptr null, i64 %0, i64 3, i64 4098, i64 -1, i64 0), !dbg !2638
    #dbg_value(ptr %1, !2631, !DIExpression(), !2639)
    #dbg_value(ptr %1, !2631, !DIExpression(), !2640)
  %2 = icmp eq ptr %1, inttoptr (i64 -1 to ptr), !dbg !2641
  br i1 %2, label %if.then, label %if.done, !dbg !2636

if.then:                                          ; preds = %for.body
  %3 = load i64, ptr @runtime.heapMaxSize, align 8, !dbg !2642
  %4 = udiv i64 %3, 2, !dbg !2642
  store i64 %4, ptr @runtime.heapMaxSize, align 8, !dbg !2642
    #dbg_value(i64 %4, !2630, !DIExpression(), !2642)
  %5 = load i64, ptr @runtime.heapMaxSize, align 8, !dbg !2643
    #dbg_value(i64 %5, !2630, !DIExpression(), !2643)
  %6 = icmp ult i64 %5, 4096, !dbg !2644
  br i1 %6, label %if.then1, label %for.body, !dbg !2636

if.then1:                                         ; preds = %if.then
  call void @runtime.runtimeFatal(ptr @"runtime$string.98", i64 27, ptr undef), !dbg !2645
  br label %for.body, !dbg !2636

if.done:                                          ; preds = %for.body
    #dbg_value(ptr %1, !2631, !DIExpression(), !2646)
  %7 = ptrtoint ptr %1 to i64, !dbg !2647
  store i64 %7, ptr @runtime.heapStart, align 8, !dbg !2648
    #dbg_value(i64 %7, !2632, !DIExpression(), !2648)
  %8 = load i64, ptr @runtime.heapStart, align 8, !dbg !2649
    #dbg_value(i64 %8, !2632, !DIExpression(), !2649)
  %9 = load i64, ptr @runtime.heapSize, align 8, !dbg !2650
    #dbg_value(i64 %9, !2633, !DIExpression(), !2650)
  %10 = add i64 %8, %9, !dbg !2651
  store i64 %10, ptr @runtime.heapEnd, align 8, !dbg !2652
    #dbg_value(i64 %10, !2634, !DIExpression(), !2652)
  ret void, !dbg !2653
}

declare void @tinygo_register_fatal_signals() #2

; Function Attrs: noinline nounwind
define internal void @runtime.runMain(ptr %context) unnamed_addr #9 !dbg !2654 {
entry:
  call void @runtime.run(ptr undef), !dbg !2655
  ret void, !dbg !2656
}

; Function Attrs: nounwind
define internal void @runtime.run(ptr %context) unnamed_addr #0 !dbg !2657 {
entry:
  call void @runtime.initRand(ptr undef), !dbg !2660
  call void @runtime.initHeap(ptr undef), !dbg !2661
  call void @runtime.initAll(ptr undef), !dbg !2662
  call void @main.main(ptr undef), !dbg !2663
  store i1 true, ptr @runtime.mainExited, align 1, !dbg !2664
    #dbg_value(i1 true, !2659, !DIExpression(), !2664)
  ret void, !dbg !2665
}

define internal void @runtime.initAll(ptr %context) unnamed_addr #2 !dbg !2666 {
entry:
  ret void, !dbg !2667
}

declare ptr @mmap(ptr captures(none), i64, i64, i64, i64, i64) #2

; Function Attrs: nounwind
define void @tinygo_sigpanic() #0 !dbg !2668 {
entry:
  %0 = load i32, ptr @tinygo_caught_signal, align 4, !dbg !2672
    #dbg_value(i32 %0, !2670, !DIExpression(), !2672)
    #dbg_value(i32 %0, !2671, !DIExpression(), !2673)
    #dbg_value(i32 %0, !2671, !DIExpression(), !2674)
  %1 = icmp eq i32 %0, 11, !dbg !2675
  br i1 %1, label %switch.body, label %switch.next, !dbg !2676

switch.body:                                      ; preds = %switch.next, %entry
  call void @runtime.runtimePanic(ptr @"reflect/types.type:named:runtime.plainError", ptr @"runtime$pack.88", ptr undef), !dbg !2677
  br label %switch.done, !dbg !2676

switch.done:                                      ; preds = %switch.next3, %switch.body2, %switch.body
  ret void, !dbg !2678

switch.next:                                      ; preds = %entry
  %2 = icmp eq i32 %0, 10, !dbg !2679
  br i1 %2, label %switch.body, label %switch.next1, !dbg !2676

switch.next1:                                     ; preds = %switch.next
  %3 = icmp eq i32 %0, 8, !dbg !2680
  br i1 %3, label %switch.body2, label %switch.next3, !dbg !2676

switch.body2:                                     ; preds = %switch.next1
  call void @runtime.runtimePanic(ptr @"reflect/types.type:named:runtime.plainError", ptr @"runtime$pack.90", ptr undef), !dbg !2681
  br label %switch.done, !dbg !2676

switch.next3:                                     ; preds = %switch.next1
  call void @runtime.runtimeFatal(ptr @"runtime$string.91", i64 6, ptr undef), !dbg !2682
  br label %switch.done, !dbg !2676
}

; Function Attrs: nounwind
define void @tinygo_handle_fatal_signal(i32 %sig, i64 %addr) #0 !dbg !2683 {
entry:
    #dbg_value(i32 %sig, !2687, !DIExpression(), !2689)
    #dbg_value(i64 %addr, !2688, !DIExpression(), !2689)
  br i1 true, label %if.then, label %if.done, !dbg !2690

if.then:                                          ; preds = %entry
  call void @llvm.trap(), !dbg !2691
  br label %if.done, !dbg !2690

if.done:                                          ; preds = %if.then, %entry
    #dbg_value(i64 %addr, !2688, !DIExpression(), !2692)
  %0 = icmp ne i64 %addr, 0, !dbg !2693
  br i1 %0, label %if.then1, label %if.else, !dbg !2690

if.then1:                                         ; preds = %if.done
  call void @runtime.printstring(ptr @"runtime$string.92", i64 24, ptr undef), !dbg !2694
    #dbg_value(i64 %addr, !2688, !DIExpression(), !2695)
  call void @runtime.printptr(i64 %addr, ptr undef), !dbg !2696
  br label %if.done2, !dbg !2690

if.done2:                                         ; preds = %if.else, %if.then1
  call void @runtime.printstring(ptr @"runtime$string.93", i64 16, ptr undef), !dbg !2697
    #dbg_value(i32 %sig, !2687, !DIExpression(), !2698)
  %1 = icmp eq i32 %sig, 10, !dbg !2699
  br i1 %1, label %switch.body, label %switch.next, !dbg !2690

switch.body:                                      ; preds = %if.done2
  call void @runtime.printlock(ptr undef), !dbg !2700
  call void @runtime.printstring(ptr @"runtime$string.94", i64 6, ptr undef), !dbg !2700
  call void @runtime.printnl(ptr undef), !dbg !2700
  call void @runtime.printunlock(ptr undef), !dbg !2700
  br label %switch.done, !dbg !2690

switch.done:                                      ; preds = %switch.next6, %switch.body5, %switch.body3, %switch.body
    #dbg_value(i32 %sig, !2687, !DIExpression(), !2701)
  call void @raise(i32 %sig), !dbg !2702
  ret void, !dbg !2703

switch.next:                                      ; preds = %if.done2
  %2 = icmp eq i32 %sig, 4, !dbg !2704
  br i1 %2, label %switch.body3, label %switch.next4, !dbg !2690

switch.body3:                                     ; preds = %switch.next
  call void @runtime.printlock(ptr undef), !dbg !2705
  call void @runtime.printstring(ptr @"runtime$string.95", i64 6, ptr undef), !dbg !2705
  call void @runtime.printnl(ptr undef), !dbg !2705
  call void @runtime.printunlock(ptr undef), !dbg !2705
  br label %switch.done, !dbg !2690

switch.next4:                                     ; preds = %switch.next
  %3 = icmp eq i32 %sig, 11, !dbg !2706
  br i1 %3, label %switch.body5, label %switch.next6, !dbg !2690

switch.body5:                                     ; preds = %switch.next4
  call void @runtime.printlock(ptr undef), !dbg !2707
  call void @runtime.printstring(ptr @"runtime$string.96", i64 7, ptr undef), !dbg !2707
  call void @runtime.printnl(ptr undef), !dbg !2707
  call void @runtime.printunlock(ptr undef), !dbg !2707
  br label %switch.done, !dbg !2690

switch.next6:                                     ; preds = %switch.next4
    #dbg_value(i32 %sig, !2687, !DIExpression(), !2708)
  call void @runtime.printlock(ptr undef), !dbg !2709
  call void @runtime.printint32(i32 %sig, ptr undef), !dbg !2709
  call void @runtime.printnl(ptr undef), !dbg !2709
  call void @runtime.printunlock(ptr undef), !dbg !2709
  br label %switch.done, !dbg !2690

if.else:                                          ; preds = %if.done
  call void @runtime.printstring(ptr @"runtime$string.97", i64 20, ptr undef), !dbg !2710
  br label %if.done2, !dbg !2690
}

declare void @raise(i32) #2

; Function Attrs: nounwind
define void @tinygo_signal_handler(i32 %s) #0 !dbg !2711 {
entry:
    #dbg_value(i32 %s, !2713, !DIExpression(), !2714)
    #dbg_value(i32 %s, !2713, !DIExpression(), !2715)
  %shift.overflow = icmp uge i32 %s, 32, !dbg !2716
  %0 = shl i32 1, %s, !dbg !2716
  %shift.result = select i1 %shift.overflow, i32 0, i32 %0, !dbg !2716
  %1 = call i32 @"(*sync/atomic.Uint32).Or"(ptr @runtime.receivedSignals, i32 %shift.result, ptr undef), !dbg !2717
  %2 = call i32 @"(*sync/atomic.Uint32).Swap"(ptr @runtime.signalFutex, i32 1, ptr undef), !dbg !2718
  %3 = icmp eq i32 %2, 0, !dbg !2719
  br i1 %3, label %if.then, label %if.done, !dbg !2720

if.then:                                          ; preds = %entry
  call void @"(*internal/futex.Futex).WakeAll"(ptr @runtime.signalFutex, ptr undef), !dbg !2721
  br label %if.done, !dbg !2720

if.done:                                          ; preds = %if.then, %entry
  ret void, !dbg !2722
}

; Function Attrs: nounwind
define internal i32 @main.parentTgid(ptr dereferenceable_or_null(16) %task, ptr %context) unnamed_addr #0 !dbg !2723 {
entry:
    #dbg_value(ptr %task, !2734, !DIExpression(), !2737)
  %parent = call align 8 ptr @runtime.alloc(i64 8, ptr inttoptr (i64 131 to ptr), ptr undef), !dbg !2738
  %tgid = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2739
    #dbg_value(ptr %task, !2734, !DIExpression(), !2740)
  %0 = icmp eq ptr %task, null, !dbg !2741
  br i1 %0, label %gep.throw, label %gep.next, !dbg !2741

gep.next:                                         ; preds = %entry
  %1 = getelementptr inbounds %main.bpfCoreTaskStruct, ptr %task, i32 0, i32 2, !dbg !2741
  %2 = call i64 @main.bpfProbeReadKernel(ptr %parent, i32 8, ptr %1, ptr undef), !dbg !2742
  %3 = load ptr, ptr %parent, align 8, !dbg !2743
    #dbg_value(ptr %3, !2735, !DIExpression(), !2743)
  %4 = icmp eq ptr %3, null, !dbg !2744
  br i1 %4, label %gep.throw, label %gep.next1, !dbg !2744

gep.next1:                                        ; preds = %gep.next
  %5 = getelementptr inbounds %main.bpfCoreTaskStruct, ptr %3, i32 0, i32 1, !dbg !2744
  %6 = call i64 @main.bpfProbeReadKernel(ptr %tgid, i32 4, ptr %5, ptr undef), !dbg !2745
  %7 = load i32, ptr %tgid, align 4, !dbg !2746
    #dbg_value(i32 %7, !2736, !DIExpression(), !2746)
  ret i32 %7, !dbg !2747

gep.throw:                                        ; preds = %gep.next, %entry
  call void @runtime.nilPanic(ptr undef), !dbg !2741
  unreachable, !dbg !2741
}

declare i64 @main.bpfProbeReadKernel(ptr, i32, ptr, ptr) #2

; Function Attrs: nounwind
define i32 @handle_exec(ptr captures(none) %ctx) #0 !dbg !2748 {
entry:
    #dbg_value(ptr %ctx, !2750, !DIExpression(), !2782)
  %pid = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2783
  %0 = call i64 @main.bpfGetCurrentPidTgid(ptr undef), !dbg !2784
  %1 = lshr i64 %0, 32, !dbg !2785
  %shift.result = select i1 false, i64 0, i64 %1, !dbg !2785
  %2 = trunc i64 %shift.result to i32, !dbg !2786
  store i32 %2, ptr %pid, align 4, !dbg !2783
    #dbg_value(i32 %2, !2751, !DIExpression(), !2783)
  %ts = call align 8 ptr @runtime.alloc(i64 8, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2787
  %3 = call i64 @main.bpfKtimeGetNs(ptr undef), !dbg !2788
  store i64 %3, ptr %ts, align 8, !dbg !2787
    #dbg_value(i64 %3, !2752, !DIExpression(), !2787)
  %4 = call i64 @main.bpfMapUpdateElem(ptr @main.execStart, ptr %pid, ptr %ts, i64 0, ptr undef), !dbg !2789
  %5 = load i64, ptr @main.minDurationNs, align 8, !dbg !2790
    #dbg_value(i64 %5, !2753, !DIExpression(), !2790)
  %6 = icmp ne i64 %5, 0, !dbg !2791
  br i1 %6, label %if.then, label %if.done, !dbg !2792

if.then:                                          ; preds = %entry
  ret i32 0, !dbg !2793

if.done:                                          ; preds = %entry
  %7 = call ptr @main.bpfRingbufReserve(ptr @main.rb, i64 168, i64 0, ptr undef), !dbg !2794
    #dbg_value(ptr %7, !2754, !DIExpression(), !2795)
    #dbg_value(ptr %7, !2754, !DIExpression(), !2796)
  %8 = icmp eq ptr %7, null, !dbg !2797
  br i1 %8, label %if.then1, label %if.done2, !dbg !2792

if.then1:                                         ; preds = %if.done
  ret i32 0, !dbg !2798

if.done2:                                         ; preds = %if.done
    #dbg_value(ptr %7, !2754, !DIExpression(), !2799)
    #dbg_value(ptr %7, !2755, !DIExpression(), !2800)
  %9 = call ptr @main.bpfGetCurrentTask(ptr undef), !dbg !2801
    #dbg_value(ptr %9, !2771, !DIExpression(), !2802)
    #dbg_value(ptr %7, !2755, !DIExpression(), !2803)
  %10 = getelementptr inbounds %main.event, ptr %7, i32 0, i32 6, !dbg !2804
  %11 = icmp eq ptr %10, null, !dbg !2804
  br i1 %11, label %store.throw, label %store.next, !dbg !2804

store.next:                                       ; preds = %if.done2
  store i1 false, ptr %10, align 1, !dbg !2804
    #dbg_value(i1 false, !2772, !DIExpression(), !2804)
    #dbg_value(ptr %7, !2755, !DIExpression(), !2805)
  %12 = load i32, ptr %pid, align 4, !dbg !2806
    #dbg_value(i32 %12, !2751, !DIExpression(), !2806)
  %13 = getelementptr inbounds %main.event, ptr %7, i32 0, i32 0, !dbg !2807
  %14 = icmp eq ptr %13, null, !dbg !2807
  br i1 %14, label %store.throw, label %store.next3, !dbg !2807

store.next3:                                      ; preds = %store.next
  store i32 %12, ptr %13, align 4, !dbg !2807
    #dbg_value(i32 %12, !2773, !DIExpression(), !2807)
    #dbg_value(ptr %7, !2755, !DIExpression(), !2808)
    #dbg_value(ptr %9, !2771, !DIExpression(), !2809)
  %15 = call i32 @main.parentTgid(ptr %9, ptr undef), !dbg !2810
  %16 = getelementptr inbounds %main.event, ptr %7, i32 0, i32 1, !dbg !2811
  %17 = icmp eq ptr %16, null, !dbg !2811
  br i1 %17, label %store.throw, label %store.next4, !dbg !2811

store.next4:                                      ; preds = %store.next3
  store i32 %15, ptr %16, align 4, !dbg !2811
    #dbg_value(i32 %15, !2774, !DIExpression(), !2811)
    #dbg_value(ptr %7, !2755, !DIExpression(), !2812)
  %18 = getelementptr inbounds %main.event, ptr %7, i32 0, i32 4, !dbg !2813
  %19 = call i64 @main.bpfGetCurrentComm(ptr %18, i32 16, ptr undef), !dbg !2814
    #dbg_value(ptr %ctx, !2750, !DIExpression(), !2815)
    #dbg_value(ptr %ctx, !2775, !DIExpression(), !2816)
    #dbg_value(ptr %ctx, !2775, !DIExpression(), !2817)
  %20 = getelementptr inbounds %"internal/task.pseudoAtomic[uint32]", ptr %ctx, i32 0, i32 0, !dbg !2818
  %21 = icmp eq ptr %20, null, !dbg !2818
  br i1 %21, label %store.throw, label %deref.next, !dbg !2818

deref.next:                                       ; preds = %store.next4
  %22 = load i32, ptr %20, align 4, !dbg !2818
  %23 = and i32 %22, 65535, !dbg !2819
  %24 = zext i32 %23 to i64, !dbg !2820
    #dbg_value(i64 %24, !2781, !DIExpression(), !2821)
    #dbg_value(ptr %7, !2755, !DIExpression(), !2822)
  %25 = getelementptr inbounds %main.event, ptr %7, i32 0, i32 5, !dbg !2823
    #dbg_value(ptr %ctx, !2750, !DIExpression(), !2824)
  %26 = ptrtoint ptr %ctx to i64, !dbg !2825
    #dbg_value(i64 %24, !2781, !DIExpression(), !2826)
  %27 = add i64 %26, %24, !dbg !2827
  %28 = inttoptr i64 %27 to ptr, !dbg !2828
  %29 = call i64 @main.bpfProbeReadKernelStr(ptr %25, i32 127, ptr %28, ptr undef), !dbg !2829
    #dbg_value(ptr %7, !2754, !DIExpression(), !2830)
  call void @main.bpfRingbufSubmit(ptr %7, i64 0, ptr undef), !dbg !2831
  ret i32 0, !dbg !2832

store.throw:                                      ; preds = %store.next4, %store.next3, %store.next, %if.done2
  call void @runtime.nilPanic(ptr undef), !dbg !2804
  unreachable, !dbg !2804
}

declare i64 @main.bpfGetCurrentPidTgid(ptr) #2

declare i64 @main.bpfKtimeGetNs(ptr) #2

declare i64 @main.bpfMapUpdateElem(ptr, ptr, ptr, i64, ptr) #2

declare ptr @main.bpfRingbufReserve(ptr, i64, i64, ptr) #2

declare ptr @main.bpfGetCurrentTask(ptr) #2

declare i64 @main.bpfGetCurrentComm(ptr, i32, ptr) #2

declare i64 @main.bpfProbeReadKernelStr(ptr, i32, ptr, ptr) #2

declare void @main.bpfRingbufSubmit(ptr, i64, ptr) #2

; Function Attrs: nounwind
define i32 @handle_exit(ptr captures(none) %ctx) #0 !dbg !2833 {
entry:
    #dbg_value(ptr %ctx, !2835, !DIExpression(), !2851)
  %0 = call i64 @main.bpfGetCurrentPidTgid(ptr undef), !dbg !2852
    #dbg_value(i64 %0, !2836, !DIExpression(), !2853)
  %pid = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2854
    #dbg_value(i64 %0, !2836, !DIExpression(), !2855)
  %1 = lshr i64 %0, 32, !dbg !2856
  %shift.result = select i1 false, i64 0, i64 %1, !dbg !2856
  %2 = trunc i64 %shift.result to i32, !dbg !2857
  store i32 %2, ptr %pid, align 4, !dbg !2854
    #dbg_value(i32 %2, !2837, !DIExpression(), !2854)
    #dbg_value(i64 %0, !2836, !DIExpression(), !2858)
  %3 = trunc i64 %0 to i32, !dbg !2859
    #dbg_value(i32 %3, !2838, !DIExpression(), !2860)
  %4 = load i32, ptr %pid, align 4, !dbg !2861
    #dbg_value(i32 %4, !2837, !DIExpression(), !2861)
    #dbg_value(i32 %3, !2838, !DIExpression(), !2862)
  %5 = icmp ne i32 %4, %3, !dbg !2863
  br i1 %5, label %if.then, label %if.done, !dbg !2864

if.then:                                          ; preds = %entry
  ret i32 0, !dbg !2865

if.done:                                          ; preds = %entry
    #dbg_value(i64 0, !2839, !DIExpression(), !2866)
  %6 = call ptr @main.bpfMapLookupElem(ptr @main.execStart, ptr %pid, ptr undef), !dbg !2867
    #dbg_value(ptr %6, !2840, !DIExpression(), !2868)
    #dbg_value(ptr %6, !2840, !DIExpression(), !2869)
  %7 = icmp ne ptr %6, null, !dbg !2870
  br i1 %7, label %if.then1, label %if.else, !dbg !2864

if.then1:                                         ; preds = %if.done
  %8 = call i64 @main.bpfKtimeGetNs(ptr undef), !dbg !2871
    #dbg_value(ptr %6, !2840, !DIExpression(), !2872)
  %9 = load i64, ptr %6, align 8, !dbg !2873
  %10 = sub i64 %8, %9, !dbg !2874
    #dbg_value(i64 %10, !2839, !DIExpression(), !2875)
  br label %if.done2, !dbg !2864

if.done2:                                         ; preds = %if.else, %if.then1
  %11 = phi i64 [ %10, %if.then1 ], [ 0, %if.else ], !dbg !2866
  %12 = call i64 @main.bpfMapDeleteElem(ptr @main.execStart, ptr %pid, ptr undef), !dbg !2876
  %13 = load i64, ptr @main.minDurationNs, align 8, !dbg !2877
    #dbg_value(i64 %13, !2841, !DIExpression(), !2877)
  %14 = icmp ne i64 %13, 0, !dbg !2878
  br i1 %14, label %cond.true, label %if.done4, !dbg !2864

cond.true:                                        ; preds = %if.done2
    #dbg_value(i64 %11, !2839, !DIExpression(), !2879)
  %15 = load i64, ptr @main.minDurationNs, align 8, !dbg !2880
    #dbg_value(i64 %15, !2841, !DIExpression(), !2880)
  %16 = icmp ult i64 %11, %15, !dbg !2881
  br i1 %16, label %if.then3, label %if.done4, !dbg !2864

if.then3:                                         ; preds = %cond.true
  ret i32 0, !dbg !2882

if.done4:                                         ; preds = %cond.true, %if.done2
  %17 = call ptr @main.bpfRingbufReserve(ptr @main.rb, i64 168, i64 0, ptr undef), !dbg !2883
    #dbg_value(ptr %17, !2842, !DIExpression(), !2884)
    #dbg_value(ptr %17, !2842, !DIExpression(), !2885)
  %18 = icmp eq ptr %17, null, !dbg !2886
  br i1 %18, label %if.then5, label %if.done6, !dbg !2864

if.then5:                                         ; preds = %if.done4
  ret i32 0, !dbg !2887

if.done6:                                         ; preds = %if.done4
    #dbg_value(ptr %17, !2842, !DIExpression(), !2888)
    #dbg_value(ptr %17, !2843, !DIExpression(), !2889)
  %19 = call ptr @main.bpfGetCurrentTask(ptr undef), !dbg !2890
    #dbg_value(ptr %19, !2844, !DIExpression(), !2891)
    #dbg_value(ptr %17, !2843, !DIExpression(), !2892)
  %20 = getelementptr inbounds %main.event, ptr %17, i32 0, i32 6, !dbg !2893
  %21 = icmp eq ptr %20, null, !dbg !2893
  br i1 %21, label %store.throw, label %store.next, !dbg !2893

store.next:                                       ; preds = %if.done6
  store i1 true, ptr %20, align 1, !dbg !2893
    #dbg_value(i1 true, !2845, !DIExpression(), !2893)
    #dbg_value(ptr %17, !2843, !DIExpression(), !2894)
    #dbg_value(i64 %11, !2839, !DIExpression(), !2895)
  %22 = getelementptr inbounds %main.event, ptr %17, i32 0, i32 3, !dbg !2896
  %23 = icmp eq ptr %22, null, !dbg !2896
  br i1 %23, label %store.throw, label %store.next8, !dbg !2896

store.next8:                                      ; preds = %store.next
  store i64 %11, ptr %22, align 8, !dbg !2896
    #dbg_value(i64 %11, !2846, !DIExpression(), !2896)
    #dbg_value(ptr %17, !2843, !DIExpression(), !2897)
  %24 = load i32, ptr %pid, align 4, !dbg !2898
    #dbg_value(i32 %24, !2837, !DIExpression(), !2898)
  %25 = getelementptr inbounds %main.event, ptr %17, i32 0, i32 0, !dbg !2899
  %26 = icmp eq ptr %25, null, !dbg !2899
  br i1 %26, label %store.throw, label %store.next9, !dbg !2899

store.next9:                                      ; preds = %store.next8
  store i32 %24, ptr %25, align 4, !dbg !2899
    #dbg_value(i32 %24, !2847, !DIExpression(), !2899)
    #dbg_value(ptr %17, !2843, !DIExpression(), !2900)
    #dbg_value(ptr %19, !2844, !DIExpression(), !2901)
  %27 = call i32 @main.parentTgid(ptr %19, ptr undef), !dbg !2902
  %28 = getelementptr inbounds %main.event, ptr %17, i32 0, i32 1, !dbg !2903
  %29 = icmp eq ptr %28, null, !dbg !2903
  br i1 %29, label %store.throw, label %store.next10, !dbg !2903

store.next10:                                     ; preds = %store.next9
  store i32 %27, ptr %28, align 4, !dbg !2903
    #dbg_value(i32 %27, !2848, !DIExpression(), !2903)
  %exitCode = call align 4 ptr @runtime.alloc(i64 4, ptr inttoptr (i64 3 to ptr), ptr undef), !dbg !2904
    #dbg_value(ptr %19, !2844, !DIExpression(), !2905)
  %30 = getelementptr inbounds %main.bpfCoreTaskStruct, ptr %19, i32 0, i32 0, !dbg !2906
  %31 = call i64 @main.bpfProbeReadKernel(ptr %exitCode, i32 4, ptr %30, ptr undef), !dbg !2907
    #dbg_value(ptr %17, !2843, !DIExpression(), !2908)
  %32 = load i32, ptr %exitCode, align 4, !dbg !2909
    #dbg_value(i32 %32, !2849, !DIExpression(), !2909)
  %33 = ashr i32 %32, 8, !dbg !2910
  %34 = and i32 %33, 255, !dbg !2911
  %35 = getelementptr inbounds %main.event, ptr %17, i32 0, i32 2, !dbg !2912
  %36 = icmp eq ptr %35, null, !dbg !2912
  br i1 %36, label %store.throw, label %store.next11, !dbg !2912

store.next11:                                     ; preds = %store.next10
  store i32 %34, ptr %35, align 4, !dbg !2912
    #dbg_value(i32 %34, !2850, !DIExpression(), !2912)
    #dbg_value(ptr %17, !2843, !DIExpression(), !2913)
  %37 = getelementptr inbounds %main.event, ptr %17, i32 0, i32 4, !dbg !2914
  %38 = call i64 @main.bpfGetCurrentComm(ptr %37, i32 16, ptr undef), !dbg !2915
    #dbg_value(ptr %17, !2842, !DIExpression(), !2916)
  call void @main.bpfRingbufSubmit(ptr %17, i64 0, ptr undef), !dbg !2917
  ret i32 0, !dbg !2918

if.else:                                          ; preds = %if.done
  %39 = load i64, ptr @main.minDurationNs, align 8, !dbg !2919
    #dbg_value(i64 %39, !2841, !DIExpression(), !2919)
  %40 = icmp ne i64 %39, 0, !dbg !2920
  br i1 %40, label %if.then7, label %if.done2, !dbg !2864

if.then7:                                         ; preds = %if.else
  ret i32 0, !dbg !2921

store.throw:                                      ; preds = %store.next10, %store.next9, %store.next8, %store.next, %if.done6
  call void @runtime.nilPanic(ptr undef), !dbg !2893
  unreachable, !dbg !2893
}

declare ptr @main.bpfMapLookupElem(ptr, ptr, ptr) #2

declare i64 @main.bpfMapDeleteElem(ptr, ptr, ptr) #2

; Function Attrs: nounwind
define internal void @main.main(ptr %context) #0 !dbg !2922 {
entry:
  ret void, !dbg !2923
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

!llvm.dbg.cu = !{!187, !189, !230, !231, !232, !248, !270, !469, !485, !1307, !1318, !1331, !1332, !1859, !1861, !1862}
!llvm.ident = !{!1863}
!llvm.module.flags = !{!1864, !1865}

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
!173 = distinct !DIGlobalVariable(name: "main.execStart", linkageName: "main.execStart", scope: !174, file: !174, line: 45, type: !175, isLocal: false, isDefinition: true, align: 32)
!174 = !DIFile(filename: "bootstrap.go", directory: "/Users/kseneker/repos/kyleseneker/tinybpf/examples/bootstrap/bpf")
!175 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfMapDef", baseType: !176)
!176 = !DICompositeType(tag: DW_TAG_structure_type, size: 160, align: 32, elements: !177)
!177 = !{!178, !179, !180, !181, !182}
!178 = !DIDerivedType(tag: DW_TAG_member, name: "Type", baseType: !32, size: 32, align: 32)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "KeySize", baseType: !32, size: 32, align: 32, offset: 32)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "ValueSize", baseType: !32, size: 32, align: 32, offset: 64)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "MaxEntries", baseType: !32, size: 32, align: 32, offset: 96)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "MapFlags", baseType: !32, size: 32, align: 32, offset: 128)
!183 = !DIGlobalVariableExpression(var: !184, expr: !DIExpression())
!184 = distinct !DIGlobalVariable(name: "main.rb", linkageName: "main.rb", scope: !174, file: !174, line: 53, type: !175, isLocal: false, isDefinition: true, align: 32)
!185 = !DIGlobalVariableExpression(var: !186, expr: !DIExpression())
!186 = distinct !DIGlobalVariable(name: "main.minDurationNs", linkageName: "main.minDurationNs", scope: !174, file: !174, line: 59, type: !11, isLocal: false, isDefinition: true, align: 64)
!187 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!188 = !DIFile(filename: "<unknown>", directory: "")
!189 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !190)
!190 = !{!191, !47, !39, !197, !202, !205, !210, !215, !220, !225}
!191 = !DIGlobalVariableExpression(var: !192, expr: !DIExpression())
!192 = distinct !DIGlobalVariable(scope: null, file: !193, line: 1, type: !194, isLocal: true, isDefinition: true)
!193 = !DIFile(filename: "value.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/sync/atomic")
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 424, align: 8, elements: !195)
!195 = !{!196}
!196 = !DISubrange(count: 53, lowerBound: 0)
!197 = !DIGlobalVariableExpression(var: !198, expr: !DIExpression())
!198 = distinct !DIGlobalVariable(scope: null, file: !193, line: 1, type: !199, isLocal: true, isDefinition: true)
!199 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 480, align: 8, elements: !200)
!200 = !{!201}
!201 = !DISubrange(count: 60, lowerBound: 0)
!202 = !DIGlobalVariableExpression(var: !203, expr: !DIExpression())
!203 = distinct !DIGlobalVariable(name: "sync/atomic.firstStoreInProgress", linkageName: "sync/atomic.firstStoreInProgress", scope: !193, file: !193, line: 42, type: !204, isLocal: false, isDefinition: true, align: 8)
!204 = !DIBasicType(name: "byte", size: 8, encoding: DW_ATE_unsigned)
!205 = !DIGlobalVariableExpression(var: !206, expr: !DIExpression())
!206 = distinct !DIGlobalVariable(scope: null, file: !193, line: 1, type: !207, isLocal: true, isDefinition: true)
!207 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 560, align: 8, elements: !208)
!208 = !{!209}
!209 = !DISubrange(count: 70, lowerBound: 0)
!210 = !DIGlobalVariableExpression(var: !211, expr: !DIExpression())
!211 = distinct !DIGlobalVariable(scope: null, file: !193, line: 1, type: !212, isLocal: true, isDefinition: true)
!212 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 336, align: 8, elements: !213)
!213 = !{!214}
!214 = !DISubrange(count: 42, lowerBound: 0)
!215 = !DIGlobalVariableExpression(var: !216, expr: !DIExpression())
!216 = distinct !DIGlobalVariable(scope: null, file: !193, line: 1, type: !217, isLocal: true, isDefinition: true)
!217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 472, align: 8, elements: !218)
!218 = !{!219}
!219 = !DISubrange(count: 59, lowerBound: 0)
!220 = !DIGlobalVariableExpression(var: !221, expr: !DIExpression())
!221 = distinct !DIGlobalVariable(scope: null, file: !193, line: 1, type: !222, isLocal: true, isDefinition: true)
!222 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 328, align: 8, elements: !223)
!223 = !{!224}
!224 = !DISubrange(count: 41, lowerBound: 0)
!225 = !DIGlobalVariableExpression(var: !226, expr: !DIExpression())
!226 = distinct !DIGlobalVariable(scope: null, file: !193, line: 1, type: !227, isLocal: true, isDefinition: true)
!227 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 464, align: 8, elements: !228)
!228 = !{!229}
!229 = !DISubrange(count: 58, lowerBound: 0)
!230 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!231 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!232 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !233)
!233 = !{!234, !240, !242, !244, !246}
!234 = !DIGlobalVariableExpression(var: !235, expr: !DIExpression())
!235 = distinct !DIGlobalVariable(scope: null, file: !236, line: 12, type: !237, isLocal: true, isDefinition: true)
!236 = !DIFile(filename: "itoa.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/itoa")
!237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 8, align: 8, elements: !238)
!238 = !{!239}
!239 = !DISubrange(count: 1, lowerBound: 0)
!240 = !DIGlobalVariableExpression(var: !241, expr: !DIExpression())
!241 = distinct !DIGlobalVariable(scope: null, file: !236, line: 20, type: !237, isLocal: true, isDefinition: true)
!242 = !DIGlobalVariableExpression(var: !243, expr: !DIExpression())
!243 = distinct !DIGlobalVariable(scope: null, file: !236, line: 40, type: !109, isLocal: true, isDefinition: true)
!244 = !DIGlobalVariableExpression(var: !245, expr: !DIExpression())
!245 = distinct !DIGlobalVariable(scope: null, file: !236, line: 46, type: !130, isLocal: true, isDefinition: true)
!246 = !DIGlobalVariableExpression(var: !247, expr: !DIExpression())
!247 = distinct !DIGlobalVariable(scope: null, file: !236, line: 51, type: !130, isLocal: true, isDefinition: true)
!248 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !249)
!249 = !{!250, !256, !259, !268}
!250 = !DIGlobalVariableExpression(var: !251, expr: !DIExpression())
!251 = distinct !DIGlobalVariable(name: "math/bits.deBruijn32tab", linkageName: "math/bits.deBruijn32tab", scope: !252, file: !252, line: 44, type: !253, isLocal: false, isDefinition: true, align: 8)
!252 = !DIFile(filename: "bits.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math/bits")
!253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !204, size: 256, align: 8, elements: !254)
!254 = !{!255}
!255 = !DISubrange(count: 32, lowerBound: 0)
!256 = !DIGlobalVariableExpression(var: !257, expr: !DIExpression())
!257 = distinct !DIGlobalVariable(name: "math/bits.deBruijn64tab", linkageName: "math/bits.deBruijn64tab", scope: !252, file: !252, line: 51, type: !258, isLocal: false, isDefinition: true, align: 8)
!258 = !DICompositeType(tag: DW_TAG_array_type, baseType: !204, size: 512, align: 8, elements: !104)
!259 = !DIGlobalVariableExpression(var: !260, expr: !DIExpression())
!260 = distinct !DIGlobalVariable(name: "math/bits.overflowError", linkageName: "runtime.overflowError", scope: !261, file: !261, line: 12, type: !262, isLocal: false, isDefinition: true, align: 64)
!261 = !DIFile(filename: "bits_errors.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math/bits")
!262 = !DIDerivedType(tag: DW_TAG_typedef, name: "error", baseType: !263)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime._interface", baseType: !264)
!264 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !265)
!265 = !{!266, !267}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "typecode", baseType: !9, size: 64, align: 64)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "value", baseType: !9, size: 64, align: 64, offset: 64)
!268 = !DIGlobalVariableExpression(var: !269, expr: !DIExpression())
!269 = distinct !DIGlobalVariable(name: "math/bits.divideError", linkageName: "runtime.divideError", scope: !261, file: !261, line: 15, type: !262, isLocal: false, isDefinition: true, align: 64)
!270 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !271)
!271 = !{!272, !277, !282, !287, !291, !293, !295, !297, !299, !301, !303, !305, !307, !309, !311, !313, !315, !317, !319, !321, !324, !326, !328, !330, !332, !334, !336, !338, !340, !342, !344, !346, !348, !350, !352, !354, !360, !362, !364, !369, !371, !373, !375, !379, !384, !387, !390, !392, !396, !398, !401, !403, !407, !411, !413, !415, !418, !421, !423, !425, !427, !429, !431, !433, !435, !437, !439, !441, !443, !445, !447, !449, !451, !453, !455, !457, !459, !461, !463, !465, !467}
!272 = !DIGlobalVariableExpression(var: !273, expr: !DIExpression())
!273 = distinct !DIGlobalVariable(name: "math._gamP", linkageName: "math._gamP", scope: !274, file: !274, line: 66, type: !275, isLocal: false, isDefinition: true, align: 64)
!274 = !DIFile(filename: "gamma.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!275 = !DICompositeType(tag: DW_TAG_array_type, baseType: !276, size: 448, align: 64, elements: !97)
!276 = !DIBasicType(name: "float64", size: 64, encoding: DW_ATE_float)
!277 = !DIGlobalVariableExpression(var: !278, expr: !DIExpression())
!278 = distinct !DIGlobalVariable(name: "math._gamQ", linkageName: "math._gamQ", scope: !274, file: !274, line: 75, type: !279, isLocal: false, isDefinition: true, align: 64)
!279 = !DICompositeType(tag: DW_TAG_array_type, baseType: !276, size: 512, align: 64, elements: !280)
!280 = !{!281}
!281 = !DISubrange(count: 8, lowerBound: 0)
!282 = !DIGlobalVariableExpression(var: !283, expr: !DIExpression())
!283 = distinct !DIGlobalVariable(name: "math._gamS", linkageName: "math._gamS", scope: !274, file: !274, line: 85, type: !284, isLocal: false, isDefinition: true, align: 64)
!284 = !DICompositeType(tag: DW_TAG_array_type, baseType: !276, size: 320, align: 64, elements: !285)
!285 = !{!286}
!286 = !DISubrange(count: 5, lowerBound: 0)
!287 = !DIGlobalVariableExpression(var: !288, expr: !DIExpression())
!288 = distinct !DIGlobalVariable(name: "math.p0R8", linkageName: "math.p0R8", scope: !289, file: !289, line: 240, type: !290, isLocal: false, isDefinition: true, align: 64)
!289 = !DIFile(filename: "j0.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!290 = !DICompositeType(tag: DW_TAG_array_type, baseType: !276, size: 384, align: 64, elements: !124)
!291 = !DIGlobalVariableExpression(var: !292, expr: !DIExpression())
!292 = distinct !DIGlobalVariable(name: "math.p0S8", linkageName: "math.p0S8", scope: !289, file: !289, line: 248, type: !284, isLocal: false, isDefinition: true, align: 64)
!293 = !DIGlobalVariableExpression(var: !294, expr: !DIExpression())
!294 = distinct !DIGlobalVariable(name: "math.p0R5", linkageName: "math.p0R5", scope: !289, file: !289, line: 257, type: !290, isLocal: false, isDefinition: true, align: 64)
!295 = !DIGlobalVariableExpression(var: !296, expr: !DIExpression())
!296 = distinct !DIGlobalVariable(name: "math.p0S5", linkageName: "math.p0S5", scope: !289, file: !289, line: 265, type: !284, isLocal: false, isDefinition: true, align: 64)
!297 = !DIGlobalVariableExpression(var: !298, expr: !DIExpression())
!298 = distinct !DIGlobalVariable(name: "math.p0R3", linkageName: "math.p0R3", scope: !289, file: !289, line: 274, type: !290, isLocal: false, isDefinition: true, align: 64)
!299 = !DIGlobalVariableExpression(var: !300, expr: !DIExpression())
!300 = distinct !DIGlobalVariable(name: "math.p0S3", linkageName: "math.p0S3", scope: !289, file: !289, line: 282, type: !284, isLocal: false, isDefinition: true, align: 64)
!301 = !DIGlobalVariableExpression(var: !302, expr: !DIExpression())
!302 = distinct !DIGlobalVariable(name: "math.p0R2", linkageName: "math.p0R2", scope: !289, file: !289, line: 291, type: !290, isLocal: false, isDefinition: true, align: 64)
!303 = !DIGlobalVariableExpression(var: !304, expr: !DIExpression())
!304 = distinct !DIGlobalVariable(name: "math.p0S2", linkageName: "math.p0S2", scope: !289, file: !289, line: 299, type: !284, isLocal: false, isDefinition: true, align: 64)
!305 = !DIGlobalVariableExpression(var: !306, expr: !DIExpression())
!306 = distinct !DIGlobalVariable(name: "math.q0R8", linkageName: "math.q0R8", scope: !289, file: !289, line: 339, type: !290, isLocal: false, isDefinition: true, align: 64)
!307 = !DIGlobalVariableExpression(var: !308, expr: !DIExpression())
!308 = distinct !DIGlobalVariable(name: "math.q0S8", linkageName: "math.q0S8", scope: !289, file: !289, line: 347, type: !290, isLocal: false, isDefinition: true, align: 64)
!309 = !DIGlobalVariableExpression(var: !310, expr: !DIExpression())
!310 = distinct !DIGlobalVariable(name: "math.q0R5", linkageName: "math.q0R5", scope: !289, file: !289, line: 357, type: !290, isLocal: false, isDefinition: true, align: 64)
!311 = !DIGlobalVariableExpression(var: !312, expr: !DIExpression())
!312 = distinct !DIGlobalVariable(name: "math.q0S5", linkageName: "math.q0S5", scope: !289, file: !289, line: 365, type: !290, isLocal: false, isDefinition: true, align: 64)
!313 = !DIGlobalVariableExpression(var: !314, expr: !DIExpression())
!314 = distinct !DIGlobalVariable(name: "math.q0R3", linkageName: "math.q0R3", scope: !289, file: !289, line: 375, type: !290, isLocal: false, isDefinition: true, align: 64)
!315 = !DIGlobalVariableExpression(var: !316, expr: !DIExpression())
!316 = distinct !DIGlobalVariable(name: "math.q0S3", linkageName: "math.q0S3", scope: !289, file: !289, line: 383, type: !290, isLocal: false, isDefinition: true, align: 64)
!317 = !DIGlobalVariableExpression(var: !318, expr: !DIExpression())
!318 = distinct !DIGlobalVariable(name: "math.q0R2", linkageName: "math.q0R2", scope: !289, file: !289, line: 393, type: !290, isLocal: false, isDefinition: true, align: 64)
!319 = !DIGlobalVariableExpression(var: !320, expr: !DIExpression())
!320 = distinct !DIGlobalVariable(name: "math.q0S2", linkageName: "math.q0S2", scope: !289, file: !289, line: 401, type: !290, isLocal: false, isDefinition: true, align: 64)
!321 = !DIGlobalVariableExpression(var: !322, expr: !DIExpression())
!322 = distinct !DIGlobalVariable(name: "math.p1R8", linkageName: "math.p1R8", scope: !323, file: !323, line: 235, type: !290, isLocal: false, isDefinition: true, align: 64)
!323 = !DIFile(filename: "j1.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!324 = !DIGlobalVariableExpression(var: !325, expr: !DIExpression())
!325 = distinct !DIGlobalVariable(name: "math.p1S8", linkageName: "math.p1S8", scope: !323, file: !323, line: 243, type: !284, isLocal: false, isDefinition: true, align: 64)
!326 = !DIGlobalVariableExpression(var: !327, expr: !DIExpression())
!327 = distinct !DIGlobalVariable(name: "math.p1R5", linkageName: "math.p1R5", scope: !323, file: !323, line: 252, type: !290, isLocal: false, isDefinition: true, align: 64)
!328 = !DIGlobalVariableExpression(var: !329, expr: !DIExpression())
!329 = distinct !DIGlobalVariable(name: "math.p1S5", linkageName: "math.p1S5", scope: !323, file: !323, line: 260, type: !284, isLocal: false, isDefinition: true, align: 64)
!330 = !DIGlobalVariableExpression(var: !331, expr: !DIExpression())
!331 = distinct !DIGlobalVariable(name: "math.p1R3", linkageName: "math.p1R3", scope: !323, file: !323, line: 269, type: !290, isLocal: false, isDefinition: true, align: 64)
!332 = !DIGlobalVariableExpression(var: !333, expr: !DIExpression())
!333 = distinct !DIGlobalVariable(name: "math.p1S3", linkageName: "math.p1S3", scope: !323, file: !323, line: 277, type: !284, isLocal: false, isDefinition: true, align: 64)
!334 = !DIGlobalVariableExpression(var: !335, expr: !DIExpression())
!335 = distinct !DIGlobalVariable(name: "math.p1R2", linkageName: "math.p1R2", scope: !323, file: !323, line: 286, type: !290, isLocal: false, isDefinition: true, align: 64)
!336 = !DIGlobalVariableExpression(var: !337, expr: !DIExpression())
!337 = distinct !DIGlobalVariable(name: "math.p1S2", linkageName: "math.p1S2", scope: !323, file: !323, line: 294, type: !284, isLocal: false, isDefinition: true, align: 64)
!338 = !DIGlobalVariableExpression(var: !339, expr: !DIExpression())
!339 = distinct !DIGlobalVariable(name: "math.q1R8", linkageName: "math.q1R8", scope: !323, file: !323, line: 334, type: !290, isLocal: false, isDefinition: true, align: 64)
!340 = !DIGlobalVariableExpression(var: !341, expr: !DIExpression())
!341 = distinct !DIGlobalVariable(name: "math.q1S8", linkageName: "math.q1S8", scope: !323, file: !323, line: 342, type: !290, isLocal: false, isDefinition: true, align: 64)
!342 = !DIGlobalVariableExpression(var: !343, expr: !DIExpression())
!343 = distinct !DIGlobalVariable(name: "math.q1R5", linkageName: "math.q1R5", scope: !323, file: !323, line: 352, type: !290, isLocal: false, isDefinition: true, align: 64)
!344 = !DIGlobalVariableExpression(var: !345, expr: !DIExpression())
!345 = distinct !DIGlobalVariable(name: "math.q1S5", linkageName: "math.q1S5", scope: !323, file: !323, line: 360, type: !290, isLocal: false, isDefinition: true, align: 64)
!346 = !DIGlobalVariableExpression(var: !347, expr: !DIExpression())
!347 = distinct !DIGlobalVariable(name: "math.q1R3", linkageName: "math.q1R3", scope: !323, file: !323, line: 370, type: !290, isLocal: false, isDefinition: true, align: 64)
!348 = !DIGlobalVariableExpression(var: !349, expr: !DIExpression())
!349 = distinct !DIGlobalVariable(name: "math.q1S3", linkageName: "math.q1S3", scope: !323, file: !323, line: 378, type: !290, isLocal: false, isDefinition: true, align: 64)
!350 = !DIGlobalVariableExpression(var: !351, expr: !DIExpression())
!351 = distinct !DIGlobalVariable(name: "math.q1R2", linkageName: "math.q1R2", scope: !323, file: !323, line: 388, type: !290, isLocal: false, isDefinition: true, align: 64)
!352 = !DIGlobalVariableExpression(var: !353, expr: !DIExpression())
!353 = distinct !DIGlobalVariable(name: "math.q1S2", linkageName: "math.q1S2", scope: !323, file: !323, line: 396, type: !290, isLocal: false, isDefinition: true, align: 64)
!354 = !DIGlobalVariableExpression(var: !355, expr: !DIExpression())
!355 = distinct !DIGlobalVariable(name: "math._lgamA", linkageName: "math._lgamA", scope: !356, file: !356, line: 91, type: !357, isLocal: false, isDefinition: true, align: 64)
!356 = !DIFile(filename: "lgamma.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!357 = !DICompositeType(tag: DW_TAG_array_type, baseType: !276, size: 768, align: 64, elements: !358)
!358 = !{!359}
!359 = !DISubrange(count: 12, lowerBound: 0)
!360 = !DIGlobalVariableExpression(var: !361, expr: !DIExpression())
!361 = distinct !DIGlobalVariable(name: "math._lgamR", linkageName: "math._lgamR", scope: !356, file: !356, line: 105, type: !275, isLocal: false, isDefinition: true, align: 64)
!362 = !DIGlobalVariableExpression(var: !363, expr: !DIExpression())
!363 = distinct !DIGlobalVariable(name: "math._lgamS", linkageName: "math._lgamS", scope: !356, file: !356, line: 114, type: !275, isLocal: false, isDefinition: true, align: 64)
!364 = !DIGlobalVariableExpression(var: !365, expr: !DIExpression())
!365 = distinct !DIGlobalVariable(name: "math._lgamT", linkageName: "math._lgamT", scope: !356, file: !356, line: 123, type: !366, isLocal: false, isDefinition: true, align: 64)
!366 = !DICompositeType(tag: DW_TAG_array_type, baseType: !276, size: 960, align: 64, elements: !367)
!367 = !{!368}
!368 = !DISubrange(count: 15, lowerBound: 0)
!369 = !DIGlobalVariableExpression(var: !370, expr: !DIExpression())
!370 = distinct !DIGlobalVariable(name: "math._lgamU", linkageName: "math._lgamU", scope: !356, file: !356, line: 140, type: !290, isLocal: false, isDefinition: true, align: 64)
!371 = !DIGlobalVariableExpression(var: !372, expr: !DIExpression())
!372 = distinct !DIGlobalVariable(name: "math._lgamV", linkageName: "math._lgamV", scope: !356, file: !356, line: 148, type: !290, isLocal: false, isDefinition: true, align: 64)
!373 = !DIGlobalVariableExpression(var: !374, expr: !DIExpression())
!374 = distinct !DIGlobalVariable(name: "math._lgamW", linkageName: "math._lgamW", scope: !356, file: !356, line: 156, type: !275, isLocal: false, isDefinition: true, align: 64)
!375 = !DIGlobalVariableExpression(var: !376, expr: !DIExpression())
!376 = distinct !DIGlobalVariable(name: "math.pow10tab", linkageName: "math.pow10tab", scope: !377, file: !377, line: 8, type: !378, isLocal: false, isDefinition: true, align: 64)
!377 = !DIFile(filename: "pow10.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!378 = !DICompositeType(tag: DW_TAG_array_type, baseType: !276, size: 2048, align: 64, elements: !254)
!379 = !DIGlobalVariableExpression(var: !380, expr: !DIExpression())
!380 = distinct !DIGlobalVariable(name: "math.pow10postab32", linkageName: "math.pow10postab32", scope: !377, file: !377, line: 16, type: !381, isLocal: false, isDefinition: true, align: 64)
!381 = !DICompositeType(tag: DW_TAG_array_type, baseType: !276, size: 640, align: 64, elements: !382)
!382 = !{!383}
!383 = !DISubrange(count: 10, lowerBound: 0)
!384 = !DIGlobalVariableExpression(var: !385, expr: !DIExpression())
!385 = distinct !DIGlobalVariable(name: "math.pow10negtab32", linkageName: "math.pow10negtab32", scope: !377, file: !377, line: 21, type: !386, isLocal: false, isDefinition: true, align: 64)
!386 = !DICompositeType(tag: DW_TAG_array_type, baseType: !276, size: 704, align: 64, elements: !58)
!387 = !DIGlobalVariableExpression(var: !388, expr: !DIExpression())
!388 = distinct !DIGlobalVariable(name: "math._sin", linkageName: "math._sin", scope: !389, file: !389, line: 93, type: !290, isLocal: false, isDefinition: true, align: 64)
!389 = !DIFile(filename: "sin.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!390 = !DIGlobalVariableExpression(var: !391, expr: !DIExpression())
!391 = distinct !DIGlobalVariable(name: "math._cos", linkageName: "math._cos", scope: !389, file: !389, line: 103, type: !290, isLocal: false, isDefinition: true, align: 64)
!392 = !DIGlobalVariableExpression(var: !393, expr: !DIExpression())
!393 = distinct !DIGlobalVariable(name: "math._tanP", linkageName: "math._tanP", scope: !394, file: !394, line: 63, type: !395, isLocal: false, isDefinition: true, align: 64)
!394 = !DIFile(filename: "tan.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!395 = !DICompositeType(tag: DW_TAG_array_type, baseType: !276, size: 192, align: 64, elements: !110)
!396 = !DIGlobalVariableExpression(var: !397, expr: !DIExpression())
!397 = distinct !DIGlobalVariable(name: "math._tanQ", linkageName: "math._tanQ", scope: !394, file: !394, line: 68, type: !284, isLocal: false, isDefinition: true, align: 64)
!398 = !DIGlobalVariableExpression(var: !399, expr: !DIExpression())
!399 = distinct !DIGlobalVariable(name: "math.tanhP", linkageName: "math.tanhP", scope: !400, file: !400, line: 57, type: !395, isLocal: false, isDefinition: true, align: 64)
!400 = !DIFile(filename: "tanh.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!401 = !DIGlobalVariableExpression(var: !402, expr: !DIExpression())
!402 = distinct !DIGlobalVariable(name: "math.tanhQ", linkageName: "math.tanhQ", scope: !400, file: !400, line: 62, type: !395, isLocal: false, isDefinition: true, align: 64)
!403 = !DIGlobalVariableExpression(var: !404, expr: !DIExpression())
!404 = distinct !DIGlobalVariable(name: "math.mPi4", linkageName: "math.mPi4", scope: !405, file: !405, line: 81, type: !406, isLocal: false, isDefinition: true, align: 64)
!405 = !DIFile(filename: "trig_reduce.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!406 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 1280, align: 64, elements: !142)
!407 = !DIGlobalVariableExpression(var: !408, expr: !DIExpression())
!408 = distinct !DIGlobalVariable(scope: null, file: !409, line: 1, type: !410, isLocal: true, isDefinition: true)
!409 = !DIFile(filename: "hypot_noasm.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!410 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 120, align: 8, elements: !367)
!411 = !DIGlobalVariableExpression(var: !412, expr: !DIExpression())
!412 = distinct !DIGlobalVariable(name: "type *string", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!413 = !DIGlobalVariableExpression(var: !414, expr: !DIExpression())
!414 = distinct !DIGlobalVariable(name: "type string", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!415 = !DIGlobalVariableExpression(var: !416, expr: !DIExpression())
!416 = distinct !DIGlobalVariable(scope: null, file: !417, line: 1, type: !410, isLocal: true, isDefinition: true)
!417 = !DIFile(filename: "log_stub.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!418 = !DIGlobalVariableExpression(var: !419, expr: !DIExpression())
!419 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!420 = !DIFile(filename: "stubs.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/math")
!421 = !DIGlobalVariableExpression(var: !422, expr: !DIExpression())
!422 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!423 = !DIGlobalVariableExpression(var: !424, expr: !DIExpression())
!424 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!425 = !DIGlobalVariableExpression(var: !426, expr: !DIExpression())
!426 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!427 = !DIGlobalVariableExpression(var: !428, expr: !DIExpression())
!428 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!429 = !DIGlobalVariableExpression(var: !430, expr: !DIExpression())
!430 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!431 = !DIGlobalVariableExpression(var: !432, expr: !DIExpression())
!432 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!433 = !DIGlobalVariableExpression(var: !434, expr: !DIExpression())
!434 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!435 = !DIGlobalVariableExpression(var: !436, expr: !DIExpression())
!436 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!437 = !DIGlobalVariableExpression(var: !438, expr: !DIExpression())
!438 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!439 = !DIGlobalVariableExpression(var: !440, expr: !DIExpression())
!440 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!441 = !DIGlobalVariableExpression(var: !442, expr: !DIExpression())
!442 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!443 = !DIGlobalVariableExpression(var: !444, expr: !DIExpression())
!444 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!445 = !DIGlobalVariableExpression(var: !446, expr: !DIExpression())
!446 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!447 = !DIGlobalVariableExpression(var: !448, expr: !DIExpression())
!448 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!449 = !DIGlobalVariableExpression(var: !450, expr: !DIExpression())
!450 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!451 = !DIGlobalVariableExpression(var: !452, expr: !DIExpression())
!452 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!453 = !DIGlobalVariableExpression(var: !454, expr: !DIExpression())
!454 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!455 = !DIGlobalVariableExpression(var: !456, expr: !DIExpression())
!456 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!457 = !DIGlobalVariableExpression(var: !458, expr: !DIExpression())
!458 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!459 = !DIGlobalVariableExpression(var: !460, expr: !DIExpression())
!460 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!461 = !DIGlobalVariableExpression(var: !462, expr: !DIExpression())
!462 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!463 = !DIGlobalVariableExpression(var: !464, expr: !DIExpression())
!464 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!465 = !DIGlobalVariableExpression(var: !466, expr: !DIExpression())
!466 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!467 = !DIGlobalVariableExpression(var: !468, expr: !DIExpression())
!468 = distinct !DIGlobalVariable(scope: null, file: !420, line: 1, type: !410, isLocal: true, isDefinition: true)
!469 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !470)
!470 = !{!471, !477}
!471 = !DIGlobalVariableExpression(var: !472, expr: !DIExpression())
!472 = distinct !DIGlobalVariable(name: "unicode/utf8.first", linkageName: "unicode/utf8.first", scope: !473, file: !473, line: 71, type: !474, isLocal: false, isDefinition: true, align: 8)
!473 = !DIFile(filename: "utf8.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/unicode/utf8")
!474 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 2048, align: 8, elements: !475)
!475 = !{!476}
!476 = !DISubrange(count: 256, lowerBound: 0)
!477 = !DIGlobalVariableExpression(var: !478, expr: !DIExpression())
!478 = distinct !DIGlobalVariable(name: "unicode/utf8.acceptRanges", linkageName: "unicode/utf8.acceptRanges", scope: !473, file: !473, line: 100, type: !479, isLocal: false, isDefinition: true, align: 8)
!479 = !DICompositeType(tag: DW_TAG_array_type, baseType: !480, size: 256, align: 8, elements: !131)
!480 = !DIDerivedType(tag: DW_TAG_typedef, name: "unicode/utf8.acceptRange", baseType: !481)
!481 = !DICompositeType(tag: DW_TAG_structure_type, size: 16, align: 8, elements: !482)
!482 = !{!483, !484}
!483 = !DIDerivedType(tag: DW_TAG_member, name: "lo", baseType: !19, size: 8, align: 8)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "hi", baseType: !19, size: 8, align: 8, offset: 8)
!485 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !486)
!486 = !{!487, !491, !494, !507, !509, !511, !514, !516, !518, !520, !522, !524, !527, !529, !531, !533, !535, !537, !540, !542, !544, !546, !554, !559, !561, !566, !568, !582, !584, !600, !612, !617, !619, !621, !623, !625, !627, !629, !631, !633, !635, !637, !639, !641, !643, !645, !647, !649, !652, !654, !656, !658, !660, !665, !667, !669, !677, !683, !693, !695, !700, !702, !704, !706, !708, !710, !712, !714, !716, !718, !720, !722, !724, !726, !728, !730, !732, !735, !737, !739, !741, !743, !745, !747, !749, !751, !753, !755, !757, !762, !767, !772, !777, !780, !782, !788, !793, !795, !797, !799, !801, !803, !805, !807, !809, !811, !813, !815, !817, !819, !821, !823, !825, !827, !829, !831, !833, !835, !837, !839, !841, !843, !845, !847, !849, !851, !853, !855, !857, !859, !861, !863, !865, !867, !869, !871, !873, !875, !886, !891, !893, !895, !897, !899, !901, !903, !905, !916, !918, !920, !923, !925, !927, !929, !931, !933, !935, !937, !939, !941, !943, !945, !947, !949, !951, !953, !955, !957, !959, !961, !963, !965, !967, !972, !974, !976, !978, !980, !982, !984, !986, !988, !990, !992, !994, !996, !998, !1000, !1002, !1004, !1006, !1008, !1010, !1012, !1017, !1019, !1021, !1026, !1028, !1030, !1032, !1034, !1036, !1041, !1043, !1045, !1047, !1053, !1055, !1057, !1059, !1061, !1063, !1065, !1067, !1069, !1071, !1073, !1075, !1077, !1079, !1081, !1083, !1088, !1090, !1093, !1098, !1101, !1103, !1105, !1110, !1112, !1114, !1116, !1118, !1123, !1125, !1130, !1132, !1134, !1136, !1141, !1143, !1145, !1147, !1152, !1154, !1156, !1158, !1160, !1165, !1170, !1175, !1177, !1182, !1184, !1189, !1191, !1193, !1195, !1197, !1199, !1201, !1203, !1205, !1207, !1209, !1211, !1213, !1215, !1217, !1219, !1221, !1223, !1225, !1230, !1232, !1237, !1239, !1241, !1243, !1245, !1247, !1252, !1254, !1256, !1258, !1260, !1262, !1264, !1266, !1268, !1270, !1272, !1277, !1279, !1281, !1283, !1285, !1290, !1292, !1294, !1296, !1298, !1300, !1302, !1305}
!487 = !DIGlobalVariableExpression(var: !488, expr: !DIExpression())
!488 = distinct !DIGlobalVariable(name: "internal/reflectlite.errSyntax", linkageName: "internal/reflectlite.errSyntax", scope: !489, file: !489, line: 12, type: !490, isLocal: false, isDefinition: true, align: 8)
!489 = !DIFile(filename: "strconv.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/reflectlite")
!490 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/reflectlite.badSyntax", baseType: !14)
!491 = !DIGlobalVariableExpression(var: !492, expr: !DIExpression())
!492 = distinct !DIGlobalVariable(scope: null, file: !493, type: !74, isLocal: true, isDefinition: true)
!493 = !DIFile(filename: "", directory: "")
!494 = !DIGlobalVariableExpression(var: !495, expr: !DIExpression())
!495 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeElem", linkageName: "internal/reflectlite.errTypeElem", scope: !496, file: !496, line: 422, type: !497, isLocal: false, isDefinition: true, align: 64)
!496 = !DIFile(filename: "type.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/reflectlite")
!497 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !498, size: 64, align: 64, dwarfAddressSpace: 0)
!498 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/reflectlite.TypeError", baseType: !499)
!499 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !500)
!500 = !{!501}
!501 = !DIDerivedType(tag: DW_TAG_member, name: "Method", baseType: !502, size: 128, align: 64)
!502 = !DICompositeType(tag: DW_TAG_structure_type, name: "string", size: 128, align: 64, elements: !503)
!503 = !{!504, !506}
!504 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", baseType: !505, size: 64, align: 64)
!505 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64, align: 64, dwarfAddressSpace: 0)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "len", baseType: !38, size: 64, align: 64, offset: 64)
!507 = !DIGlobalVariableExpression(var: !508, expr: !DIExpression())
!508 = distinct !DIGlobalVariable(scope: null, file: !493, type: !109, isLocal: true, isDefinition: true)
!509 = !DIGlobalVariableExpression(var: !510, expr: !DIExpression())
!510 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeKey", linkageName: "internal/reflectlite.errTypeKey", scope: !496, file: !496, line: 423, type: !497, isLocal: false, isDefinition: true, align: 64)
!511 = !DIGlobalVariableExpression(var: !512, expr: !DIExpression())
!512 = distinct !DIGlobalVariable(scope: null, file: !493, type: !513, isLocal: true, isDefinition: true)
!513 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 40, align: 8, elements: !285)
!514 = !DIGlobalVariableExpression(var: !515, expr: !DIExpression())
!515 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeField", linkageName: "internal/reflectlite.errTypeField", scope: !496, file: !496, line: 424, type: !497, isLocal: false, isDefinition: true, align: 64)
!516 = !DIGlobalVariableExpression(var: !517, expr: !DIExpression())
!517 = distinct !DIGlobalVariable(scope: null, file: !493, type: !74, isLocal: true, isDefinition: true)
!518 = !DIGlobalVariableExpression(var: !519, expr: !DIExpression())
!519 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeBits", linkageName: "internal/reflectlite.errTypeBits", scope: !496, file: !496, line: 425, type: !497, isLocal: false, isDefinition: true, align: 64)
!520 = !DIGlobalVariableExpression(var: !521, expr: !DIExpression())
!521 = distinct !DIGlobalVariable(scope: null, file: !493, type: !109, isLocal: true, isDefinition: true)
!522 = !DIGlobalVariableExpression(var: !523, expr: !DIExpression())
!523 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeLen", linkageName: "internal/reflectlite.errTypeLen", scope: !496, file: !496, line: 426, type: !497, isLocal: false, isDefinition: true, align: 64)
!524 = !DIGlobalVariableExpression(var: !525, expr: !DIExpression())
!525 = distinct !DIGlobalVariable(scope: null, file: !493, type: !526, isLocal: true, isDefinition: true)
!526 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, align: 8, elements: !280)
!527 = !DIGlobalVariableExpression(var: !528, expr: !DIExpression())
!528 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeNumField", linkageName: "internal/reflectlite.errTypeNumField", scope: !496, file: !496, line: 427, type: !497, isLocal: false, isDefinition: true, align: 64)
!529 = !DIGlobalVariableExpression(var: !530, expr: !DIExpression())
!530 = distinct !DIGlobalVariable(scope: null, file: !493, type: !96, isLocal: true, isDefinition: true)
!531 = !DIGlobalVariableExpression(var: !532, expr: !DIExpression())
!532 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeChanDir", linkageName: "internal/reflectlite.errTypeChanDir", scope: !496, file: !496, line: 428, type: !497, isLocal: false, isDefinition: true, align: 64)
!533 = !DIGlobalVariableExpression(var: !534, expr: !DIExpression())
!534 = distinct !DIGlobalVariable(scope: null, file: !493, type: !57, isLocal: true, isDefinition: true)
!535 = !DIGlobalVariableExpression(var: !536, expr: !DIExpression())
!536 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeFieldByName", linkageName: "internal/reflectlite.errTypeFieldByName", scope: !496, file: !496, line: 429, type: !497, isLocal: false, isDefinition: true, align: 64)
!537 = !DIGlobalVariableExpression(var: !538, expr: !DIExpression())
!538 = distinct !DIGlobalVariable(scope: null, file: !493, type: !539, isLocal: true, isDefinition: true)
!539 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, align: 8, elements: !358)
!540 = !DIGlobalVariableExpression(var: !541, expr: !DIExpression())
!541 = distinct !DIGlobalVariable(name: "internal/reflectlite.errTypeFieldByIndex", linkageName: "internal/reflectlite.errTypeFieldByIndex", scope: !496, file: !496, line: 430, type: !497, isLocal: false, isDefinition: true, align: 64)
!542 = !DIGlobalVariableExpression(var: !543, expr: !DIExpression())
!543 = distinct !DIGlobalVariable(name: "type *uint8", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!544 = !DIGlobalVariableExpression(var: !545, expr: !DIExpression())
!545 = distinct !DIGlobalVariable(name: "type uint8", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!546 = !DIGlobalVariableExpression(var: !547, expr: !DIExpression())
!547 = distinct !DIGlobalVariable(name: "internal/reflectlite.uint8Type", linkageName: "internal/reflectlite.uint8Type", scope: !548, file: !548, line: 986, type: !549, isLocal: false, isDefinition: true, align: 64)
!548 = !DIFile(filename: "value.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/reflectlite")
!549 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !550, size: 64, align: 64, dwarfAddressSpace: 0)
!550 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/reflectlite.RawType", baseType: !551)
!551 = !DICompositeType(tag: DW_TAG_structure_type, size: 8, align: 8, elements: !552)
!552 = !{!553}
!553 = !DIDerivedType(tag: DW_TAG_member, name: "meta", baseType: !19, size: 8, align: 8)
!554 = !DIGlobalVariableExpression(var: !555, expr: !DIExpression())
!555 = distinct !DIGlobalVariable(scope: null, file: !489, line: 17, type: !556, isLocal: true, isDefinition: true)
!556 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 112, align: 8, elements: !557)
!557 = !{!558}
!558 = !DISubrange(count: 14, lowerBound: 0)
!559 = !DIGlobalVariableExpression(var: !560, expr: !DIExpression())
!560 = distinct !DIGlobalVariable(name: "reflect/types.signature:Error:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!561 = !DIGlobalVariableExpression(var: !562, expr: !DIExpression())
!562 = distinct !DIGlobalVariable(scope: null, file: !489, line: 1, type: !563, isLocal: true, isDefinition: true)
!563 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 240, align: 8, elements: !564)
!564 = !{!565}
!565 = !DISubrange(count: 30, lowerBound: 0)
!566 = !DIGlobalVariableExpression(var: !567, expr: !DIExpression())
!567 = distinct !DIGlobalVariable(scope: null, file: !489, line: 1, type: !513, isLocal: true, isDefinition: true)
!568 = !DIGlobalVariableExpression(var: !569, expr: !DIExpression())
!569 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.badSyntax", scope: !41, file: !41, line: 1, type: !570, isLocal: false, isDefinition: true, align: 64)
!570 = !DICompositeType(tag: DW_TAG_structure_type, size: 320, align: 64, elements: !571)
!571 = !{!572, !573, !574, !575, !576}
!572 = !DIDerivedType(tag: DW_TAG_member, name: "methodSet", baseType: !9, size: 64, align: 64)
!573 = !DIDerivedType(tag: DW_TAG_member, name: "kind", baseType: !45, size: 8, align: 8, offset: 64)
!574 = !DIDerivedType(tag: DW_TAG_member, name: "numMethods", baseType: !52, size: 16, align: 16, offset: 80)
!575 = !DIDerivedType(tag: DW_TAG_member, name: "elementType", baseType: !9, size: 64, align: 64, offset: 128)
!576 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !577, size: 128, align: 64, offset: 192)
!577 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !578)
!578 = !{!579, !580}
!579 = !DIDerivedType(tag: DW_TAG_member, name: "length", baseType: !38, size: 64, align: 64)
!580 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !581, size: 64, align: 64, offset: 64)
!581 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 64, align: 64, elements: !238)
!582 = !DIGlobalVariableExpression(var: !583, expr: !DIExpression())
!583 = distinct !DIGlobalVariable(name: "type *struct{}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!584 = !DIGlobalVariableExpression(var: !585, expr: !DIExpression())
!585 = distinct !DIGlobalVariable(name: "type struct{}", scope: !41, file: !41, line: 1, type: !586, isLocal: false, isDefinition: true, align: 64)
!586 = !DICompositeType(tag: DW_TAG_structure_type, size: 320, align: 64, elements: !587)
!587 = !{!44, !51, !46, !588, !589, !590, !591, !592}
!588 = !DIDerivedType(tag: DW_TAG_member, name: "pkgpath", baseType: !9, size: 64, align: 64, offset: 128)
!589 = !DIDerivedType(tag: DW_TAG_member, name: "size", baseType: !32, size: 32, align: 32, offset: 192)
!590 = !DIDerivedType(tag: DW_TAG_member, name: "numFields", baseType: !52, size: 16, align: 16, offset: 224)
!591 = !DIDerivedType(tag: DW_TAG_member, name: "layout", baseType: !9, size: 64, align: 64, offset: 256)
!592 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !593, align: 64, offset: 320)
!593 = !DICompositeType(tag: DW_TAG_array_type, baseType: !594, align: 64, elements: !598)
!594 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.structField", baseType: !595)
!595 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !596)
!596 = !{!266, !597}
!597 = !DIDerivedType(tag: DW_TAG_member, name: "data", baseType: !505, size: 64, align: 64, offset: 64)
!598 = !{!599}
!599 = !DISubrange(count: 0, lowerBound: 0)
!600 = !DIGlobalVariableExpression(var: !601, expr: !DIExpression())
!601 = distinct !DIGlobalVariable(name: "type internal/reflectlite.badSyntax", scope: !41, file: !41, line: 1, type: !602, isLocal: false, isDefinition: true, align: 64)
!602 = !DICompositeType(tag: DW_TAG_structure_type, size: 640, align: 64, elements: !603)
!603 = !{!572, !573, !574, !604, !605, !606, !607, !608}
!604 = !DIDerivedType(tag: DW_TAG_member, name: "ptrTo", baseType: !9, size: 64, align: 64, offset: 128)
!605 = !DIDerivedType(tag: DW_TAG_member, name: "underlying", baseType: !9, size: 64, align: 64, offset: 192)
!606 = !DIDerivedType(tag: DW_TAG_member, name: "pkgpath", baseType: !9, size: 64, align: 64, offset: 256)
!607 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !577, size: 128, align: 64, offset: 320)
!608 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !609, size: 176, align: 8, offset: 448)
!609 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 176, align: 8, elements: !610)
!610 = !{!611}
!611 = !DISubrange(count: 22, lowerBound: 0)
!612 = !DIGlobalVariableExpression(var: !613, expr: !DIExpression())
!613 = distinct !DIGlobalVariable(scope: null, file: !489, line: 250, type: !614, isLocal: true, isDefinition: true)
!614 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 16, align: 8, elements: !615)
!615 = !{!616}
!616 = !DISubrange(count: 2, lowerBound: 0)
!617 = !DIGlobalVariableExpression(var: !618, expr: !DIExpression())
!618 = distinct !DIGlobalVariable(scope: null, file: !489, line: 251, type: !410, isLocal: true, isDefinition: true)
!619 = !DIGlobalVariableExpression(var: !620, expr: !DIExpression())
!620 = distinct !DIGlobalVariable(scope: null, file: !489, line: 252, type: !410, isLocal: true, isDefinition: true)
!621 = !DIGlobalVariableExpression(var: !622, expr: !DIExpression())
!622 = distinct !DIGlobalVariable(scope: null, file: !489, line: 278, type: !614, isLocal: true, isDefinition: true)
!623 = !DIGlobalVariableExpression(var: !624, expr: !DIExpression())
!624 = distinct !DIGlobalVariable(scope: null, file: !489, line: 280, type: !614, isLocal: true, isDefinition: true)
!625 = !DIGlobalVariableExpression(var: !626, expr: !DIExpression())
!626 = distinct !DIGlobalVariable(scope: null, file: !489, line: 282, type: !614, isLocal: true, isDefinition: true)
!627 = !DIGlobalVariableExpression(var: !628, expr: !DIExpression())
!628 = distinct !DIGlobalVariable(scope: null, file: !489, line: 284, type: !614, isLocal: true, isDefinition: true)
!629 = !DIGlobalVariableExpression(var: !630, expr: !DIExpression())
!630 = distinct !DIGlobalVariable(scope: null, file: !489, line: 286, type: !614, isLocal: true, isDefinition: true)
!631 = !DIGlobalVariableExpression(var: !632, expr: !DIExpression())
!632 = distinct !DIGlobalVariable(scope: null, file: !489, line: 288, type: !614, isLocal: true, isDefinition: true)
!633 = !DIGlobalVariableExpression(var: !634, expr: !DIExpression())
!634 = distinct !DIGlobalVariable(scope: null, file: !489, line: 290, type: !614, isLocal: true, isDefinition: true)
!635 = !DIGlobalVariableExpression(var: !636, expr: !DIExpression())
!636 = distinct !DIGlobalVariable(scope: null, file: !489, line: 294, type: !614, isLocal: true, isDefinition: true)
!637 = !DIGlobalVariableExpression(var: !638, expr: !DIExpression())
!638 = distinct !DIGlobalVariable(scope: null, file: !489, line: 295, type: !410, isLocal: true, isDefinition: true)
!639 = !DIGlobalVariableExpression(var: !640, expr: !DIExpression())
!640 = distinct !DIGlobalVariable(scope: null, file: !489, line: 296, type: !410, isLocal: true, isDefinition: true)
!641 = !DIGlobalVariableExpression(var: !642, expr: !DIExpression())
!642 = distinct !DIGlobalVariable(scope: null, file: !489, line: 306, type: !614, isLocal: true, isDefinition: true)
!643 = !DIGlobalVariableExpression(var: !644, expr: !DIExpression())
!644 = distinct !DIGlobalVariable(scope: null, file: !489, line: 308, type: !410, isLocal: true, isDefinition: true)
!645 = !DIGlobalVariableExpression(var: !646, expr: !DIExpression())
!646 = distinct !DIGlobalVariable(scope: null, file: !489, line: 301, type: !614, isLocal: true, isDefinition: true)
!647 = !DIGlobalVariableExpression(var: !648, expr: !DIExpression())
!648 = distinct !DIGlobalVariable(scope: null, file: !489, line: 303, type: !410, isLocal: true, isDefinition: true)
!649 = !DIGlobalVariableExpression(var: !650, expr: !DIExpression())
!650 = distinct !DIGlobalVariable(scope: null, file: !651, line: 1, type: !96, isLocal: true, isDefinition: true)
!651 = !DIFile(filename: "swapper.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/reflectlite")
!652 = !DIGlobalVariableExpression(var: !653, expr: !DIExpression())
!653 = distinct !DIGlobalVariable(name: "type *struct{Method string; Kind internal/reflectlite.Kind}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!654 = !DIGlobalVariableExpression(var: !655, expr: !DIExpression())
!655 = distinct !DIGlobalVariable(name: "type *string", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!656 = !DIGlobalVariableExpression(var: !657, expr: !DIExpression())
!657 = distinct !DIGlobalVariable(name: "type string", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!658 = !DIGlobalVariableExpression(var: !659, expr: !DIExpression())
!659 = distinct !DIGlobalVariable(name: "reflect/types.signature:String:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!660 = !DIGlobalVariableExpression(var: !661, expr: !DIExpression())
!661 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !662, isLocal: true, isDefinition: true)
!662 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 200, align: 8, elements: !663)
!663 = !{!664}
!664 = !DISubrange(count: 25, lowerBound: 0)
!665 = !DIGlobalVariableExpression(var: !666, expr: !DIExpression())
!666 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !123, isLocal: true, isDefinition: true)
!667 = !DIGlobalVariableExpression(var: !668, expr: !DIExpression())
!668 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.Kind", scope: !41, file: !41, line: 1, type: !570, isLocal: false, isDefinition: true, align: 64)
!669 = !DIGlobalVariableExpression(var: !670, expr: !DIExpression())
!670 = distinct !DIGlobalVariable(name: "type internal/reflectlite.Kind", scope: !41, file: !41, line: 1, type: !671, isLocal: false, isDefinition: true, align: 64)
!671 = !DICompositeType(tag: DW_TAG_structure_type, size: 640, align: 64, elements: !672)
!672 = !{!572, !573, !574, !604, !605, !606, !607, !673}
!673 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !674, size: 136, align: 8, offset: 448)
!674 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 136, align: 8, elements: !675)
!675 = !{!676}
!676 = !DISubrange(count: 17, lowerBound: 0)
!677 = !DIGlobalVariableExpression(var: !678, expr: !DIExpression())
!678 = distinct !DIGlobalVariable(name: "type struct{Method string; Kind internal/reflectlite.Kind}", scope: !41, file: !41, line: 1, type: !679, isLocal: false, isDefinition: true, align: 64)
!679 = !DICompositeType(tag: DW_TAG_structure_type, size: 576, align: 64, elements: !680)
!680 = !{!44, !51, !46, !588, !589, !590, !591, !681}
!681 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !682, size: 256, align: 64, offset: 320)
!682 = !DICompositeType(tag: DW_TAG_array_type, baseType: !594, size: 256, align: 64, elements: !615)
!683 = !DIGlobalVariableExpression(var: !684, expr: !DIExpression())
!684 = distinct !DIGlobalVariable(name: "type internal/reflectlite.ValueError", scope: !41, file: !41, line: 1, type: !685, isLocal: false, isDefinition: true, align: 64)
!685 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !686)
!686 = !{!44, !51, !46, !687, !688, !689}
!687 = !DIDerivedType(tag: DW_TAG_member, name: "underlying", baseType: !9, size: 64, align: 64, offset: 128)
!688 = !DIDerivedType(tag: DW_TAG_member, name: "pkgpath", baseType: !9, size: 64, align: 64, offset: 192)
!689 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !690, size: 184, align: 8, offset: 256)
!690 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 184, align: 8, elements: !691)
!691 = !{!692}
!692 = !DISubrange(count: 23, lowerBound: 0)
!693 = !DIGlobalVariableExpression(var: !694, expr: !DIExpression())
!694 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.ValueError", scope: !41, file: !41, line: 1, type: !570, isLocal: false, isDefinition: true, align: 64)
!695 = !DIGlobalVariableExpression(var: !696, expr: !DIExpression())
!696 = distinct !DIGlobalVariable(scope: null, file: !651, line: 1, type: !697, isLocal: true, isDefinition: true)
!697 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 264, align: 8, elements: !698)
!698 = !{!699}
!699 = !DISubrange(count: 33, lowerBound: 0)
!700 = !DIGlobalVariableExpression(var: !701, expr: !DIExpression())
!701 = distinct !DIGlobalVariable(scope: null, file: !496, line: 60, type: !96, isLocal: true, isDefinition: true)
!702 = !DIGlobalVariableExpression(var: !703, expr: !DIExpression())
!703 = distinct !DIGlobalVariable(scope: null, file: !496, line: 62, type: !74, isLocal: true, isDefinition: true)
!704 = !DIGlobalVariableExpression(var: !705, expr: !DIExpression())
!705 = distinct !DIGlobalVariable(scope: null, file: !496, line: 64, type: !109, isLocal: true, isDefinition: true)
!706 = !DIGlobalVariableExpression(var: !707, expr: !DIExpression())
!707 = distinct !DIGlobalVariable(scope: null, file: !496, line: 66, type: !74, isLocal: true, isDefinition: true)
!708 = !DIGlobalVariableExpression(var: !709, expr: !DIExpression())
!709 = distinct !DIGlobalVariable(scope: null, file: !496, line: 68, type: !513, isLocal: true, isDefinition: true)
!710 = !DIGlobalVariableExpression(var: !711, expr: !DIExpression())
!711 = distinct !DIGlobalVariable(scope: null, file: !496, line: 70, type: !513, isLocal: true, isDefinition: true)
!712 = !DIGlobalVariableExpression(var: !713, expr: !DIExpression())
!713 = distinct !DIGlobalVariable(scope: null, file: !496, line: 72, type: !513, isLocal: true, isDefinition: true)
!714 = !DIGlobalVariableExpression(var: !715, expr: !DIExpression())
!715 = distinct !DIGlobalVariable(scope: null, file: !496, line: 74, type: !74, isLocal: true, isDefinition: true)
!716 = !DIGlobalVariableExpression(var: !717, expr: !DIExpression())
!717 = distinct !DIGlobalVariable(scope: null, file: !496, line: 76, type: !513, isLocal: true, isDefinition: true)
!718 = !DIGlobalVariableExpression(var: !719, expr: !DIExpression())
!719 = distinct !DIGlobalVariable(scope: null, file: !496, line: 78, type: !123, isLocal: true, isDefinition: true)
!720 = !DIGlobalVariableExpression(var: !721, expr: !DIExpression())
!721 = distinct !DIGlobalVariable(scope: null, file: !496, line: 80, type: !123, isLocal: true, isDefinition: true)
!722 = !DIGlobalVariableExpression(var: !723, expr: !DIExpression())
!723 = distinct !DIGlobalVariable(scope: null, file: !496, line: 82, type: !123, isLocal: true, isDefinition: true)
!724 = !DIGlobalVariableExpression(var: !725, expr: !DIExpression())
!725 = distinct !DIGlobalVariable(scope: null, file: !496, line: 84, type: !96, isLocal: true, isDefinition: true)
!726 = !DIGlobalVariableExpression(var: !727, expr: !DIExpression())
!727 = distinct !DIGlobalVariable(scope: null, file: !496, line: 86, type: !96, isLocal: true, isDefinition: true)
!728 = !DIGlobalVariableExpression(var: !729, expr: !DIExpression())
!729 = distinct !DIGlobalVariable(scope: null, file: !496, line: 88, type: !96, isLocal: true, isDefinition: true)
!730 = !DIGlobalVariableExpression(var: !731, expr: !DIExpression())
!731 = distinct !DIGlobalVariable(scope: null, file: !496, line: 90, type: !62, isLocal: true, isDefinition: true)
!732 = !DIGlobalVariableExpression(var: !733, expr: !DIExpression())
!733 = distinct !DIGlobalVariable(scope: null, file: !496, line: 92, type: !734, isLocal: true, isDefinition: true)
!734 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 80, align: 8, elements: !382)
!735 = !DIGlobalVariableExpression(var: !736, expr: !DIExpression())
!736 = distinct !DIGlobalVariable(scope: null, file: !496, line: 94, type: !123, isLocal: true, isDefinition: true)
!737 = !DIGlobalVariableExpression(var: !738, expr: !DIExpression())
!738 = distinct !DIGlobalVariable(scope: null, file: !496, line: 96, type: !556, isLocal: true, isDefinition: true)
!739 = !DIGlobalVariableExpression(var: !740, expr: !DIExpression())
!740 = distinct !DIGlobalVariable(scope: null, file: !496, line: 98, type: !74, isLocal: true, isDefinition: true)
!741 = !DIGlobalVariableExpression(var: !742, expr: !DIExpression())
!742 = distinct !DIGlobalVariable(scope: null, file: !496, line: 100, type: !62, isLocal: true, isDefinition: true)
!743 = !DIGlobalVariableExpression(var: !744, expr: !DIExpression())
!744 = distinct !DIGlobalVariable(scope: null, file: !496, line: 102, type: !109, isLocal: true, isDefinition: true)
!745 = !DIGlobalVariableExpression(var: !746, expr: !DIExpression())
!746 = distinct !DIGlobalVariable(scope: null, file: !496, line: 104, type: !513, isLocal: true, isDefinition: true)
!747 = !DIGlobalVariableExpression(var: !748, expr: !DIExpression())
!748 = distinct !DIGlobalVariable(scope: null, file: !496, line: 106, type: !513, isLocal: true, isDefinition: true)
!749 = !DIGlobalVariableExpression(var: !750, expr: !DIExpression())
!750 = distinct !DIGlobalVariable(scope: null, file: !496, line: 108, type: !74, isLocal: true, isDefinition: true)
!751 = !DIGlobalVariableExpression(var: !752, expr: !DIExpression())
!752 = distinct !DIGlobalVariable(scope: null, file: !496, line: 110, type: !109, isLocal: true, isDefinition: true)
!753 = !DIGlobalVariableExpression(var: !754, expr: !DIExpression())
!754 = distinct !DIGlobalVariable(scope: null, file: !496, line: 112, type: !123, isLocal: true, isDefinition: true)
!755 = !DIGlobalVariableExpression(var: !756, expr: !DIExpression())
!756 = distinct !DIGlobalVariable(scope: null, file: !496, line: 114, type: !74, isLocal: true, isDefinition: true)
!757 = !DIGlobalVariableExpression(var: !758, expr: !DIExpression())
!758 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !759, isLocal: true, isDefinition: true)
!759 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 352, align: 8, elements: !760)
!760 = !{!761}
!761 = !DISubrange(count: 44, lowerBound: 0)
!762 = !DIGlobalVariableExpression(var: !763, expr: !DIExpression())
!763 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !764, isLocal: true, isDefinition: true)
!764 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 320, align: 8, elements: !765)
!765 = !{!766}
!766 = !DISubrange(count: 40, lowerBound: 0)
!767 = !DIGlobalVariableExpression(var: !768, expr: !DIExpression())
!768 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !769, isLocal: true, isDefinition: true)
!769 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 288, align: 8, elements: !770)
!770 = !{!771}
!771 = !DISubrange(count: 36, lowerBound: 0)
!772 = !DIGlobalVariableExpression(var: !773, expr: !DIExpression())
!773 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !774, isLocal: true, isDefinition: true)
!774 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 304, align: 8, elements: !775)
!775 = !{!776}
!776 = !DISubrange(count: 38, lowerBound: 0)
!777 = !DIGlobalVariableExpression(var: !778, expr: !DIExpression())
!778 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !779, isLocal: true, isDefinition: true)
!779 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 256, align: 8, elements: !254)
!780 = !DIGlobalVariableExpression(var: !781, expr: !DIExpression())
!781 = distinct !DIGlobalVariable(name: "type *struct{Method string}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!782 = !DIGlobalVariableExpression(var: !783, expr: !DIExpression())
!783 = distinct !DIGlobalVariable(name: "type struct{Method string}", scope: !41, file: !41, line: 1, type: !784, isLocal: false, isDefinition: true, align: 64)
!784 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !785)
!785 = !{!44, !51, !46, !588, !589, !590, !591, !786}
!786 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !787, size: 128, align: 64, offset: 320)
!787 = !DICompositeType(tag: DW_TAG_array_type, baseType: !594, size: 128, align: 64, elements: !238)
!788 = !DIGlobalVariableExpression(var: !789, expr: !DIExpression())
!789 = distinct !DIGlobalVariable(name: "type internal/reflectlite.TypeError", scope: !41, file: !41, line: 1, type: !790, isLocal: false, isDefinition: true, align: 64)
!790 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !791)
!791 = !{!44, !51, !46, !687, !688, !792}
!792 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !609, size: 176, align: 8, offset: 256)
!793 = !DIGlobalVariableExpression(var: !794, expr: !DIExpression())
!794 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.TypeError", scope: !41, file: !41, line: 1, type: !570, isLocal: false, isDefinition: true, align: 64)
!795 = !DIGlobalVariableExpression(var: !796, expr: !DIExpression())
!796 = distinct !DIGlobalVariable(name: "reflect/types.signature:Align:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!797 = !DIGlobalVariableExpression(var: !798, expr: !DIExpression())
!798 = distinct !DIGlobalVariable(name: "reflect/types.signature:AssignableTo:func:{named:internal/reflectlite.Type}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!799 = !DIGlobalVariableExpression(var: !800, expr: !DIExpression())
!800 = distinct !DIGlobalVariable(name: "reflect/types.signature:Bits:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!801 = !DIGlobalVariableExpression(var: !802, expr: !DIExpression())
!802 = distinct !DIGlobalVariable(name: "reflect/types.signature:ChanDir:func:{}{named:internal/reflectlite.ChanDir}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!803 = !DIGlobalVariableExpression(var: !804, expr: !DIExpression())
!804 = distinct !DIGlobalVariable(name: "reflect/types.signature:Comparable:func:{}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!805 = !DIGlobalVariableExpression(var: !806, expr: !DIExpression())
!806 = distinct !DIGlobalVariable(name: "reflect/types.signature:ConvertibleTo:func:{pointer:named:internal/reflectlite.RawType}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!807 = !DIGlobalVariableExpression(var: !808, expr: !DIExpression())
!808 = distinct !DIGlobalVariable(name: "reflect/types.signature:Elem:func:{}{named:internal/reflectlite.Type}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!809 = !DIGlobalVariableExpression(var: !810, expr: !DIExpression())
!810 = distinct !DIGlobalVariable(name: "reflect/types.signature:Field:func:{basic:int}{named:internal/reflectlite.StructField}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!811 = !DIGlobalVariableExpression(var: !812, expr: !DIExpression())
!812 = distinct !DIGlobalVariable(name: "reflect/types.signature:FieldAlign:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!813 = !DIGlobalVariableExpression(var: !814, expr: !DIExpression())
!814 = distinct !DIGlobalVariable(name: "reflect/types.signature:FieldByIndex:func:{slice:basic:int}{named:internal/reflectlite.StructField}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!815 = !DIGlobalVariableExpression(var: !816, expr: !DIExpression())
!816 = distinct !DIGlobalVariable(name: "reflect/types.signature:FieldByName:func:{basic:string}{named:internal/reflectlite.StructField,basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!817 = !DIGlobalVariableExpression(var: !818, expr: !DIExpression())
!818 = distinct !DIGlobalVariable(name: "reflect/types.signature:FieldByNameFunc:func:{func:{basic:string}{basic:bool}}{named:internal/reflectlite.StructField,basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!819 = !DIGlobalVariableExpression(var: !820, expr: !DIExpression())
!820 = distinct !DIGlobalVariable(name: "reflect/types.signature:Implements:func:{named:internal/reflectlite.Type}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!821 = !DIGlobalVariableExpression(var: !822, expr: !DIExpression())
!822 = distinct !DIGlobalVariable(name: "reflect/types.signature:Key:func:{}{named:internal/reflectlite.Type}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!823 = !DIGlobalVariableExpression(var: !824, expr: !DIExpression())
!824 = distinct !DIGlobalVariable(name: "reflect/types.signature:Kind:func:{}{named:internal/reflectlite.Kind}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!825 = !DIGlobalVariableExpression(var: !826, expr: !DIExpression())
!826 = distinct !DIGlobalVariable(name: "reflect/types.signature:Len:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!827 = !DIGlobalVariableExpression(var: !828, expr: !DIExpression())
!828 = distinct !DIGlobalVariable(name: "reflect/types.signature:Name:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!829 = !DIGlobalVariableExpression(var: !830, expr: !DIExpression())
!830 = distinct !DIGlobalVariable(name: "reflect/types.signature:NumField:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!831 = !DIGlobalVariableExpression(var: !832, expr: !DIExpression())
!832 = distinct !DIGlobalVariable(name: "reflect/types.signature:NumMethod:func:{}{basic:int}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!833 = !DIGlobalVariableExpression(var: !834, expr: !DIExpression())
!834 = distinct !DIGlobalVariable(name: "reflect/types.signature:OverflowComplex:func:{basic:complex128}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!835 = !DIGlobalVariableExpression(var: !836, expr: !DIExpression())
!836 = distinct !DIGlobalVariable(name: "reflect/types.signature:OverflowFloat:func:{basic:float64}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!837 = !DIGlobalVariableExpression(var: !838, expr: !DIExpression())
!838 = distinct !DIGlobalVariable(name: "reflect/types.signature:OverflowInt:func:{basic:int64}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!839 = !DIGlobalVariableExpression(var: !840, expr: !DIExpression())
!840 = distinct !DIGlobalVariable(name: "reflect/types.signature:OverflowUint:func:{basic:uint64}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!841 = !DIGlobalVariableExpression(var: !842, expr: !DIExpression())
!842 = distinct !DIGlobalVariable(name: "reflect/types.signature:PkgPath:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!843 = !DIGlobalVariableExpression(var: !844, expr: !DIExpression())
!844 = distinct !DIGlobalVariable(name: "reflect/types.signature:Size:func:{}{basic:uintptr}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!845 = !DIGlobalVariableExpression(var: !846, expr: !DIExpression())
!846 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.elem:func:{}{pointer:named:internal/reflectlite.RawType}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!847 = !DIGlobalVariableExpression(var: !848, expr: !DIExpression())
!848 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.gcLayout:func:{}{basic:unsafe.Pointer}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!849 = !DIGlobalVariableExpression(var: !850, expr: !DIExpression())
!850 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.hashmapTypeInfo:func:{}{basic:unsafe.Pointer}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!851 = !DIGlobalVariableExpression(var: !852, expr: !DIExpression())
!852 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.isBinary:func:{}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!853 = !DIGlobalVariableExpression(var: !854, expr: !DIExpression())
!854 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.isNamed:func:{}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!855 = !DIGlobalVariableExpression(var: !856, expr: !DIExpression())
!856 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.isNamedForAssign:func:{}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!857 = !DIGlobalVariableExpression(var: !858, expr: !DIExpression())
!858 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.key:func:{}{pointer:named:internal/reflectlite.RawType}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!859 = !DIGlobalVariableExpression(var: !860, expr: !DIExpression())
!860 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.name:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!861 = !DIGlobalVariableExpression(var: !862, expr: !DIExpression())
!862 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.ptrtag:func:{}{basic:uintptr}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!863 = !DIGlobalVariableExpression(var: !864, expr: !DIExpression())
!864 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.rawField:func:{basic:int}{named:internal/reflectlite.rawStructField}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!865 = !DIGlobalVariableExpression(var: !866, expr: !DIExpression())
!866 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.rawFieldByNameFunc:func:{func:{basic:string}{basic:bool}}{named:internal/reflectlite.rawStructField,slice:basic:int,basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!867 = !DIGlobalVariableExpression(var: !868, expr: !DIExpression())
!868 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.rawFieldDescriptor:func:{basic:int}{pointer:named:internal/reflectlite.structType,pointer:named:internal/reflectlite.structField}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!869 = !DIGlobalVariableExpression(var: !870, expr: !DIExpression())
!870 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/reflectlite.underlying:func:{}{pointer:named:internal/reflectlite.RawType}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!871 = !DIGlobalVariableExpression(var: !872, expr: !DIExpression())
!872 = distinct !DIGlobalVariable(name: "type *struct{meta uint8}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!873 = !DIGlobalVariableExpression(var: !874, expr: !DIExpression())
!874 = distinct !DIGlobalVariable(name: "type struct{meta uint8}", scope: !41, file: !41, line: 1, type: !784, isLocal: false, isDefinition: true, align: 64)
!875 = !DIGlobalVariableExpression(var: !876, expr: !DIExpression())
!876 = distinct !DIGlobalVariable(name: "type internal/reflectlite.RawType", scope: !41, file: !41, line: 1, type: !877, isLocal: false, isDefinition: true, align: 64)
!877 = !DICompositeType(tag: DW_TAG_structure_type, size: 832, align: 64, elements: !878)
!878 = !{!572, !573, !574, !604, !605, !606, !879, !884}
!879 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !880, size: 320, align: 64, offset: 320)
!880 = !DICompositeType(tag: DW_TAG_structure_type, size: 320, align: 64, elements: !881)
!881 = !{!579, !882}
!882 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !883, size: 256, align: 64, offset: 64)
!883 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 256, align: 64, elements: !75)
!884 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !885, size: 160, align: 8, offset: 640)
!885 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 160, align: 8, elements: !142)
!886 = !DIGlobalVariableExpression(var: !887, expr: !DIExpression())
!887 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !888, isLocal: true, isDefinition: true)
!888 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 224, align: 8, elements: !889)
!889 = !{!890}
!890 = !DISubrange(count: 28, lowerBound: 0)
!891 = !DIGlobalVariableExpression(var: !892, expr: !DIExpression())
!892 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !410, isLocal: true, isDefinition: true)
!893 = !DIGlobalVariableExpression(var: !894, expr: !DIExpression())
!894 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !888, isLocal: true, isDefinition: true)
!895 = !DIGlobalVariableExpression(var: !896, expr: !DIExpression())
!896 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !91, isLocal: true, isDefinition: true)
!897 = !DIGlobalVariableExpression(var: !898, expr: !DIExpression())
!898 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !888, isLocal: true, isDefinition: true)
!899 = !DIGlobalVariableExpression(var: !900, expr: !DIExpression())
!900 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !57, isLocal: true, isDefinition: true)
!901 = !DIGlobalVariableExpression(var: !902, expr: !DIExpression())
!902 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !888, isLocal: true, isDefinition: true)
!903 = !DIGlobalVariableExpression(var: !904, expr: !DIExpression())
!904 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !539, isLocal: true, isDefinition: true)
!905 = !DIGlobalVariableExpression(var: !906, expr: !DIExpression())
!906 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.RawType", scope: !41, file: !41, line: 1, type: !907, isLocal: false, isDefinition: true, align: 64)
!907 = !DICompositeType(tag: DW_TAG_structure_type, size: 2752, align: 64, elements: !908)
!908 = !{!572, !573, !574, !575, !909}
!909 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !910, size: 2560, align: 64, offset: 192)
!910 = !DICompositeType(tag: DW_TAG_structure_type, size: 2560, align: 64, elements: !911)
!911 = !{!579, !912}
!912 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !913, size: 2496, align: 64, offset: 64)
!913 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 2496, align: 64, elements: !914)
!914 = !{!915}
!915 = !DISubrange(count: 39, lowerBound: 0)
!916 = !DIGlobalVariableExpression(var: !917, expr: !DIExpression())
!917 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !410, isLocal: true, isDefinition: true)
!918 = !DIGlobalVariableExpression(var: !919, expr: !DIExpression())
!919 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !194, isLocal: true, isDefinition: true)
!920 = !DIGlobalVariableExpression(var: !921, expr: !DIExpression())
!921 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !922, isLocal: true, isDefinition: true)
!922 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 136, align: 8, elements: !675)
!923 = !DIGlobalVariableExpression(var: !924, expr: !DIExpression())
!924 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1080, type: !96, isLocal: true, isDefinition: true)
!925 = !DIGlobalVariableExpression(var: !926, expr: !DIExpression())
!926 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !164, isLocal: true, isDefinition: true)
!927 = !DIGlobalVariableExpression(var: !928, expr: !DIExpression())
!928 = distinct !DIGlobalVariable(scope: null, file: !496, line: 358, type: !96, isLocal: true, isDefinition: true)
!929 = !DIGlobalVariableExpression(var: !930, expr: !DIExpression())
!930 = distinct !DIGlobalVariable(scope: null, file: !496, line: 360, type: !96, isLocal: true, isDefinition: true)
!931 = !DIGlobalVariableExpression(var: !932, expr: !DIExpression())
!932 = distinct !DIGlobalVariable(scope: null, file: !496, line: 367, type: !123, isLocal: true, isDefinition: true)
!933 = !DIGlobalVariableExpression(var: !934, expr: !DIExpression())
!934 = distinct !DIGlobalVariable(scope: null, file: !496, line: 367, type: !237, isLocal: true, isDefinition: true)
!935 = !DIGlobalVariableExpression(var: !936, expr: !DIExpression())
!936 = distinct !DIGlobalVariable(scope: null, file: !496, line: 369, type: !513, isLocal: true, isDefinition: true)
!937 = !DIGlobalVariableExpression(var: !938, expr: !DIExpression())
!938 = distinct !DIGlobalVariable(scope: null, file: !496, line: 373, type: !237, isLocal: true, isDefinition: true)
!939 = !DIGlobalVariableExpression(var: !940, expr: !DIExpression())
!940 = distinct !DIGlobalVariable(scope: null, file: !496, line: 375, type: !614, isLocal: true, isDefinition: true)
!941 = !DIGlobalVariableExpression(var: !942, expr: !DIExpression())
!942 = distinct !DIGlobalVariable(scope: null, file: !496, line: 377, type: !237, isLocal: true, isDefinition: true)
!943 = !DIGlobalVariableExpression(var: !944, expr: !DIExpression())
!944 = distinct !DIGlobalVariable(scope: null, file: !496, line: 377, type: !237, isLocal: true, isDefinition: true)
!945 = !DIGlobalVariableExpression(var: !946, expr: !DIExpression())
!946 = distinct !DIGlobalVariable(scope: null, file: !496, line: 379, type: !74, isLocal: true, isDefinition: true)
!947 = !DIGlobalVariableExpression(var: !948, expr: !DIExpression())
!948 = distinct !DIGlobalVariable(scope: null, file: !496, line: 379, type: !237, isLocal: true, isDefinition: true)
!949 = !DIGlobalVariableExpression(var: !950, expr: !DIExpression())
!950 = distinct !DIGlobalVariable(scope: null, file: !496, line: 383, type: !62, isLocal: true, isDefinition: true)
!951 = !DIGlobalVariableExpression(var: !952, expr: !DIExpression())
!952 = distinct !DIGlobalVariable(scope: null, file: !496, line: 385, type: !526, isLocal: true, isDefinition: true)
!953 = !DIGlobalVariableExpression(var: !954, expr: !DIExpression())
!954 = distinct !DIGlobalVariable(scope: null, file: !496, line: 388, type: !237, isLocal: true, isDefinition: true)
!955 = !DIGlobalVariableExpression(var: !956, expr: !DIExpression())
!956 = distinct !DIGlobalVariable(scope: null, file: !496, line: 388, type: !237, isLocal: true, isDefinition: true)
!957 = !DIGlobalVariableExpression(var: !958, expr: !DIExpression())
!958 = distinct !DIGlobalVariable(scope: null, file: !496, line: 390, type: !237, isLocal: true, isDefinition: true)
!959 = !DIGlobalVariableExpression(var: !960, expr: !DIExpression())
!960 = distinct !DIGlobalVariable(scope: null, file: !496, line: 394, type: !237, isLocal: true, isDefinition: true)
!961 = !DIGlobalVariableExpression(var: !962, expr: !DIExpression())
!962 = distinct !DIGlobalVariable(scope: null, file: !496, line: 397, type: !614, isLocal: true, isDefinition: true)
!963 = !DIGlobalVariableExpression(var: !964, expr: !DIExpression())
!964 = distinct !DIGlobalVariable(scope: null, file: !496, line: 401, type: !539, isLocal: true, isDefinition: true)
!965 = !DIGlobalVariableExpression(var: !966, expr: !DIExpression())
!966 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !526, isLocal: true, isDefinition: true)
!967 = !DIGlobalVariableExpression(var: !968, expr: !DIExpression())
!968 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !969, isLocal: true, isDefinition: true)
!969 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 248, align: 8, elements: !970)
!970 = !{!971}
!971 = !DISubrange(count: 31, lowerBound: 0)
!972 = !DIGlobalVariableExpression(var: !973, expr: !DIExpression())
!973 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !697, isLocal: true, isDefinition: true)
!974 = !DIGlobalVariableExpression(var: !975, expr: !DIExpression())
!975 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !779, isLocal: true, isDefinition: true)
!976 = !DIGlobalVariableExpression(var: !977, expr: !DIExpression())
!977 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1334, type: !563, isLocal: true, isDefinition: true)
!978 = !DIGlobalVariableExpression(var: !979, expr: !DIExpression())
!979 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1334, type: !130, isLocal: true, isDefinition: true)
!980 = !DIGlobalVariableExpression(var: !981, expr: !DIExpression())
!981 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !779, isLocal: true, isDefinition: true)
!982 = !DIGlobalVariableExpression(var: !983, expr: !DIExpression())
!983 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !779, isLocal: true, isDefinition: true)
!984 = !DIGlobalVariableExpression(var: !985, expr: !DIExpression())
!985 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !697, isLocal: true, isDefinition: true)
!986 = !DIGlobalVariableExpression(var: !987, expr: !DIExpression())
!987 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !563, isLocal: true, isDefinition: true)
!988 = !DIGlobalVariableExpression(var: !989, expr: !DIExpression())
!989 = distinct !DIGlobalVariable(scope: null, file: !496, line: 1, type: !969, isLocal: true, isDefinition: true)
!990 = !DIGlobalVariableExpression(var: !991, expr: !DIExpression())
!991 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !222, isLocal: true, isDefinition: true)
!992 = !DIGlobalVariableExpression(var: !993, expr: !DIExpression())
!993 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !74, isLocal: true, isDefinition: true)
!994 = !DIGlobalVariableExpression(var: !995, expr: !DIExpression())
!995 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !513, isLocal: true, isDefinition: true)
!996 = !DIGlobalVariableExpression(var: !997, expr: !DIExpression())
!997 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !513, isLocal: true, isDefinition: true)
!998 = !DIGlobalVariableExpression(var: !999, expr: !DIExpression())
!999 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !513, isLocal: true, isDefinition: true)
!1000 = !DIGlobalVariableExpression(var: !1001, expr: !DIExpression())
!1001 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !118, isLocal: true, isDefinition: true)
!1002 = !DIGlobalVariableExpression(var: !1003, expr: !DIExpression())
!1003 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !212, isLocal: true, isDefinition: true)
!1004 = !DIGlobalVariableExpression(var: !1005, expr: !DIExpression())
!1005 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !109, isLocal: true, isDefinition: true)
!1006 = !DIGlobalVariableExpression(var: !1007, expr: !DIExpression())
!1007 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !513, isLocal: true, isDefinition: true)
!1008 = !DIGlobalVariableExpression(var: !1009, expr: !DIExpression())
!1009 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !96, isLocal: true, isDefinition: true)
!1010 = !DIGlobalVariableExpression(var: !1011, expr: !DIExpression())
!1011 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1538, type: !118, isLocal: true, isDefinition: true)
!1012 = !DIGlobalVariableExpression(var: !1013, expr: !DIExpression())
!1013 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1538, type: !1014, isLocal: true, isDefinition: true)
!1014 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 232, align: 8, elements: !1015)
!1015 = !{!1016}
!1016 = !DISubrange(count: 29, lowerBound: 0)
!1017 = !DIGlobalVariableExpression(var: !1018, expr: !DIExpression())
!1018 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !74, isLocal: true, isDefinition: true)
!1019 = !DIGlobalVariableExpression(var: !1020, expr: !DIExpression())
!1020 = distinct !DIGlobalVariable(scope: null, file: !548, line: 433, type: !769, isLocal: true, isDefinition: true)
!1021 = !DIGlobalVariableExpression(var: !1022, expr: !DIExpression())
!1022 = distinct !DIGlobalVariable(scope: null, file: !548, line: 433, type: !1023, isLocal: true, isDefinition: true)
!1023 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 152, align: 8, elements: !1024)
!1024 = !{!1025}
!1025 = !DISubrange(count: 19, lowerBound: 0)
!1026 = !DIGlobalVariableExpression(var: !1027, expr: !DIExpression())
!1027 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !697, isLocal: true, isDefinition: true)
!1028 = !DIGlobalVariableExpression(var: !1029, expr: !DIExpression())
!1029 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !513, isLocal: true, isDefinition: true)
!1030 = !DIGlobalVariableExpression(var: !1031, expr: !DIExpression())
!1031 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !539, isLocal: true, isDefinition: true)
!1032 = !DIGlobalVariableExpression(var: !1033, expr: !DIExpression())
!1033 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !217, isLocal: true, isDefinition: true)
!1034 = !DIGlobalVariableExpression(var: !1035, expr: !DIExpression())
!1035 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !410, isLocal: true, isDefinition: true)
!1036 = !DIGlobalVariableExpression(var: !1037, expr: !DIExpression())
!1037 = distinct !DIGlobalVariable(scope: null, file: !548, line: 2277, type: !1038, isLocal: true, isDefinition: true)
!1038 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 528, align: 8, elements: !1039)
!1039 = !{!1040}
!1040 = !DISubrange(count: 66, lowerBound: 0)
!1041 = !DIGlobalVariableExpression(var: !1042, expr: !DIExpression())
!1042 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !774, isLocal: true, isDefinition: true)
!1043 = !DIGlobalVariableExpression(var: !1044, expr: !DIExpression())
!1044 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !513, isLocal: true, isDefinition: true)
!1045 = !DIGlobalVariableExpression(var: !1046, expr: !DIExpression())
!1046 = distinct !DIGlobalVariable(name: "type *internal/reflectlite.fieldByIndexError", scope: !41, file: !41, line: 1, type: !570, isLocal: false, isDefinition: true, align: 64)
!1047 = !DIGlobalVariableExpression(var: !1048, expr: !DIExpression())
!1048 = distinct !DIGlobalVariable(name: "type internal/reflectlite.fieldByIndexError", scope: !41, file: !41, line: 1, type: !1049, isLocal: false, isDefinition: true, align: 64)
!1049 = !DICompositeType(tag: DW_TAG_structure_type, size: 704, align: 64, elements: !1050)
!1050 = !{!572, !573, !574, !604, !605, !606, !607, !1051}
!1051 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1052, size: 240, align: 8, offset: 448)
!1052 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 240, align: 8, elements: !564)
!1053 = !DIGlobalVariableExpression(var: !1054, expr: !DIExpression())
!1054 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !57, isLocal: true, isDefinition: true)
!1055 = !DIGlobalVariableExpression(var: !1056, expr: !DIExpression())
!1056 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !57, isLocal: true, isDefinition: true)
!1057 = !DIGlobalVariableExpression(var: !1058, expr: !DIExpression())
!1058 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !513, isLocal: true, isDefinition: true)
!1059 = !DIGlobalVariableExpression(var: !1060, expr: !DIExpression())
!1060 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !513, isLocal: true, isDefinition: true)
!1061 = !DIGlobalVariableExpression(var: !1062, expr: !DIExpression())
!1062 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1014, isLocal: true, isDefinition: true)
!1063 = !DIGlobalVariableExpression(var: !1064, expr: !DIExpression())
!1064 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !74, isLocal: true, isDefinition: true)
!1065 = !DIGlobalVariableExpression(var: !1066, expr: !DIExpression())
!1066 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !697, isLocal: true, isDefinition: true)
!1067 = !DIGlobalVariableExpression(var: !1068, expr: !DIExpression())
!1068 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !513, isLocal: true, isDefinition: true)
!1069 = !DIGlobalVariableExpression(var: !1070, expr: !DIExpression())
!1070 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !109, isLocal: true, isDefinition: true)
!1071 = !DIGlobalVariableExpression(var: !1072, expr: !DIExpression())
!1072 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !118, isLocal: true, isDefinition: true)
!1073 = !DIGlobalVariableExpression(var: !1074, expr: !DIExpression())
!1074 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !513, isLocal: true, isDefinition: true)
!1075 = !DIGlobalVariableExpression(var: !1076, expr: !DIExpression())
!1076 = distinct !DIGlobalVariable(scope: null, file: !548, line: 227, type: !237, isLocal: true, isDefinition: true)
!1077 = !DIGlobalVariableExpression(var: !1078, expr: !DIExpression())
!1078 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !141, isLocal: true, isDefinition: true)
!1079 = !DIGlobalVariableExpression(var: !1080, expr: !DIExpression())
!1080 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !109, isLocal: true, isDefinition: true)
!1081 = !DIGlobalVariableExpression(var: !1082, expr: !DIExpression())
!1082 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !526, isLocal: true, isDefinition: true)
!1083 = !DIGlobalVariableExpression(var: !1084, expr: !DIExpression())
!1084 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1085, isLocal: true, isDefinition: true)
!1085 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 400, align: 8, elements: !1086)
!1086 = !{!1087}
!1087 = !DISubrange(count: 50, lowerBound: 0)
!1088 = !DIGlobalVariableExpression(var: !1089, expr: !DIExpression())
!1089 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !96, isLocal: true, isDefinition: true)
!1090 = !DIGlobalVariableExpression(var: !1091, expr: !DIExpression())
!1091 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1092, isLocal: true, isDefinition: true)
!1092 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 312, align: 8, elements: !914)
!1093 = !DIGlobalVariableExpression(var: !1094, expr: !DIExpression())
!1094 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1095, isLocal: true, isDefinition: true)
!1095 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 360, align: 8, elements: !1096)
!1096 = !{!1097}
!1097 = !DISubrange(count: 45, lowerBound: 0)
!1098 = !DIGlobalVariableExpression(var: !1099, expr: !DIExpression())
!1099 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1100, isLocal: true, isDefinition: true)
!1100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 184, align: 8, elements: !691)
!1101 = !DIGlobalVariableExpression(var: !1102, expr: !DIExpression())
!1102 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !164, isLocal: true, isDefinition: true)
!1103 = !DIGlobalVariableExpression(var: !1104, expr: !DIExpression())
!1104 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !662, isLocal: true, isDefinition: true)
!1105 = !DIGlobalVariableExpression(var: !1106, expr: !DIExpression())
!1106 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1107, isLocal: true, isDefinition: true)
!1107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 208, align: 8, elements: !1108)
!1108 = !{!1109}
!1109 = !DISubrange(count: 26, lowerBound: 0)
!1110 = !DIGlobalVariableExpression(var: !1111, expr: !DIExpression())
!1111 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !118, isLocal: true, isDefinition: true)
!1112 = !DIGlobalVariableExpression(var: !1113, expr: !DIExpression())
!1113 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1332, type: !697, isLocal: true, isDefinition: true)
!1114 = !DIGlobalVariableExpression(var: !1115, expr: !DIExpression())
!1115 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1332, type: !888, isLocal: true, isDefinition: true)
!1116 = !DIGlobalVariableExpression(var: !1117, expr: !DIExpression())
!1117 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !96, isLocal: true, isDefinition: true)
!1118 = !DIGlobalVariableExpression(var: !1119, expr: !DIExpression())
!1119 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1120, isLocal: true, isDefinition: true)
!1120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 344, align: 8, elements: !1121)
!1121 = !{!1122}
!1122 = !DISubrange(count: 43, lowerBound: 0)
!1123 = !DIGlobalVariableExpression(var: !1124, expr: !DIExpression())
!1124 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !141, isLocal: true, isDefinition: true)
!1125 = !DIGlobalVariableExpression(var: !1126, expr: !DIExpression())
!1126 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1127, isLocal: true, isDefinition: true)
!1127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 392, align: 8, elements: !1128)
!1128 = !{!1129}
!1129 = !DISubrange(count: 49, lowerBound: 0)
!1130 = !DIGlobalVariableExpression(var: !1131, expr: !DIExpression())
!1131 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !734, isLocal: true, isDefinition: true)
!1132 = !DIGlobalVariableExpression(var: !1133, expr: !DIExpression())
!1133 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !526, isLocal: true, isDefinition: true)
!1134 = !DIGlobalVariableExpression(var: !1135, expr: !DIExpression())
!1135 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !123, isLocal: true, isDefinition: true)
!1136 = !DIGlobalVariableExpression(var: !1137, expr: !DIExpression())
!1137 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1138, isLocal: true, isDefinition: true)
!1138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 544, align: 8, elements: !1139)
!1139 = !{!1140}
!1140 = !DISubrange(count: 68, lowerBound: 0)
!1141 = !DIGlobalVariableExpression(var: !1142, expr: !DIExpression())
!1142 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1260, type: !764, isLocal: true, isDefinition: true)
!1143 = !DIGlobalVariableExpression(var: !1144, expr: !DIExpression())
!1144 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1260, type: !164, isLocal: true, isDefinition: true)
!1145 = !DIGlobalVariableExpression(var: !1146, expr: !DIExpression())
!1146 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1085, isLocal: true, isDefinition: true)
!1147 = !DIGlobalVariableExpression(var: !1148, expr: !DIExpression())
!1148 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1149, isLocal: true, isDefinition: true)
!1149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 432, align: 8, elements: !1150)
!1150 = !{!1151}
!1151 = !DISubrange(count: 54, lowerBound: 0)
!1152 = !DIGlobalVariableExpression(var: !1153, expr: !DIExpression())
!1153 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !759, isLocal: true, isDefinition: true)
!1154 = !DIGlobalVariableExpression(var: !1155, expr: !DIExpression())
!1155 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !207, isLocal: true, isDefinition: true)
!1156 = !DIGlobalVariableExpression(var: !1157, expr: !DIExpression())
!1157 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1293, type: !212, isLocal: true, isDefinition: true)
!1158 = !DIGlobalVariableExpression(var: !1159, expr: !DIExpression())
!1159 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1293, type: !164, isLocal: true, isDefinition: true)
!1160 = !DIGlobalVariableExpression(var: !1161, expr: !DIExpression())
!1161 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1162, isLocal: true, isDefinition: true)
!1162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 416, align: 8, elements: !1163)
!1163 = !{!1164}
!1164 = !DISubrange(count: 52, lowerBound: 0)
!1165 = !DIGlobalVariableExpression(var: !1166, expr: !DIExpression())
!1166 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1167, isLocal: true, isDefinition: true)
!1167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 448, align: 8, elements: !1168)
!1168 = !{!1169}
!1169 = !DISubrange(count: 56, lowerBound: 0)
!1170 = !DIGlobalVariableExpression(var: !1171, expr: !DIExpression())
!1171 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1172, isLocal: true, isDefinition: true)
!1172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 368, align: 8, elements: !1173)
!1173 = !{!1174}
!1174 = !DISubrange(count: 46, lowerBound: 0)
!1175 = !DIGlobalVariableExpression(var: !1176, expr: !DIExpression())
!1176 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !141, isLocal: true, isDefinition: true)
!1177 = !DIGlobalVariableExpression(var: !1178, expr: !DIExpression())
!1178 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1179, isLocal: true, isDefinition: true)
!1179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 376, align: 8, elements: !1180)
!1180 = !{!1181}
!1181 = !DISubrange(count: 47, lowerBound: 0)
!1182 = !DIGlobalVariableExpression(var: !1183, expr: !DIExpression())
!1183 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !57, isLocal: true, isDefinition: true)
!1184 = !DIGlobalVariableExpression(var: !1185, expr: !DIExpression())
!1185 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1186, isLocal: true, isDefinition: true)
!1186 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 440, align: 8, elements: !1187)
!1187 = !{!1188}
!1188 = !DISubrange(count: 55, lowerBound: 0)
!1189 = !DIGlobalVariableExpression(var: !1190, expr: !DIExpression())
!1190 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !194, isLocal: true, isDefinition: true)
!1191 = !DIGlobalVariableExpression(var: !1192, expr: !DIExpression())
!1192 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !79, isLocal: true, isDefinition: true)
!1193 = !DIGlobalVariableExpression(var: !1194, expr: !DIExpression())
!1194 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !62, isLocal: true, isDefinition: true)
!1195 = !DIGlobalVariableExpression(var: !1196, expr: !DIExpression())
!1196 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !96, isLocal: true, isDefinition: true)
!1197 = !DIGlobalVariableExpression(var: !1198, expr: !DIExpression())
!1198 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !513, isLocal: true, isDefinition: true)
!1199 = !DIGlobalVariableExpression(var: !1200, expr: !DIExpression())
!1200 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1179, isLocal: true, isDefinition: true)
!1201 = !DIGlobalVariableExpression(var: !1202, expr: !DIExpression())
!1202 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1179, isLocal: true, isDefinition: true)
!1203 = !DIGlobalVariableExpression(var: !1204, expr: !DIExpression())
!1204 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !141, isLocal: true, isDefinition: true)
!1205 = !DIGlobalVariableExpression(var: !1206, expr: !DIExpression())
!1206 = distinct !DIGlobalVariable(scope: null, file: !548, line: 671, type: !237, isLocal: true, isDefinition: true)
!1207 = !DIGlobalVariableExpression(var: !1208, expr: !DIExpression())
!1208 = distinct !DIGlobalVariable(scope: null, file: !548, line: 671, type: !96, isLocal: true, isDefinition: true)
!1209 = !DIGlobalVariableExpression(var: !1210, expr: !DIExpression())
!1210 = distinct !DIGlobalVariable(scope: null, file: !548, line: 662, type: !410, isLocal: true, isDefinition: true)
!1211 = !DIGlobalVariableExpression(var: !1212, expr: !DIExpression())
!1212 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !74, isLocal: true, isDefinition: true)
!1213 = !DIGlobalVariableExpression(var: !1214, expr: !DIExpression())
!1214 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !91, isLocal: true, isDefinition: true)
!1215 = !DIGlobalVariableExpression(var: !1216, expr: !DIExpression())
!1216 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !697, isLocal: true, isDefinition: true)
!1217 = !DIGlobalVariableExpression(var: !1218, expr: !DIExpression())
!1218 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !563, isLocal: true, isDefinition: true)
!1219 = !DIGlobalVariableExpression(var: !1220, expr: !DIExpression())
!1220 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1127, isLocal: true, isDefinition: true)
!1221 = !DIGlobalVariableExpression(var: !1222, expr: !DIExpression())
!1222 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1092, isLocal: true, isDefinition: true)
!1223 = !DIGlobalVariableExpression(var: !1224, expr: !DIExpression())
!1224 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1085, isLocal: true, isDefinition: true)
!1225 = !DIGlobalVariableExpression(var: !1226, expr: !DIExpression())
!1226 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1227, isLocal: true, isDefinition: true)
!1227 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 688, align: 8, elements: !1228)
!1228 = !{!1229}
!1229 = !DISubrange(count: 86, lowerBound: 0)
!1230 = !DIGlobalVariableExpression(var: !1231, expr: !DIExpression())
!1231 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !526, isLocal: true, isDefinition: true)
!1232 = !DIGlobalVariableExpression(var: !1233, expr: !DIExpression())
!1233 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1234, isLocal: true, isDefinition: true)
!1234 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 408, align: 8, elements: !1235)
!1235 = !{!1236}
!1236 = !DISubrange(count: 51, lowerBound: 0)
!1237 = !DIGlobalVariableExpression(var: !1238, expr: !DIExpression())
!1238 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !222, isLocal: true, isDefinition: true)
!1239 = !DIGlobalVariableExpression(var: !1240, expr: !DIExpression())
!1240 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !109, isLocal: true, isDefinition: true)
!1241 = !DIGlobalVariableExpression(var: !1242, expr: !DIExpression())
!1242 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1808, type: !109, isLocal: true, isDefinition: true)
!1243 = !DIGlobalVariableExpression(var: !1244, expr: !DIExpression())
!1244 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !109, isLocal: true, isDefinition: true)
!1245 = !DIGlobalVariableExpression(var: !1246, expr: !DIExpression())
!1246 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1820, type: !109, isLocal: true, isDefinition: true)
!1247 = !DIGlobalVariableExpression(var: !1248, expr: !DIExpression())
!1248 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1249, isLocal: true, isDefinition: true)
!1249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 280, align: 8, elements: !1250)
!1250 = !{!1251}
!1251 = !DISubrange(count: 35, lowerBound: 0)
!1252 = !DIGlobalVariableExpression(var: !1253, expr: !DIExpression())
!1253 = distinct !DIGlobalVariable(name: "internal/reflectlite.zerobuffer", linkageName: "internal/reflectlite.zerobuffer", scope: !548, file: !548, line: 1895, type: !9, isLocal: false, isDefinition: true, align: 64)
!1254 = !DIGlobalVariableExpression(var: !1255, expr: !DIExpression())
!1255 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1901, type: !779, isLocal: true, isDefinition: true)
!1256 = !DIGlobalVariableExpression(var: !1257, expr: !DIExpression())
!1257 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1902, type: !779, isLocal: true, isDefinition: true)
!1258 = !DIGlobalVariableExpression(var: !1259, expr: !DIExpression())
!1259 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1902, type: !779, isLocal: true, isDefinition: true)
!1260 = !DIGlobalVariableExpression(var: !1261, expr: !DIExpression())
!1261 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1967, type: !922, isLocal: true, isDefinition: true)
!1262 = !DIGlobalVariableExpression(var: !1263, expr: !DIExpression())
!1263 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1967, type: !556, isLocal: true, isDefinition: true)
!1264 = !DIGlobalVariableExpression(var: !1265, expr: !DIExpression())
!1265 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1969, type: !922, isLocal: true, isDefinition: true)
!1266 = !DIGlobalVariableExpression(var: !1267, expr: !DIExpression())
!1267 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1969, type: !74, isLocal: true, isDefinition: true)
!1268 = !DIGlobalVariableExpression(var: !1269, expr: !DIExpression())
!1269 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1969, type: !123, isLocal: true, isDefinition: true)
!1270 = !DIGlobalVariableExpression(var: !1271, expr: !DIExpression())
!1271 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1092, isLocal: true, isDefinition: true)
!1272 = !DIGlobalVariableExpression(var: !1273, expr: !DIExpression())
!1273 = distinct !DIGlobalVariable(scope: null, file: !548, line: 2001, type: !1274, isLocal: true, isDefinition: true)
!1274 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 168, align: 8, elements: !1275)
!1275 = !{!1276}
!1276 = !DISubrange(count: 21, lowerBound: 0)
!1277 = !DIGlobalVariableExpression(var: !1278, expr: !DIExpression())
!1278 = distinct !DIGlobalVariable(scope: null, file: !548, line: 2001, type: !237, isLocal: true, isDefinition: true)
!1279 = !DIGlobalVariableExpression(var: !1280, expr: !DIExpression())
!1280 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !212, isLocal: true, isDefinition: true)
!1281 = !DIGlobalVariableExpression(var: !1282, expr: !DIExpression())
!1282 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !57, isLocal: true, isDefinition: true)
!1283 = !DIGlobalVariableExpression(var: !1284, expr: !DIExpression())
!1284 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !123, isLocal: true, isDefinition: true)
!1285 = !DIGlobalVariableExpression(var: !1286, expr: !DIExpression())
!1286 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1287, isLocal: true, isDefinition: true)
!1287 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 272, align: 8, elements: !1288)
!1288 = !{!1289}
!1289 = !DISubrange(count: 34, lowerBound: 0)
!1290 = !DIGlobalVariableExpression(var: !1291, expr: !DIExpression())
!1291 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !969, isLocal: true, isDefinition: true)
!1292 = !DIGlobalVariableExpression(var: !1293, expr: !DIExpression())
!1293 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !96, isLocal: true, isDefinition: true)
!1294 = !DIGlobalVariableExpression(var: !1295, expr: !DIExpression())
!1295 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1120, isLocal: true, isDefinition: true)
!1296 = !DIGlobalVariableExpression(var: !1297, expr: !DIExpression())
!1297 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !526, isLocal: true, isDefinition: true)
!1298 = !DIGlobalVariableExpression(var: !1299, expr: !DIExpression())
!1299 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !774, isLocal: true, isDefinition: true)
!1300 = !DIGlobalVariableExpression(var: !1301, expr: !DIExpression())
!1301 = distinct !DIGlobalVariable(scope: null, file: !548, line: 1, type: !1095, isLocal: true, isDefinition: true)
!1302 = !DIGlobalVariableExpression(var: !1303, expr: !DIExpression())
!1303 = distinct !DIGlobalVariable(scope: null, file: !1304, line: 1, type: !164, isLocal: true, isDefinition: true)
!1304 = !DIFile(filename: "visiblefields.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/reflectlite")
!1305 = !DIGlobalVariableExpression(var: !1306, expr: !DIExpression())
!1306 = distinct !DIGlobalVariable(scope: null, file: !1304, line: 1, type: !764, isLocal: true, isDefinition: true)
!1307 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !1308)
!1308 = !{!1309, !1312, !1314, !1316}
!1309 = !DIGlobalVariableExpression(var: !1310, expr: !DIExpression())
!1310 = distinct !DIGlobalVariable(scope: null, file: !1311, line: 1, type: !539, isLocal: true, isDefinition: true)
!1311 = !DIFile(filename: "checkpoint.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime/interrupt")
!1312 = !DIGlobalVariableExpression(var: !1313, expr: !DIExpression())
!1313 = distinct !DIGlobalVariable(name: "type *string", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1314 = !DIGlobalVariableExpression(var: !1315, expr: !DIExpression())
!1315 = distinct !DIGlobalVariable(name: "type string", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1316 = !DIGlobalVariableExpression(var: !1317, expr: !DIExpression())
!1317 = distinct !DIGlobalVariable(scope: null, file: !1311, line: 1, type: !212, isLocal: true, isDefinition: true)
!1318 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !1319)
!1319 = !{!1320, !1323, !1329, !0}
!1320 = !DIGlobalVariableExpression(var: !1321, expr: !DIExpression())
!1321 = distinct !DIGlobalVariable(scope: null, file: !1322, line: 1, type: !563, isLocal: true, isDefinition: true)
!1322 = !DIFile(filename: "mutex-cooperative.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/task")
!1323 = !DIGlobalVariableExpression(var: !1324, expr: !DIExpression())
!1324 = distinct !DIGlobalVariable(scope: null, file: !1325, line: 1, type: !1326, isLocal: true, isDefinition: true)
!1325 = !DIFile(filename: "queue.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/task")
!1326 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 496, align: 8, elements: !1327)
!1327 = !{!1328}
!1328 = !DISubrange(count: 62, lowerBound: 0)
!1329 = !DIGlobalVariableExpression(var: !1330, expr: !DIExpression())
!1330 = distinct !DIGlobalVariable(scope: null, file: !1325, line: 1, type: !1326, isLocal: true, isDefinition: true)
!1331 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!1332 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !1333)
!1333 = !{!29, !33, !1334, !35, !1337, !1340, !1343, !1345, !1347, !1350, !1352, !1354, !1356, !1365, !1367, !1369, !1376, !1378, !1380, !1382, !1384, !1386, !1388, !1390, !1392, !1395, !1397, !54, !60, !65, !70, !72, !77, !1400, !1403, !1410, !1413, !1416, !1418, !1420, !1422, !1424, !1427, !1430, !1432, !82, !85, !1434, !1437, !1440, !88, !94, !99, !1442, !1444, !101, !1446, !1448, !1450, !1452, !1454, !1456, !1458, !1460, !1462, !1464, !1467, !1469, !1471, !1473, !1475, !1477, !1479, !1481, !1483, !1485, !1487, !1489, !1491, !106, !1493, !1495, !1497, !1499, !112, !1501, !114, !116, !121, !126, !128, !133, !135, !137, !139, !144, !156, !158, !160, !162, !1508, !167, !1510, !1512, !1515, !1517, !1519, !1532, !1534, !1536, !1581, !1583, !1585, !1587, !1589, !1591, !169, !1593, !1595, !1597, !1599, !1601, !1603, !1605, !1610, !1613, !1615, !1622, !1624, !1626, !1628, !1630, !1632, !1634, !1636, !1638, !1640, !1642, !1644, !1646, !1648, !1650, !1652, !1658, !1660, !1666, !1668, !1670, !1672, !1674, !1676, !1682, !1688, !1694, !1703, !1705, !1707, !1709, !1711, !1713, !1715, !1717, !1719, !1721, !1726, !1728, !1730, !1732, !1734, !1736, !1738, !1740, !1742, !1744, !1746, !1748, !1750, !1752, !1754, !1756, !1758, !1760, !1762, !1764, !1766, !1768, !1770, !1772, !1774, !1776, !1778, !1780, !1782, !1784, !1786, !1795, !1801, !1803, !1805, !1807, !1809, !1815, !1821, !1823, !1825, !1827, !1829, !1831, !1837, !1839, !1848, !1850, !1852, !1855, !1857}
!1334 = !DIGlobalVariableExpression(var: !1335, expr: !DIExpression())
!1335 = distinct !DIGlobalVariable(name: "runtime.inf", linkageName: "runtime.inf", scope: !1336, file: !1336, line: 9, type: !276, isLocal: false, isDefinition: true, align: 64)
!1336 = !DIFile(filename: "float.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1337 = !DIGlobalVariableExpression(var: !1338, expr: !DIExpression())
!1338 = distinct !DIGlobalVariable(scope: null, file: !1339, line: 162, type: !118, isLocal: true, isDefinition: true)
!1339 = !DIFile(filename: "chan.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1340 = !DIGlobalVariableExpression(var: !1341, expr: !DIExpression())
!1341 = distinct !DIGlobalVariable(scope: null, file: !1339, line: 1, type: !1342, isLocal: true, isDefinition: true)
!1342 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 176, align: 8, elements: !610)
!1343 = !DIGlobalVariableExpression(var: !1344, expr: !DIExpression())
!1344 = distinct !DIGlobalVariable(name: "reflect/types.signature:Error:func:{}{basic:string}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1345 = !DIGlobalVariableExpression(var: !1346, expr: !DIExpression())
!1346 = distinct !DIGlobalVariable(name: "reflect/types.signature:RuntimeError:func:{}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1347 = !DIGlobalVariableExpression(var: !1348, expr: !DIExpression())
!1348 = distinct !DIGlobalVariable(scope: null, file: !1349, line: 1, type: !67, isLocal: true, isDefinition: true)
!1349 = !DIFile(filename: "error.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1350 = !DIGlobalVariableExpression(var: !1351, expr: !DIExpression())
!1351 = distinct !DIGlobalVariable(scope: null, file: !1349, line: 1, type: !513, isLocal: true, isDefinition: true)
!1352 = !DIGlobalVariableExpression(var: !1353, expr: !DIExpression())
!1353 = distinct !DIGlobalVariable(scope: null, file: !1349, line: 1, type: !67, isLocal: true, isDefinition: true)
!1354 = !DIGlobalVariableExpression(var: !1355, expr: !DIExpression())
!1355 = distinct !DIGlobalVariable(scope: null, file: !1349, line: 1, type: !539, isLocal: true, isDefinition: true)
!1356 = !DIGlobalVariableExpression(var: !1357, expr: !DIExpression())
!1357 = distinct !DIGlobalVariable(name: "type *runtime.plainError", scope: !41, file: !41, line: 1, type: !1358, isLocal: false, isDefinition: true, align: 64)
!1358 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1359)
!1359 = !{!572, !573, !574, !575, !1360}
!1360 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1361, size: 192, align: 64, offset: 192)
!1361 = !DICompositeType(tag: DW_TAG_structure_type, size: 192, align: 64, elements: !1362)
!1362 = !{!579, !1363}
!1363 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1364, size: 128, align: 64, offset: 64)
!1364 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, align: 64, elements: !615)
!1365 = !DIGlobalVariableExpression(var: !1366, expr: !DIExpression())
!1366 = distinct !DIGlobalVariable(name: "type *string", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1367 = !DIGlobalVariableExpression(var: !1368, expr: !DIExpression())
!1368 = distinct !DIGlobalVariable(name: "type string", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1369 = !DIGlobalVariableExpression(var: !1370, expr: !DIExpression())
!1370 = distinct !DIGlobalVariable(name: "type runtime.plainError", scope: !41, file: !41, line: 1, type: !1371, isLocal: false, isDefinition: true, align: 64)
!1371 = !DICompositeType(tag: DW_TAG_structure_type, size: 704, align: 64, elements: !1372)
!1372 = !{!572, !573, !574, !604, !605, !606, !1373, !1374}
!1373 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1361, size: 192, align: 64, offset: 320)
!1374 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1375, size: 152, align: 8, offset: 512)
!1375 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 152, align: 8, elements: !1024)
!1376 = !DIGlobalVariableExpression(var: !1377, expr: !DIExpression())
!1377 = distinct !DIGlobalVariable(scope: null, file: !1339, line: 1, type: !96, isLocal: true, isDefinition: true)
!1378 = !DIGlobalVariableExpression(var: !1379, expr: !DIExpression())
!1379 = distinct !DIGlobalVariable(scope: null, file: !1339, line: 1, type: !1342, isLocal: true, isDefinition: true)
!1380 = !DIGlobalVariableExpression(var: !1381, expr: !DIExpression())
!1381 = distinct !DIGlobalVariable(scope: null, file: !1339, line: 1, type: !734, isLocal: true, isDefinition: true)
!1382 = !DIGlobalVariableExpression(var: !1383, expr: !DIExpression())
!1383 = distinct !DIGlobalVariable(scope: null, file: !1339, line: 1, type: !96, isLocal: true, isDefinition: true)
!1384 = !DIGlobalVariableExpression(var: !1385, expr: !DIExpression())
!1385 = distinct !DIGlobalVariable(scope: null, file: !1339, line: 1, type: !734, isLocal: true, isDefinition: true)
!1386 = !DIGlobalVariableExpression(var: !1387, expr: !DIExpression())
!1387 = distinct !DIGlobalVariable(scope: null, file: !1339, line: 1, type: !141, isLocal: true, isDefinition: true)
!1388 = !DIGlobalVariableExpression(var: !1389, expr: !DIExpression())
!1389 = distinct !DIGlobalVariable(scope: null, file: !1339, line: 1, type: !526, isLocal: true, isDefinition: true)
!1390 = !DIGlobalVariableExpression(var: !1391, expr: !DIExpression())
!1391 = distinct !DIGlobalVariable(scope: null, file: !1339, line: 1, type: !1100, isLocal: true, isDefinition: true)
!1392 = !DIGlobalVariableExpression(var: !1393, expr: !DIExpression())
!1393 = distinct !DIGlobalVariable(name: "runtime.chanSelectLock", linkageName: "runtime.chanSelectLock", scope: !1339, file: !1339, line: 502, type: !1394, isLocal: false, isDefinition: true, align: 8)
!1394 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.PMutex", baseType: !14)
!1395 = !DIGlobalVariableExpression(var: !1396, expr: !DIExpression())
!1396 = distinct !DIGlobalVariable(scope: null, file: !1339, line: 1, type: !1172, isLocal: true, isDefinition: true)
!1397 = !DIGlobalVariableExpression(var: !1398, expr: !DIExpression())
!1398 = distinct !DIGlobalVariable(scope: null, file: !1399, line: 1, type: !79, isLocal: true, isDefinition: true)
!1399 = !DIFile(filename: "debug.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1400 = !DIGlobalVariableExpression(var: !1401, expr: !DIExpression())
!1401 = distinct !DIGlobalVariable(scope: null, file: !1402, line: 13, type: !96, isLocal: true, isDefinition: true)
!1402 = !DIFile(filename: "env.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1403 = !DIGlobalVariableExpression(var: !1404, expr: !DIExpression())
!1404 = distinct !DIGlobalVariable(name: "runtime.godebugUpdate", linkageName: "runtime.godebugUpdate", scope: !1405, file: !1405, line: 149, type: !1406, isLocal: false, isDefinition: true, align: 64)
!1405 = !DIFile(filename: "runtime.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1406 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !1407)
!1407 = !{!1408, !1409}
!1408 = !DIDerivedType(tag: DW_TAG_member, name: "context", baseType: !9, size: 64, align: 64)
!1409 = !DIDerivedType(tag: DW_TAG_member, name: "fn", baseType: !9, size: 64, align: 64, offset: 64)
!1410 = !DIGlobalVariableExpression(var: !1411, expr: !DIExpression())
!1411 = distinct !DIGlobalVariable(name: "runtime.buildVersion", linkageName: "runtime.buildVersion", scope: !1412, file: !1412, line: 10, type: !502, isLocal: false, isDefinition: true, align: 64)
!1412 = !DIFile(filename: "extern.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1413 = !DIGlobalVariableExpression(var: !1414, expr: !DIExpression())
!1414 = distinct !DIGlobalVariable(name: "runtime.gcTotalAlloc", linkageName: "runtime.gcTotalAlloc", scope: !1415, file: !1415, line: 16, type: !11, isLocal: false, isDefinition: true, align: 64)
!1415 = !DIFile(filename: "gc_none.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1416 = !DIGlobalVariableExpression(var: !1417, expr: !DIExpression())
!1417 = distinct !DIGlobalVariable(name: "runtime.gcMallocs", linkageName: "runtime.gcMallocs", scope: !1415, file: !1415, line: 17, type: !11, isLocal: false, isDefinition: true, align: 64)
!1418 = !DIGlobalVariableExpression(var: !1419, expr: !DIExpression())
!1419 = distinct !DIGlobalVariable(name: "runtime.gcFrees", linkageName: "runtime.gcFrees", scope: !1415, file: !1415, line: 18, type: !11, isLocal: false, isDefinition: true, align: 64)
!1420 = !DIGlobalVariableExpression(var: !1421, expr: !DIExpression())
!1421 = distinct !DIGlobalVariable(name: "runtime.gcScanState", linkageName: "runtime.gcScanState", scope: !1415, file: !1415, line: 19, type: !150, isLocal: false, isDefinition: true, align: 32)
!1422 = !DIGlobalVariableExpression(var: !1423, expr: !DIExpression())
!1423 = distinct !DIGlobalVariable(scope: null, file: !1415, line: 1, type: !1342, isLocal: true, isDefinition: true)
!1424 = !DIGlobalVariableExpression(var: !1425, expr: !DIExpression())
!1425 = distinct !DIGlobalVariable(scope: null, file: !1426, line: 1, type: !1120, isLocal: true, isDefinition: true)
!1426 = !DIFile(filename: "hashmap.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1427 = !DIGlobalVariableExpression(var: !1428, expr: !DIExpression())
!1428 = distinct !DIGlobalVariable(scope: null, file: !1429, line: 83, type: !237, isLocal: true, isDefinition: true)
!1429 = !DIFile(filename: "interface.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1430 = !DIGlobalVariableExpression(var: !1431, expr: !DIExpression())
!1431 = distinct !DIGlobalVariable(scope: null, file: !1429, line: 1, type: !1120, isLocal: true, isDefinition: true)
!1432 = !DIGlobalVariableExpression(var: !1433, expr: !DIExpression())
!1433 = distinct !DIGlobalVariable(scope: null, file: !1429, line: 1, type: !67, isLocal: true, isDefinition: true)
!1434 = !DIGlobalVariableExpression(var: !1435, expr: !DIExpression())
!1435 = distinct !DIGlobalVariable(scope: null, file: !1436, line: 1, type: !130, isLocal: true, isDefinition: true)
!1436 = !DIFile(filename: "os_darwin.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1437 = !DIGlobalVariableExpression(var: !1438, expr: !DIExpression())
!1438 = distinct !DIGlobalVariable(scope: null, file: !1439, line: 1, type: !79, isLocal: true, isDefinition: true)
!1439 = !DIFile(filename: "os_darwin_go126.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1440 = !DIGlobalVariableExpression(var: !1441, expr: !DIExpression())
!1441 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !96, isLocal: true, isDefinition: true)
!1442 = !DIGlobalVariableExpression(var: !1443, expr: !DIExpression())
!1443 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1274, isLocal: true, isDefinition: true)
!1444 = !DIGlobalVariableExpression(var: !1445, expr: !DIExpression())
!1445 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !67, isLocal: true, isDefinition: true)
!1446 = !DIGlobalVariableExpression(var: !1447, expr: !DIExpression())
!1447 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !563, isLocal: true, isDefinition: true)
!1448 = !DIGlobalVariableExpression(var: !1449, expr: !DIExpression())
!1449 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !697, isLocal: true, isDefinition: true)
!1450 = !DIGlobalVariableExpression(var: !1451, expr: !DIExpression())
!1451 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !697, isLocal: true, isDefinition: true)
!1452 = !DIGlobalVariableExpression(var: !1453, expr: !DIExpression())
!1453 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1092, isLocal: true, isDefinition: true)
!1454 = !DIGlobalVariableExpression(var: !1455, expr: !DIExpression())
!1455 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1162, isLocal: true, isDefinition: true)
!1456 = !DIGlobalVariableExpression(var: !1457, expr: !DIExpression())
!1457 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1342, isLocal: true, isDefinition: true)
!1458 = !DIGlobalVariableExpression(var: !1459, expr: !DIExpression())
!1459 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1014, isLocal: true, isDefinition: true)
!1460 = !DIGlobalVariableExpression(var: !1461, expr: !DIExpression())
!1461 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !118, isLocal: true, isDefinition: true)
!1462 = !DIGlobalVariableExpression(var: !1463, expr: !DIExpression())
!1463 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1, type: !1162, isLocal: true, isDefinition: true)
!1464 = !DIGlobalVariableExpression(var: !1465, expr: !DIExpression())
!1465 = distinct !DIGlobalVariable(scope: null, file: !1466, line: 1, type: !888, isLocal: true, isDefinition: true)
!1466 = !DIFile(filename: "poll.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1467 = !DIGlobalVariableExpression(var: !1468, expr: !DIExpression())
!1468 = distinct !DIGlobalVariable(scope: null, file: !1466, line: 1, type: !1342, isLocal: true, isDefinition: true)
!1469 = !DIGlobalVariableExpression(var: !1470, expr: !DIExpression())
!1470 = distinct !DIGlobalVariable(scope: null, file: !1466, line: 1, type: !1100, isLocal: true, isDefinition: true)
!1471 = !DIGlobalVariableExpression(var: !1472, expr: !DIExpression())
!1472 = distinct !DIGlobalVariable(scope: null, file: !1466, line: 1, type: !662, isLocal: true, isDefinition: true)
!1473 = !DIGlobalVariableExpression(var: !1474, expr: !DIExpression())
!1474 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !109, isLocal: true, isDefinition: true)
!1475 = !DIGlobalVariableExpression(var: !1476, expr: !DIExpression())
!1476 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1477 = !DIGlobalVariableExpression(var: !1478, expr: !DIExpression())
!1478 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1479 = !DIGlobalVariableExpression(var: !1480, expr: !DIExpression())
!1480 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !109, isLocal: true, isDefinition: true)
!1481 = !DIGlobalVariableExpression(var: !1482, expr: !DIExpression())
!1482 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1483 = !DIGlobalVariableExpression(var: !1484, expr: !DIExpression())
!1484 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1485 = !DIGlobalVariableExpression(var: !1486, expr: !DIExpression())
!1486 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !614, isLocal: true, isDefinition: true)
!1487 = !DIGlobalVariableExpression(var: !1488, expr: !DIExpression())
!1488 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !614, isLocal: true, isDefinition: true)
!1489 = !DIGlobalVariableExpression(var: !1490, expr: !DIExpression())
!1490 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1491 = !DIGlobalVariableExpression(var: !1492, expr: !DIExpression())
!1492 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !109, isLocal: true, isDefinition: true)
!1493 = !DIGlobalVariableExpression(var: !1494, expr: !DIExpression())
!1494 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !74, isLocal: true, isDefinition: true)
!1495 = !DIGlobalVariableExpression(var: !1496, expr: !DIExpression())
!1496 = distinct !DIGlobalVariable(scope: null, file: !108, line: 1, type: !513, isLocal: true, isDefinition: true)
!1497 = !DIGlobalVariableExpression(var: !1498, expr: !DIExpression())
!1498 = distinct !DIGlobalVariable(name: "runtime.goroot", linkageName: "runtime.goroot", scope: !1405, file: !1405, line: 34, type: !502, isLocal: false, isDefinition: true, align: 64)
!1499 = !DIGlobalVariableExpression(var: !1500, expr: !DIExpression())
!1500 = distinct !DIGlobalVariable(scope: null, file: !1405, line: 1, type: !563, isLocal: true, isDefinition: true)
!1501 = !DIGlobalVariableExpression(var: !1502, expr: !DIExpression())
!1502 = distinct !DIGlobalVariable(name: "runtime.args", linkageName: "runtime.args", scope: !37, file: !37, line: 107, type: !1503, isLocal: false, isDefinition: true, align: 64)
!1503 = !DICompositeType(tag: DW_TAG_structure_type, name: "[]string", size: 192, align: 64, elements: !1504)
!1504 = !{!1505, !506, !1507}
!1505 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", baseType: !1506, size: 64, align: 64)
!1506 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !502, size: 64, align: 64, dwarfAddressSpace: 0)
!1507 = !DIDerivedType(tag: DW_TAG_member, name: "cap", baseType: !38, size: 64, align: 64, offset: 128)
!1508 = !DIGlobalVariableExpression(var: !1509, expr: !DIExpression())
!1509 = distinct !DIGlobalVariable(name: "runtime.hasSignals", linkageName: "runtime.hasSignals", scope: !37, file: !37, line: 365, type: !21, isLocal: false, isDefinition: true, align: 8)
!1510 = !DIGlobalVariableExpression(var: !1511, expr: !DIExpression())
!1511 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !662, isLocal: true, isDefinition: true)
!1512 = !DIGlobalVariableExpression(var: !1513, expr: !DIExpression())
!1513 = distinct !DIGlobalVariable(name: "runtime.signalWatcherStarted", linkageName: "runtime.signalWatcherStarted", scope: !37, file: !37, line: 400, type: !1514, isLocal: false, isDefinition: true, align: 32)
!1514 = !DIDerivedType(tag: DW_TAG_typedef, name: "sync/atomic.Bool", baseType: !151)
!1515 = !DIGlobalVariableExpression(var: !1516, expr: !DIExpression())
!1516 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !662, isLocal: true, isDefinition: true)
!1517 = !DIGlobalVariableExpression(var: !1518, expr: !DIExpression())
!1518 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !662, isLocal: true, isDefinition: true)
!1519 = !DIGlobalVariableExpression(var: !1520, expr: !DIExpression())
!1520 = distinct !DIGlobalVariable(name: "runtime.signalRecvWaiter", linkageName: "runtime.signalRecvWaiter", scope: !37, file: !37, line: 479, type: !1521, isLocal: false, isDefinition: true, align: 64)
!1521 = !DIDerivedType(tag: DW_TAG_typedef, name: "sync/atomic.Pointer[internal/task.Task]", baseType: !1522)
!1522 = !DICompositeType(tag: DW_TAG_structure_type, size: 64, align: 64, elements: !1523)
!1523 = !{!1524, !153, !1531}
!1524 = !DIDerivedType(tag: DW_TAG_member, name: "_", baseType: !1525, align: 64)
!1525 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1526, align: 64, elements: !598)
!1526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1527, size: 64, align: 64, dwarfAddressSpace: 0)
!1527 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.Task", baseType: !1528)
!1528 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1529)
!1529 = !{!1530, !8, !10, !12, !16, !18, !20, !22, !23, !24, !25, !27, !28}
!1530 = !DIDerivedType(tag: DW_TAG_member, name: "Next", baseType: !1526, size: 64, align: 64)
!1531 = !DIDerivedType(tag: DW_TAG_member, name: "v", baseType: !9, size: 64, align: 64)
!1532 = !DIGlobalVariableExpression(var: !1533, expr: !DIExpression())
!1533 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !969, isLocal: true, isDefinition: true)
!1534 = !DIGlobalVariableExpression(var: !1535, expr: !DIExpression())
!1535 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1, type: !164, isLocal: true, isDefinition: true)
!1536 = !DIGlobalVariableExpression(var: !1537, expr: !DIExpression())
!1537 = distinct !DIGlobalVariable(name: "runtime.timerQueue", linkageName: "runtime.timerQueue", scope: !1538, file: !1538, line: 7, type: !1539, isLocal: false, isDefinition: true, align: 64)
!1538 = !DIFile(filename: "scheduler.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1539 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1540, size: 64, align: 64, dwarfAddressSpace: 0)
!1540 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.timerNode", baseType: !1541)
!1541 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1542)
!1542 = !{!1543, !1544, !1578, !1579, !1580}
!1543 = !DIDerivedType(tag: DW_TAG_member, name: "next", baseType: !1539, size: 64, align: 64)
!1544 = !DIDerivedType(tag: DW_TAG_member, name: "timer", baseType: !1545, size: 64, align: 64, offset: 64)
!1545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1546, size: 64, align: 64, dwarfAddressSpace: 0)
!1546 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.timer", baseType: !1547)
!1547 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !1548)
!1548 = !{!1549, !1551, !1553, !1554, !1555, !1557}
!1549 = !DIDerivedType(tag: DW_TAG_member, name: "lock", baseType: !1550, align: 8)
!1550 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.timerLock", baseType: !1394)
!1551 = !DIDerivedType(tag: DW_TAG_member, name: "when", baseType: !1552, size: 64, align: 64)
!1552 = !DIBasicType(name: "int64", size: 64, encoding: DW_ATE_signed)
!1553 = !DIDerivedType(tag: DW_TAG_member, name: "period", baseType: !1552, size: 64, align: 64, offset: 64)
!1554 = !DIDerivedType(tag: DW_TAG_member, name: "f", baseType: !1406, size: 128, align: 64, offset: 128)
!1555 = !DIDerivedType(tag: DW_TAG_member, name: "arg", baseType: !1556, size: 128, align: 64, offset: 256)
!1556 = !DIDerivedType(tag: DW_TAG_typedef, name: "any", baseType: !263)
!1557 = !DIDerivedType(tag: DW_TAG_member, name: "synctest", baseType: !1558, size: 64, align: 64, offset: 384)
!1558 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1559, size: 64, align: 64, dwarfAddressSpace: 0)
!1559 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.synctestBubble", baseType: !1560)
!1560 = !DICompositeType(tag: DW_TAG_structure_type, size: 704, align: 64, elements: !1561)
!1561 = !{!1562, !1564, !1565, !1566, !1567, !1568, !1569, !1571, !1572, !1573, !1574, !1575, !1576, !1577}
!1562 = !DIDerivedType(tag: DW_TAG_member, name: "lock", baseType: !1563, align: 8)
!1563 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.synctestLock", baseType: !1394)
!1564 = !DIDerivedType(tag: DW_TAG_member, name: "timers", baseType: !1539, size: 64, align: 64)
!1565 = !DIDerivedType(tag: DW_TAG_member, name: "firingTimers", baseType: !1539, size: 64, align: 64, offset: 64)
!1566 = !DIDerivedType(tag: DW_TAG_member, name: "root", baseType: !1526, size: 64, align: 64, offset: 128)
!1567 = !DIDerivedType(tag: DW_TAG_member, name: "main", baseType: !1526, size: 64, align: 64, offset: 192)
!1568 = !DIDerivedType(tag: DW_TAG_member, name: "waiter", baseType: !1526, size: 64, align: 64, offset: 256)
!1569 = !DIDerivedType(tag: DW_TAG_member, name: "total", baseType: !1570, size: 64, align: 64, offset: 320)
!1570 = !DIBasicType(name: "int", size: 64, encoding: DW_ATE_signed)
!1571 = !DIDerivedType(tag: DW_TAG_member, name: "running", baseType: !1570, size: 64, align: 64, offset: 384)
!1572 = !DIDerivedType(tag: DW_TAG_member, name: "active", baseType: !1570, size: 64, align: 64, offset: 448)
!1573 = !DIDerivedType(tag: DW_TAG_member, name: "rootSleeping", baseType: !21, size: 8, align: 8, offset: 512)
!1574 = !DIDerivedType(tag: DW_TAG_member, name: "waiting", baseType: !21, size: 8, align: 8, offset: 520)
!1575 = !DIDerivedType(tag: DW_TAG_member, name: "done", baseType: !21, size: 8, align: 8, offset: 528)
!1576 = !DIDerivedType(tag: DW_TAG_member, name: "now", baseType: !1552, size: 64, align: 64, offset: 576)
!1577 = !DIDerivedType(tag: DW_TAG_member, name: "timerSeq", baseType: !32, size: 32, align: 32, offset: 640)
!1578 = !DIDerivedType(tag: DW_TAG_member, name: "callback", baseType: !1406, size: 128, align: 64, offset: 128)
!1579 = !DIDerivedType(tag: DW_TAG_member, name: "firingNext", baseType: !1539, size: 64, align: 64, offset: 256)
!1580 = !DIDerivedType(tag: DW_TAG_member, name: "stopped", baseType: !21, size: 8, align: 8, offset: 320)
!1581 = !DIGlobalVariableExpression(var: !1582, expr: !DIExpression())
!1582 = distinct !DIGlobalVariable(scope: null, file: !1538, line: 12, type: !109, isLocal: true, isDefinition: true)
!1583 = !DIGlobalVariableExpression(var: !1584, expr: !DIExpression())
!1584 = distinct !DIGlobalVariable(scope: null, file: !1538, line: 19, type: !109, isLocal: true, isDefinition: true)
!1585 = !DIGlobalVariableExpression(var: !1586, expr: !DIExpression())
!1586 = distinct !DIGlobalVariable(scope: null, file: !1538, line: 26, type: !109, isLocal: true, isDefinition: true)
!1587 = !DIGlobalVariableExpression(var: !1588, expr: !DIExpression())
!1588 = distinct !DIGlobalVariable(scope: null, file: !1538, line: 1, type: !91, isLocal: true, isDefinition: true)
!1589 = !DIGlobalVariableExpression(var: !1590, expr: !DIExpression())
!1590 = distinct !DIGlobalVariable(scope: null, file: !1538, line: 1, type: !141, isLocal: true, isDefinition: true)
!1591 = !DIGlobalVariableExpression(var: !1592, expr: !DIExpression())
!1592 = distinct !DIGlobalVariable(name: "runtime.firingTimers", linkageName: "runtime.firingTimers", scope: !1538, file: !1538, line: 60, type: !1539, isLocal: false, isDefinition: true, align: 64)
!1593 = !DIGlobalVariableExpression(var: !1594, expr: !DIExpression())
!1594 = distinct !DIGlobalVariable(name: "runtime.schedulerExit", linkageName: "runtime.schedulerExit", scope: !171, file: !171, line: 19, type: !21, isLocal: false, isDefinition: true, align: 8)
!1595 = !DIGlobalVariableExpression(var: !1596, expr: !DIExpression())
!1596 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !118, isLocal: true, isDefinition: true)
!1597 = !DIGlobalVariableExpression(var: !1598, expr: !DIExpression())
!1598 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !764, isLocal: true, isDefinition: true)
!1599 = !DIGlobalVariableExpression(var: !1600, expr: !DIExpression())
!1600 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !764, isLocal: true, isDefinition: true)
!1601 = !DIGlobalVariableExpression(var: !1602, expr: !DIExpression())
!1602 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !764, isLocal: true, isDefinition: true)
!1603 = !DIGlobalVariableExpression(var: !1604, expr: !DIExpression())
!1604 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !759, isLocal: true, isDefinition: true)
!1605 = !DIGlobalVariableExpression(var: !1606, expr: !DIExpression())
!1606 = distinct !DIGlobalVariable(scope: null, file: !171, line: 1, type: !1607, isLocal: true, isDefinition: true)
!1607 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 536, align: 8, elements: !1608)
!1608 = !{!1609}
!1609 = !DISubrange(count: 67, lowerBound: 0)
!1610 = !DIGlobalVariableExpression(var: !1611, expr: !DIExpression())
!1611 = distinct !DIGlobalVariable(scope: null, file: !1612, line: 1, type: !130, isLocal: true, isDefinition: true)
!1612 = !DIFile(filename: "sync.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1613 = !DIGlobalVariableExpression(var: !1614, expr: !DIExpression())
!1614 = distinct !DIGlobalVariable(scope: null, file: !1612, line: 1, type: !130, isLocal: true, isDefinition: true)
!1615 = !DIGlobalVariableExpression(var: !1616, expr: !DIExpression())
!1616 = distinct !DIGlobalVariable(name: "runtime.synctestEnabled", linkageName: "runtime.synctestEnabled", scope: !1617, file: !1617, line: 10, type: !1618, isLocal: false, isDefinition: true, align: 32)
!1617 = !DIFile(filename: "synctest.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1618 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.Uint32", baseType: !1619)
!1619 = !DIDerivedType(tag: DW_TAG_typedef, name: "internal/task.pseudoAtomic[uint32]", baseType: !1620)
!1620 = !DICompositeType(tag: DW_TAG_structure_type, size: 32, align: 32, elements: !1621)
!1621 = !{!155}
!1622 = !DIGlobalVariableExpression(var: !1623, expr: !DIExpression())
!1623 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 181, type: !774, isLocal: true, isDefinition: true)
!1624 = !DIGlobalVariableExpression(var: !1625, expr: !DIExpression())
!1625 = distinct !DIGlobalVariable(name: "reflect/types.signature:DataAtomicUint32:func:{}{pointer:named:internal/task.pseudoAtomic[basic:uint32]}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1626 = !DIGlobalVariableExpression(var: !1627, expr: !DIExpression())
!1627 = distinct !DIGlobalVariable(name: "reflect/types.signature:DataUint32:func:{}{basic:uint32}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1628 = !DIGlobalVariableExpression(var: !1629, expr: !DIExpression())
!1629 = distinct !DIGlobalVariable(name: "reflect/types.signature:Resume:func:{}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1630 = !DIGlobalVariableExpression(var: !1631, expr: !DIExpression())
!1631 = distinct !DIGlobalVariable(name: "reflect/types.signature:SetDataUint32:func:{basic:uint32}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1632 = !DIGlobalVariableExpression(var: !1633, expr: !DIExpression())
!1633 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/task.tail:func:{}{pointer:named:internal/task.Task}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1634 = !DIGlobalVariableExpression(var: !1635, expr: !DIExpression())
!1635 = distinct !DIGlobalVariable(name: "type *struct{Next *internal/task.Task; Ptr unsafe.Pointer; Data uint64; gcData internal/task.gcData; state internal/task.state; FipsIndicator uint8; FipsOnlyBypass bool; RunState uint8; Exited bool; SynctestBlocked bool; Affinity internal/task.Affinity; DeferFrame unsafe.Pointer; SynctestBubble unsafe.Pointer}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1636 = !DIGlobalVariableExpression(var: !1637, expr: !DIExpression())
!1637 = distinct !DIGlobalVariable(name: "type *unsafe.Pointer", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1638 = !DIGlobalVariableExpression(var: !1639, expr: !DIExpression())
!1639 = distinct !DIGlobalVariable(name: "type unsafe.Pointer", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1640 = !DIGlobalVariableExpression(var: !1641, expr: !DIExpression())
!1641 = distinct !DIGlobalVariable(name: "type *uint64", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1642 = !DIGlobalVariableExpression(var: !1643, expr: !DIExpression())
!1643 = distinct !DIGlobalVariable(name: "type uint64", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1644 = !DIGlobalVariableExpression(var: !1645, expr: !DIExpression())
!1645 = distinct !DIGlobalVariable(name: "reflect/types.signature:internal/task.swap:func:{}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1646 = !DIGlobalVariableExpression(var: !1647, expr: !DIExpression())
!1647 = distinct !DIGlobalVariable(name: "type *internal/task.gcData", scope: !41, file: !41, line: 1, type: !570, isLocal: false, isDefinition: true, align: 64)
!1648 = !DIGlobalVariableExpression(var: !1649, expr: !DIExpression())
!1649 = distinct !DIGlobalVariable(name: "type *struct{}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1650 = !DIGlobalVariableExpression(var: !1651, expr: !DIExpression())
!1651 = distinct !DIGlobalVariable(name: "type struct{}", scope: !41, file: !41, line: 1, type: !586, isLocal: false, isDefinition: true, align: 64)
!1652 = !DIGlobalVariableExpression(var: !1653, expr: !DIExpression())
!1653 = distinct !DIGlobalVariable(name: "type internal/task.gcData", scope: !41, file: !41, line: 1, type: !1654, isLocal: false, isDefinition: true, align: 64)
!1654 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1655)
!1655 = !{!44, !51, !46, !687, !688, !1656}
!1656 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1657, size: 96, align: 8, offset: 256)
!1657 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 96, align: 8, elements: !358)
!1658 = !DIGlobalVariableExpression(var: !1659, expr: !DIExpression())
!1659 = distinct !DIGlobalVariable(name: "type *internal/task.state", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1660 = !DIGlobalVariableExpression(var: !1661, expr: !DIExpression())
!1661 = distinct !DIGlobalVariable(name: "type internal/task.state", scope: !41, file: !41, line: 1, type: !1662, isLocal: false, isDefinition: true, align: 64)
!1662 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1663)
!1663 = !{!44, !51, !46, !687, !688, !1664}
!1664 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1665, size: 88, align: 8, offset: 256)
!1665 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 88, align: 8, elements: !58)
!1666 = !DIGlobalVariableExpression(var: !1667, expr: !DIExpression())
!1667 = distinct !DIGlobalVariable(name: "type *uint8", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1668 = !DIGlobalVariableExpression(var: !1669, expr: !DIExpression())
!1669 = distinct !DIGlobalVariable(name: "type uint8", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1670 = !DIGlobalVariableExpression(var: !1671, expr: !DIExpression())
!1671 = distinct !DIGlobalVariable(name: "type *bool", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1672 = !DIGlobalVariableExpression(var: !1673, expr: !DIExpression())
!1673 = distinct !DIGlobalVariable(name: "type bool", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1674 = !DIGlobalVariableExpression(var: !1675, expr: !DIExpression())
!1675 = distinct !DIGlobalVariable(name: "type *internal/task.Affinity", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1676 = !DIGlobalVariableExpression(var: !1677, expr: !DIExpression())
!1677 = distinct !DIGlobalVariable(name: "type internal/task.Affinity", scope: !41, file: !41, line: 1, type: !1678, isLocal: false, isDefinition: true, align: 64)
!1678 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1679)
!1679 = !{!44, !51, !46, !687, !688, !1680}
!1680 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1681, size: 112, align: 8, offset: 256)
!1681 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 112, align: 8, elements: !557)
!1682 = !DIGlobalVariableExpression(var: !1683, expr: !DIExpression())
!1683 = distinct !DIGlobalVariable(name: "type struct{Next *internal/task.Task; Ptr unsafe.Pointer; Data uint64; gcData internal/task.gcData; state internal/task.state; FipsIndicator uint8; FipsOnlyBypass bool; RunState uint8; Exited bool; SynctestBlocked bool; Affinity internal/task.Affinity; DeferFrame unsafe.Pointer; SynctestBubble unsafe.Pointer}", scope: !41, file: !41, line: 1, type: !1684, isLocal: false, isDefinition: true, align: 64)
!1684 = !DICompositeType(tag: DW_TAG_structure_type, size: 1984, align: 64, elements: !1685)
!1685 = !{!44, !51, !46, !588, !589, !590, !591, !1686}
!1686 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !1687, size: 1664, align: 64, offset: 320)
!1687 = !DICompositeType(tag: DW_TAG_array_type, baseType: !594, size: 1664, align: 64, elements: !92)
!1688 = !DIGlobalVariableExpression(var: !1689, expr: !DIExpression())
!1689 = distinct !DIGlobalVariable(name: "type internal/task.Task", scope: !41, file: !41, line: 1, type: !1690, isLocal: false, isDefinition: true, align: 64)
!1690 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1691)
!1691 = !{!44, !51, !46, !687, !688, !1692}
!1692 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1693, size: 80, align: 8, offset: 256)
!1693 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 80, align: 8, elements: !382)
!1694 = !DIGlobalVariableExpression(var: !1695, expr: !DIExpression())
!1695 = distinct !DIGlobalVariable(name: "type *internal/task.Task", scope: !41, file: !41, line: 1, type: !1696, isLocal: false, isDefinition: true, align: 64)
!1696 = !DICompositeType(tag: DW_TAG_structure_type, size: 576, align: 64, elements: !1697)
!1697 = !{!572, !573, !574, !575, !1698}
!1698 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1699, size: 384, align: 64, offset: 192)
!1699 = !DICompositeType(tag: DW_TAG_structure_type, size: 384, align: 64, elements: !1700)
!1700 = !{!579, !1701}
!1701 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1702, size: 320, align: 64, offset: 64)
!1702 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 320, align: 64, elements: !285)
!1703 = !DIGlobalVariableExpression(var: !1704, expr: !DIExpression())
!1704 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !1287, isLocal: true, isDefinition: true)
!1705 = !DIGlobalVariableExpression(var: !1706, expr: !DIExpression())
!1706 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !1287, isLocal: true, isDefinition: true)
!1707 = !DIGlobalVariableExpression(var: !1708, expr: !DIExpression())
!1708 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !888, isLocal: true, isDefinition: true)
!1709 = !DIGlobalVariableExpression(var: !1710, expr: !DIExpression())
!1710 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !769, isLocal: true, isDefinition: true)
!1711 = !DIGlobalVariableExpression(var: !1712, expr: !DIExpression())
!1712 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !1287, isLocal: true, isDefinition: true)
!1713 = !DIGlobalVariableExpression(var: !1714, expr: !DIExpression())
!1714 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !1287, isLocal: true, isDefinition: true)
!1715 = !DIGlobalVariableExpression(var: !1716, expr: !DIExpression())
!1716 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !1127, isLocal: true, isDefinition: true)
!1717 = !DIGlobalVariableExpression(var: !1718, expr: !DIExpression())
!1718 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !759, isLocal: true, isDefinition: true)
!1719 = !DIGlobalVariableExpression(var: !1720, expr: !DIExpression())
!1720 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !563, isLocal: true, isDefinition: true)
!1721 = !DIGlobalVariableExpression(var: !1722, expr: !DIExpression())
!1722 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !1723, isLocal: true, isDefinition: true)
!1723 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 576, align: 8, elements: !1724)
!1724 = !{!1725}
!1725 = !DISubrange(count: 72, lowerBound: 0)
!1726 = !DIGlobalVariableExpression(var: !1727, expr: !DIExpression())
!1727 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !1172, isLocal: true, isDefinition: true)
!1728 = !DIGlobalVariableExpression(var: !1729, expr: !DIExpression())
!1729 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !563, isLocal: true, isDefinition: true)
!1730 = !DIGlobalVariableExpression(var: !1731, expr: !DIExpression())
!1731 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !888, isLocal: true, isDefinition: true)
!1732 = !DIGlobalVariableExpression(var: !1733, expr: !DIExpression())
!1733 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !79, isLocal: true, isDefinition: true)
!1734 = !DIGlobalVariableExpression(var: !1735, expr: !DIExpression())
!1735 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !563, isLocal: true, isDefinition: true)
!1736 = !DIGlobalVariableExpression(var: !1737, expr: !DIExpression())
!1737 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.addFiringTimerLocked:func:{pointer:named:runtime.timerNode}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1738 = !DIGlobalVariableExpression(var: !1739, expr: !DIExpression())
!1739 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.addTimer:func:{pointer:named:runtime.timerNode}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1740 = !DIGlobalVariableExpression(var: !1741, expr: !DIExpression())
!1741 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.addTimerLocked:func:{pointer:named:runtime.timerNode}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1742 = !DIGlobalVariableExpression(var: !1743, expr: !DIExpression())
!1743 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.checkTimerAccess:func:{basic:string}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1744 = !DIGlobalVariableExpression(var: !1745, expr: !DIExpression())
!1745 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.finishTimer:func:{pointer:named:runtime.timerNode}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1746 = !DIGlobalVariableExpression(var: !1747, expr: !DIExpression())
!1747 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.queueTimer:func:{pointer:named:runtime.timerNode}{basic:bool}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1748 = !DIGlobalVariableExpression(var: !1749, expr: !DIExpression())
!1749 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.removeFiringTimerLocked:func:{pointer:named:runtime.timerNode}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1750 = !DIGlobalVariableExpression(var: !1751, expr: !DIExpression())
!1751 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.removeTimer:func:{pointer:named:runtime.timer}{pointer:named:runtime.timerNode}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1752 = !DIGlobalVariableExpression(var: !1753, expr: !DIExpression())
!1753 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.stopFiringTimerLocked:func:{pointer:named:runtime.timer}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1754 = !DIGlobalVariableExpression(var: !1755, expr: !DIExpression())
!1755 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.time:func:{}{basic:int64}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1756 = !DIGlobalVariableExpression(var: !1757, expr: !DIExpression())
!1757 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.wakeLocked:func:{}{pointer:named:internal/task.Task}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1758 = !DIGlobalVariableExpression(var: !1759, expr: !DIExpression())
!1759 = distinct !DIGlobalVariable(name: "type *struct{lock runtime.synctestLock; timers *runtime.timerNode; firingTimers *runtime.timerNode; root *internal/task.Task; main *internal/task.Task; waiter *internal/task.Task; total int; running int; active int; rootSleeping bool; waiting bool; done bool; now int64; timerSeq uint32}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1760 = !DIGlobalVariableExpression(var: !1761, expr: !DIExpression())
!1761 = distinct !DIGlobalVariable(name: "reflect/types.signature:Lock:func:{}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1762 = !DIGlobalVariableExpression(var: !1763, expr: !DIExpression())
!1763 = distinct !DIGlobalVariable(name: "reflect/types.signature:Unlock:func:{}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1764 = !DIGlobalVariableExpression(var: !1765, expr: !DIExpression())
!1765 = distinct !DIGlobalVariable(name: "type *internal/task.PMutex", scope: !41, file: !41, line: 1, type: !1358, isLocal: false, isDefinition: true, align: 64)
!1766 = !DIGlobalVariableExpression(var: !1767, expr: !DIExpression())
!1767 = distinct !DIGlobalVariable(name: "type internal/task.PMutex", scope: !41, file: !41, line: 1, type: !1654, isLocal: false, isDefinition: true, align: 64)
!1768 = !DIGlobalVariableExpression(var: !1769, expr: !DIExpression())
!1769 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.whenTicks:func:{}{named:runtime.timeUnit}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1770 = !DIGlobalVariableExpression(var: !1771, expr: !DIExpression())
!1771 = distinct !DIGlobalVariable(name: "type *struct{next *runtime.timerNode; timer *runtime.timer; callback func(node *runtime.timerNode, delta int64); firingNext *runtime.timerNode; stopped bool}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1772 = !DIGlobalVariableExpression(var: !1773, expr: !DIExpression())
!1773 = distinct !DIGlobalVariable(name: "reflect/types.signature:runtime.callCallback:func:{basic:int64}{}", scope: !41, file: !41, line: 1, type: !19, isLocal: false, isDefinition: true, align: 8)
!1774 = !DIGlobalVariableExpression(var: !1775, expr: !DIExpression())
!1775 = distinct !DIGlobalVariable(name: "type *struct{lock runtime.timerLock; when int64; period int64; f func(arg any, seq uintptr, delta int64); arg any; synctest *runtime.synctestBubble}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1776 = !DIGlobalVariableExpression(var: !1777, expr: !DIExpression())
!1777 = distinct !DIGlobalVariable(name: "type *int64", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1778 = !DIGlobalVariableExpression(var: !1779, expr: !DIExpression())
!1779 = distinct !DIGlobalVariable(name: "type int64", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1780 = !DIGlobalVariableExpression(var: !1781, expr: !DIExpression())
!1781 = distinct !DIGlobalVariable(name: "type *func(arg any, seq uintptr, delta int64)", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1782 = !DIGlobalVariableExpression(var: !1783, expr: !DIExpression())
!1783 = distinct !DIGlobalVariable(name: "type func(arg any, seq uintptr, delta int64)", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1784 = !DIGlobalVariableExpression(var: !1785, expr: !DIExpression())
!1785 = distinct !DIGlobalVariable(name: "type *interface{}", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1786 = !DIGlobalVariableExpression(var: !1787, expr: !DIExpression())
!1787 = distinct !DIGlobalVariable(name: "type interface{}", scope: !41, file: !41, line: 1, type: !1788, isLocal: false, isDefinition: true, align: 64)
!1788 = !DICompositeType(tag: DW_TAG_structure_type, size: 192, align: 64, elements: !1789)
!1789 = !{!44, !46, !1790}
!1790 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1791, size: 64, align: 64, offset: 128)
!1791 = !DICompositeType(tag: DW_TAG_structure_type, size: 64, align: 64, elements: !1792)
!1792 = !{!579, !1793}
!1793 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1794, align: 64, offset: 64)
!1794 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, align: 64, elements: !598)
!1795 = !DIGlobalVariableExpression(var: !1796, expr: !DIExpression())
!1796 = distinct !DIGlobalVariable(name: "type struct{lock runtime.timerLock; when int64; period int64; f func(arg any, seq uintptr, delta int64); arg any; synctest *runtime.synctestBubble}", scope: !41, file: !41, line: 1, type: !1797, isLocal: false, isDefinition: true, align: 64)
!1797 = !DICompositeType(tag: DW_TAG_structure_type, size: 1088, align: 64, elements: !1798)
!1798 = !{!44, !51, !46, !588, !589, !590, !591, !1799}
!1799 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !1800, size: 768, align: 64, offset: 320)
!1800 = !DICompositeType(tag: DW_TAG_array_type, baseType: !594, size: 768, align: 64, elements: !124)
!1801 = !DIGlobalVariableExpression(var: !1802, expr: !DIExpression())
!1802 = distinct !DIGlobalVariable(name: "type runtime.timer", scope: !41, file: !41, line: 1, type: !1678, isLocal: false, isDefinition: true, align: 64)
!1803 = !DIGlobalVariableExpression(var: !1804, expr: !DIExpression())
!1804 = distinct !DIGlobalVariable(name: "type *runtime.timer", scope: !41, file: !41, line: 1, type: !570, isLocal: false, isDefinition: true, align: 64)
!1805 = !DIGlobalVariableExpression(var: !1806, expr: !DIExpression())
!1806 = distinct !DIGlobalVariable(name: "type *func(node *runtime.timerNode, delta int64)", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1807 = !DIGlobalVariableExpression(var: !1808, expr: !DIExpression())
!1808 = distinct !DIGlobalVariable(name: "type func(node *runtime.timerNode, delta int64)", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1809 = !DIGlobalVariableExpression(var: !1810, expr: !DIExpression())
!1810 = distinct !DIGlobalVariable(name: "type struct{next *runtime.timerNode; timer *runtime.timer; callback func(node *runtime.timerNode, delta int64); firingNext *runtime.timerNode; stopped bool}", scope: !41, file: !41, line: 1, type: !1811, isLocal: false, isDefinition: true, align: 64)
!1811 = !DICompositeType(tag: DW_TAG_structure_type, size: 960, align: 64, elements: !1812)
!1812 = !{!44, !51, !46, !588, !589, !590, !591, !1813}
!1813 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !1814, size: 640, align: 64, offset: 320)
!1814 = !DICompositeType(tag: DW_TAG_array_type, baseType: !594, size: 640, align: 64, elements: !285)
!1815 = !DIGlobalVariableExpression(var: !1816, expr: !DIExpression())
!1816 = distinct !DIGlobalVariable(name: "type runtime.timerNode", scope: !41, file: !41, line: 1, type: !1817, isLocal: false, isDefinition: true, align: 64)
!1817 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !1818)
!1818 = !{!44, !51, !46, !687, !688, !1819}
!1819 = !DIDerivedType(tag: DW_TAG_member, name: "name", baseType: !1820, size: 144, align: 8, offset: 256)
!1820 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 144, align: 8, elements: !68)
!1821 = !DIGlobalVariableExpression(var: !1822, expr: !DIExpression())
!1822 = distinct !DIGlobalVariable(name: "type *runtime.timerNode", scope: !41, file: !41, line: 1, type: !570, isLocal: false, isDefinition: true, align: 64)
!1823 = !DIGlobalVariableExpression(var: !1824, expr: !DIExpression())
!1824 = distinct !DIGlobalVariable(name: "type *int", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1825 = !DIGlobalVariableExpression(var: !1826, expr: !DIExpression())
!1826 = distinct !DIGlobalVariable(name: "type int", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1827 = !DIGlobalVariableExpression(var: !1828, expr: !DIExpression())
!1828 = distinct !DIGlobalVariable(name: "type *uint32", scope: !41, file: !41, line: 1, type: !49, isLocal: false, isDefinition: true, align: 64)
!1829 = !DIGlobalVariableExpression(var: !1830, expr: !DIExpression())
!1830 = distinct !DIGlobalVariable(name: "type uint32", scope: !41, file: !41, line: 1, type: !42, isLocal: false, isDefinition: true, align: 64)
!1831 = !DIGlobalVariableExpression(var: !1832, expr: !DIExpression())
!1832 = distinct !DIGlobalVariable(name: "type struct{lock runtime.synctestLock; timers *runtime.timerNode; firingTimers *runtime.timerNode; root *internal/task.Task; main *internal/task.Task; waiter *internal/task.Task; total int; running int; active int; rootSleeping bool; waiting bool; done bool; now int64; timerSeq uint32}", scope: !41, file: !41, line: 1, type: !1833, isLocal: false, isDefinition: true, align: 64)
!1833 = !DICompositeType(tag: DW_TAG_structure_type, size: 2112, align: 64, elements: !1834)
!1834 = !{!44, !51, !46, !588, !589, !590, !591, !1835}
!1835 = !DIDerivedType(tag: DW_TAG_member, name: "fields", baseType: !1836, size: 1792, align: 64, offset: 320)
!1836 = !DICompositeType(tag: DW_TAG_array_type, baseType: !594, size: 1792, align: 64, elements: !557)
!1837 = !DIGlobalVariableExpression(var: !1838, expr: !DIExpression())
!1838 = distinct !DIGlobalVariable(name: "type runtime.synctestBubble", scope: !41, file: !41, line: 1, type: !685, isLocal: false, isDefinition: true, align: 64)
!1839 = !DIGlobalVariableExpression(var: !1840, expr: !DIExpression())
!1840 = distinct !DIGlobalVariable(name: "type *runtime.synctestBubble", scope: !41, file: !41, line: 1, type: !1841, isLocal: false, isDefinition: true, align: 64)
!1841 = !DICompositeType(tag: DW_TAG_structure_type, size: 960, align: 64, elements: !1842)
!1842 = !{!572, !573, !574, !575, !1843}
!1843 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1844, size: 768, align: 64, offset: 192)
!1844 = !DICompositeType(tag: DW_TAG_structure_type, size: 768, align: 64, elements: !1845)
!1845 = !{!579, !1846}
!1846 = !DIDerivedType(tag: DW_TAG_member, name: "methods", baseType: !1847, size: 704, align: 64, offset: 64)
!1847 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 704, align: 64, elements: !58)
!1848 = !DIGlobalVariableExpression(var: !1849, expr: !DIExpression())
!1849 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !563, isLocal: true, isDefinition: true)
!1850 = !DIGlobalVariableExpression(var: !1851, expr: !DIExpression())
!1851 = distinct !DIGlobalVariable(scope: null, file: !1617, line: 1, type: !888, isLocal: true, isDefinition: true)
!1852 = !DIGlobalVariableExpression(var: !1853, expr: !DIExpression())
!1853 = distinct !DIGlobalVariable(scope: null, file: !1854, line: 1, type: !62, isLocal: true, isDefinition: true)
!1854 = !DIFile(filename: "time.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1855 = !DIGlobalVariableExpression(var: !1856, expr: !DIExpression())
!1856 = distinct !DIGlobalVariable(scope: null, file: !1854, line: 1, type: !74, isLocal: true, isDefinition: true)
!1857 = !DIGlobalVariableExpression(var: !1858, expr: !DIExpression())
!1858 = distinct !DIGlobalVariable(scope: null, file: !1854, line: 1, type: !513, isLocal: true, isDefinition: true)
!1859 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !1860)
!1860 = !{!172, !183, !185}
!1861 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1405, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!1862 = distinct !DICompileUnit(language: DW_LANG_C99, file: !188, producer: "TinyGo", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug)
!1863 = !{!"TinyGo version 0.44.0"}
!1864 = !{i32 2, !"Debug Info Version", i32 3}
!1865 = !{i32 7, !"Dwarf Version", i32 4}
!1866 = distinct !DISubprogram(name: "sync/atomic.SwapUint32", linkageName: "sync/atomic.SwapUint32", scope: !1867, file: !1867, line: 77, type: !1868, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !189, retainedNodes: !1871)
!1867 = !DIFile(filename: "doc.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/sync/atomic")
!1868 = !DISubroutineType(types: !1869)
!1869 = !{!1870, !32}
!1870 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!1871 = !{!1872, !1873}
!1872 = !DILocalVariable(name: "addr", arg: 1, scope: !1866, file: !1867, line: 77, type: !1870)
!1873 = !DILocalVariable(name: "new", arg: 2, scope: !1866, file: !1867, line: 77, type: !32)
!1874 = !DILocation(line: 77, column: 6, scope: !1866)
!1875 = distinct !DISubprogram(name: "sync/atomic.OrUint32", linkageName: "sync/atomic.OrUint32", scope: !1867, file: !1867, line: 164, type: !1868, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !189, retainedNodes: !1876)
!1876 = !{!1877, !1878}
!1877 = !DILocalVariable(name: "addr", arg: 1, scope: !1875, file: !1867, line: 164, type: !1870)
!1878 = !DILocalVariable(name: "mask", arg: 2, scope: !1875, file: !1867, line: 164, type: !32)
!1879 = !DILocation(line: 164, column: 6, scope: !1875)
!1880 = distinct !DISubprogram(name: "(*sync/atomic.Uint32).Or", linkageName: "(*sync/atomic.Uint32).Or", scope: !1881, file: !1881, line: 169, type: !1882, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !189, retainedNodes: !1885)
!1881 = !DIFile(filename: "type.go", directory: "/opt/homebrew/Cellar/go/1.26.2/libexec/src/sync/atomic")
!1882 = !DISubroutineType(types: !1883)
!1883 = !{!1884, !32}
!1884 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 64, align: 64, dwarfAddressSpace: 0)
!1885 = !{!1886, !1887}
!1886 = !DILocalVariable(name: "x", arg: 1, scope: !1880, file: !1881, line: 169, type: !1884)
!1887 = !DILocalVariable(name: "mask", arg: 2, scope: !1880, file: !1881, line: 169, type: !32)
!1888 = !DILocation(line: 169, column: 18, scope: !1880)
!1889 = !DILocation(line: 169, column: 66, scope: !1880)
!1890 = !DILocation(line: 169, column: 68, scope: !1880)
!1891 = !DILocation(line: 169, column: 71, scope: !1880)
!1892 = !DILocation(line: 169, column: 64, scope: !1880)
!1893 = !DILocation(line: 169, column: 49, scope: !1880)
!1894 = distinct !DISubprogram(name: "(*sync/atomic.Uint32).Swap", linkageName: "(*sync/atomic.Uint32).Swap", scope: !1881, file: !1881, line: 153, type: !1882, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !189, retainedNodes: !1895)
!1895 = !{!1896, !1897}
!1896 = !DILocalVariable(name: "x", arg: 1, scope: !1894, file: !1881, line: 153, type: !1884)
!1897 = !DILocalVariable(name: "new", arg: 2, scope: !1894, file: !1881, line: 153, type: !32)
!1898 = !DILocation(line: 153, column: 18, scope: !1894)
!1899 = !DILocation(line: 153, column: 69, scope: !1894)
!1900 = !DILocation(line: 153, column: 71, scope: !1894)
!1901 = !DILocation(line: 153, column: 74, scope: !1894)
!1902 = !DILocation(line: 153, column: 67, scope: !1894)
!1903 = !DILocation(line: 153, column: 50, scope: !1894)
!1904 = distinct !DISubprogram(name: "(*internal/futex.Futex).WakeAll", linkageName: "(*internal/futex.Futex).WakeAll", scope: !1905, file: !1905, line: 58, type: !1906, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !230, retainedNodes: !1909)
!1905 = !DIFile(filename: "futex.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/internal/futex")
!1906 = !DISubroutineType(types: !1907)
!1907 = !{!1908}
!1908 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !146, size: 64, align: 64, dwarfAddressSpace: 0)
!1909 = !{!1910}
!1910 = !DILocalVariable(name: "f", arg: 1, scope: !1904, file: !1905, line: 58, type: !1908)
!1911 = !DILocation(line: 58, column: 17, scope: !1904)
!1912 = !DILocation(line: 59, column: 50, scope: !1904)
!1913 = !DILocation(line: 59, column: 52, scope: !1904)
!1914 = !DILocation(line: 59, column: 23, scope: !1904)
!1915 = !DILocation(line: 60, column: 2, scope: !1904)
!1916 = distinct !DISubprogram(name: "runtime/interrupt.In", linkageName: "runtime/interrupt.In", scope: !1917, file: !1917, line: 28, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1307)
!1917 = !DIFile(filename: "interrupt_none.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime/interrupt")
!1918 = !DISubroutineType(types: !15)
!1919 = !DILocation(line: 30, column: 2, scope: !1916)
!1920 = distinct !DISubprogram(name: "internal/task.Current", linkageName: "internal/task.Current", scope: !2, file: !2, line: 17, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1318)
!1921 = !DILocation(line: 19, column: 2, scope: !1920)
!1922 = distinct !DISubprogram(name: "runtime.initRand", linkageName: "runtime.initRand", scope: !31, file: !31, line: 25, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !1923)
!1923 = !{!1924, !1925, !1926}
!1924 = !DILocalVariable(name: "r", scope: !1922, file: !31, line: 26, type: !11)
!1925 = !DILocalVariable(name: "xorshift64State", scope: !1922, file: !31, line: 49, type: !11)
!1926 = !DILocalVariable(name: "xorshift32State", scope: !1922, file: !31, line: 31, type: !32)
!1927 = !DILocation(line: 26, column: 22, scope: !1922)
!1928 = !DILocation(line: 26, column: 2, scope: !1922)
!1929 = !DILocation(line: 27, column: 27, scope: !1922)
!1930 = !DILocation(line: 27, column: 29, scope: !1922)
!1931 = !DILocation(line: 27, column: 2, scope: !1922)
!1932 = !DILocation(line: 28, column: 27, scope: !1922)
!1933 = !DILocation(line: 28, column: 26, scope: !1922)
!1934 = !DILocation(line: 28, column: 2, scope: !1922)
!1935 = !DILocation(line: 29, column: 2, scope: !1922)
!1936 = distinct !DISubprogram(name: "runtime.hardwareRand", linkageName: "runtime.hardwareRand", scope: !1436, file: !1436, line: 34, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !1937)
!1937 = !{!1938}
!1938 = !DILocalVariable(name: "n", scope: !1936, file: !1436, line: 34, type: !11)
!1939 = !DILocation(line: 35, column: 29, scope: !1936)
!1940 = !DILocation(line: 35, column: 13, scope: !1936)
!1941 = !DILocation(line: 35, column: 2, scope: !1936)
!1942 = !DILocation(line: 36, column: 29, scope: !1936)
!1943 = !DILocation(line: 36, column: 13, scope: !1936)
!1944 = !DILocation(line: 36, column: 33, scope: !1936)
!1945 = !DILocation(line: 36, column: 2, scope: !1936)
!1946 = !DILocation(line: 37, column: 9, scope: !1936)
!1947 = !DILocation(line: 37, column: 2, scope: !1936)
!1948 = distinct !DISubprogram(name: "runtime.getCurrentStackPointer", linkageName: "runtime.getCurrentStackPointer", scope: !1949, file: !1949, line: 25, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!1949 = !DIFile(filename: "arch_arm64.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1950 = !DILocation(line: 26, column: 26, scope: !1948)
!1951 = !DILocation(line: 26, column: 16, scope: !1948)
!1952 = !DILocation(line: 26, column: 2, scope: !1948)
!1953 = distinct !DISubprogram(name: "runtime.stacksave", linkageName: "runtime.stacksave", scope: !1405, file: !1405, line: 60, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!1954 = !DILocation(line: 60, column: 6, scope: !1953)
!1955 = distinct !DISubprogram(name: "runtime.nilPanic", linkageName: "runtime.nilPanic", scope: !90, file: !90, line: 240, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!1956 = !DILocation(line: 241, column: 30, scope: !1955)
!1957 = !DILocation(line: 241, column: 16, scope: !1955)
!1958 = !DILocation(line: 242, column: 2, scope: !1955)
!1959 = distinct !DISubprogram(name: "runtime.runtimePanicAt", linkageName: "runtime.runtimePanicAt", scope: !90, file: !90, line: 123, type: !1960, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !1963)
!1960 = !DISubroutineType(types: !1961)
!1961 = !{!9, !1962}
!1962 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.Error", baseType: !263)
!1963 = !{!1964, !1965}
!1964 = !DILocalVariable(name: "addr", arg: 1, scope: !1959, file: !90, line: 123, type: !9)
!1965 = !DILocalVariable(name: "err", arg: 2, scope: !1959, file: !90, line: 123, type: !1962)
!1966 = !DILocation(line: 123, column: 6, scope: !1959)
!1967 = !DILocation(line: 124, column: 18, scope: !1959)
!1968 = !DILocation(line: 0, scope: !1959)
!1969 = !DILocation(line: 126, column: 7, scope: !1959)
!1970 = !DILocation(line: 130, column: 22, scope: !1959)
!1971 = !DILocation(line: 130, column: 21, scope: !1959)
!1972 = !DILocation(line: 131, column: 3, scope: !1959)
!1973 = !DILocation(line: 133, column: 13, scope: !1959)
!1974 = !DILocation(line: 134, column: 14, scope: !1959)
!1975 = !DILocation(line: 134, column: 23, scope: !1959)
!1976 = !DILocation(line: 134, column: 13, scope: !1959)
!1977 = !DILocation(line: 136, column: 14, scope: !1959)
!1978 = !DILocation(line: 137, column: 20, scope: !1959)
!1979 = !DILocation(line: 137, column: 19, scope: !1959)
!1980 = !DILocation(line: 137, column: 26, scope: !1959)
!1981 = !DILocation(line: 137, column: 11, scope: !1959)
!1982 = !DILocation(line: 139, column: 9, scope: !1959)
!1983 = !DILocation(line: 140, column: 7, scope: !1959)
!1984 = !DILocation(line: 141, column: 2, scope: !1959)
!1985 = distinct !DISubprogram(name: "runtime.clearPanicReplay", linkageName: "runtime.clearPanicReplay", scope: !1986, file: !1986, line: 10, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!1986 = !DIFile(filename: "panic_unwind_setjmp.go", directory: "/opt/homebrew/Cellar/tinygo/0.44.0/src/runtime")
!1987 = !DILocation(line: 11, column: 2, scope: !1985)
!1988 = distinct !DISubprogram(name: "runtime.startPanicUnwind", linkageName: "runtime.startPanicUnwind", scope: !90, file: !90, line: 60, type: !1989, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !1992)
!1989 = !DISubroutineType(types: !1990)
!1990 = !{!263, !1991}
!1991 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.panicState", baseType: !19)
!1992 = !{!1993, !1994, !1995, !2007, !2008}
!1993 = !DILocalVariable(name: "message", arg: 1, scope: !1988, file: !90, line: 60, type: !263)
!1994 = !DILocalVariable(name: "state", arg: 2, scope: !1988, file: !90, line: 60, type: !1991)
!1995 = !DILocalVariable(name: "frame", scope: !1988, file: !90, line: 66, type: !1996)
!1996 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1997, size: 64, align: 64, dwarfAddressSpace: 0)
!1997 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.deferFrame", baseType: !1998)
!1998 = !DICompositeType(tag: DW_TAG_structure_type, size: 448, align: 64, elements: !1999)
!1999 = !{!2000, !2001, !2002, !2003, !2004, !2005, !2006}
!2000 = !DIDerivedType(tag: DW_TAG_member, name: "JumpSP", baseType: !9, size: 64, align: 64)
!2001 = !DIDerivedType(tag: DW_TAG_member, name: "JumpPC", baseType: !9, size: 64, align: 64, offset: 64)
!2002 = !DIDerivedType(tag: DW_TAG_member, name: "ExtraRegs", baseType: !1794, align: 64, offset: 128)
!2003 = !DIDerivedType(tag: DW_TAG_member, name: "Previous", baseType: !1996, size: 64, align: 64, offset: 128)
!2004 = !DIDerivedType(tag: DW_TAG_member, name: "PanicState", baseType: !1991, size: 8, align: 8, offset: 192)
!2005 = !DIDerivedType(tag: DW_TAG_member, name: "PanicValue", baseType: !263, size: 128, align: 64, offset: 256)
!2006 = !DIDerivedType(tag: DW_TAG_member, name: "DeferPtr", baseType: !9, size: 64, align: 64, offset: 384)
!2007 = !DILocalVariable(name: "PanicValue", scope: !1988, file: !90, line: 42, type: !263)
!2008 = !DILocalVariable(name: "PanicState", scope: !1988, file: !90, line: 41, type: !1991)
!2009 = !DILocation(line: 60, column: 6, scope: !1988)
!2010 = !DILocation(line: 0, scope: !1988)
!2011 = !DILocation(line: 63, column: 39, scope: !1988)
!2012 = !DILocation(line: 66, column: 28, scope: !1988)
!2013 = !DILocation(line: 66, column: 2, scope: !1988)
!2014 = !DILocation(line: 67, column: 5, scope: !1988)
!2015 = !DILocation(line: 67, column: 11, scope: !1988)
!2016 = !DILocation(line: 68, column: 3, scope: !1988)
!2017 = !DILocation(line: 70, column: 5, scope: !1988)
!2018 = !DILocation(line: 70, column: 10, scope: !1988)
!2019 = !DILocation(line: 70, column: 21, scope: !1988)
!2020 = !DILocation(line: 73, column: 12, scope: !1988)
!2021 = !DILocation(line: 73, column: 18, scope: !1988)
!2022 = !DILocation(line: 73, column: 29, scope: !1988)
!2023 = !DILocation(line: 73, column: 3, scope: !1988)
!2024 = !DILocation(line: 60, column: 44, scope: !1988)
!2025 = !DILocation(line: 75, column: 2, scope: !1988)
!2026 = !DILocation(line: 75, column: 21, scope: !1988)
!2027 = !DILocation(line: 75, column: 8, scope: !1988)
!2028 = !DILocation(line: 76, column: 2, scope: !1988)
!2029 = !DILocation(line: 76, column: 21, scope: !1988)
!2030 = !DILocation(line: 76, column: 8, scope: !1988)
!2031 = !DILocation(line: 77, column: 21, scope: !1988)
!2032 = !DILocation(line: 77, column: 20, scope: !1988)
!2033 = !DILocation(line: 77, column: 2, scope: !1988)
!2034 = !DILocation(line: 64, column: 3, scope: !1988)
!2035 = distinct !DISubprogram(name: "runtime.printstring", linkageName: "runtime.printstring", scope: !108, file: !108, line: 12, type: !2036, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2038)
!2036 = !DISubroutineType(types: !2037)
!2037 = !{!502}
!2038 = !{!2039, !2040}
!2039 = !DILocalVariable(name: "s", arg: 1, scope: !2035, file: !108, line: 12, type: !502)
!2040 = !DILocalVariable(name: "i", scope: !2035, file: !108, line: 13, type: !1570)
!2041 = !DILocation(line: 12, column: 6, scope: !2035)
!2042 = !DILocation(line: 13, column: 6, scope: !2035)
!2043 = !DILocation(line: 0, scope: !2035)
!2044 = !DILocation(line: 13, column: 14, scope: !2035)
!2045 = !DILocation(line: 13, column: 22, scope: !2035)
!2046 = !DILocation(line: 13, column: 21, scope: !2035)
!2047 = !DILocation(line: 13, column: 16, scope: !2035)
!2048 = !DILocation(line: 14, column: 13, scope: !2035)
!2049 = !DILocation(line: 14, column: 11, scope: !2035)
!2050 = !DILocation(line: 14, column: 12, scope: !2035)
!2051 = !DILocation(line: 14, column: 10, scope: !2035)
!2052 = !DILocation(line: 13, column: 26, scope: !2035)
!2053 = !DILocation(line: 16, column: 2, scope: !2035)
!2054 = distinct !DISubprogram(name: "(Go interface method)", scope: !2055, file: !2055, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1862)
!2055 = !DIFile(filename: "<Go interface method>", directory: "")
!2056 = !DILocation(line: 0, scope: !2054)
!2057 = distinct !DISubprogram(name: "runtime.printptr", linkageName: "runtime.printptr", scope: !108, file: !108, line: 375, type: !2058, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2060)
!2058 = !DISubroutineType(types: !2059)
!2059 = !{!38}
!2060 = !{!2061, !2062, !2063}
!2061 = !DILocalVariable(name: "ptr", arg: 1, scope: !2057, file: !108, line: 375, type: !38)
!2062 = !DILocalVariable(name: "i", scope: !2057, file: !108, line: 382, type: !1570)
!2063 = !DILocalVariable(name: "nibble", scope: !2057, file: !108, line: 383, type: !204)
!2064 = !DILocation(line: 375, column: 6, scope: !2057)
!2065 = !DILocation(line: 376, column: 5, scope: !2057)
!2066 = !DILocation(line: 376, column: 9, scope: !2057)
!2067 = !DILocation(line: 0, scope: !2057)
!2068 = !DILocation(line: 377, column: 14, scope: !2057)
!2069 = !DILocation(line: 378, column: 3, scope: !2057)
!2070 = !DILocation(line: 380, column: 9, scope: !2057)
!2071 = !DILocation(line: 381, column: 9, scope: !2057)
!2072 = !DILocation(line: 382, column: 6, scope: !2057)
!2073 = !DILocation(line: 375, column: 15, scope: !2057)
!2074 = !DILocation(line: 382, column: 14, scope: !2057)
!2075 = !DILocation(line: 382, column: 16, scope: !2057)
!2076 = !DILocation(line: 383, column: 18, scope: !2057)
!2077 = !DILocation(line: 383, column: 22, scope: !2057)
!2078 = !DILocation(line: 383, column: 17, scope: !2057)
!2079 = !DILocation(line: 383, column: 3, scope: !2057)
!2080 = !DILocation(line: 384, column: 6, scope: !2057)
!2081 = !DILocation(line: 384, column: 13, scope: !2057)
!2082 = !DILocation(line: 385, column: 12, scope: !2057)
!2083 = !DILocation(line: 385, column: 19, scope: !2057)
!2084 = !DILocation(line: 385, column: 11, scope: !2057)
!2085 = !DILocation(line: 389, column: 3, scope: !2057)
!2086 = !DILocation(line: 382, column: 45, scope: !2057)
!2087 = !DILocation(line: 387, column: 12, scope: !2057)
!2088 = !DILocation(line: 387, column: 19, scope: !2057)
!2089 = !DILocation(line: 387, column: 24, scope: !2057)
!2090 = !DILocation(line: 387, column: 11, scope: !2057)
!2091 = !DILocation(line: 391, column: 2, scope: !2057)
!2092 = distinct !DISubprogram(name: "runtime.printnl", linkageName: "runtime.printnl", scope: !108, file: !108, line: 286, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!2093 = !DILocation(line: 0, scope: !2092)
!2094 = !DILocation(line: 288, column: 10, scope: !2092)
!2095 = !DILocation(line: 290, column: 9, scope: !2092)
!2096 = !DILocation(line: 291, column: 2, scope: !2092)
!2097 = distinct !DISubprogram(name: "runtime.putchar", linkageName: "runtime.putchar", scope: !37, file: !37, line: 234, type: !2098, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2100)
!2098 = !DISubroutineType(types: !2099)
!2099 = !{!204}
!2100 = !{!2101, !2102}
!2101 = !DILocalVariable(name: "c", arg: 1, scope: !2097, file: !37, line: 234, type: !204)
!2102 = !DILocalVariable(name: "buf", scope: !2097, file: !37, line: 235, type: !2103)
!2103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !204, size: 8, align: 8, elements: !238)
!2104 = !DILocation(line: 234, column: 6, scope: !2097)
!2105 = !DILocation(line: 235, column: 2, scope: !2097)
!2106 = !DILocation(line: 235, column: 16, scope: !2097)
!2107 = !DILocation(line: 235, column: 17, scope: !2097)
!2108 = !DILocation(line: 236, column: 35, scope: !2097)
!2109 = !DILocation(line: 236, column: 12, scope: !2097)
!2110 = !DILocation(line: 237, column: 2, scope: !2097)
!2111 = distinct !DISubprogram(name: "runtime.currentDeferFrame", linkageName: "runtime.currentDeferFrame", scope: !90, file: !90, line: 148, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2112)
!2112 = !{!2113}
!2113 = !DILocalVariable(name: "currentTask", scope: !2111, file: !90, line: 149, type: !1526)
!2114 = !DILocation(line: 149, column: 29, scope: !2111)
!2115 = !DILocation(line: 149, column: 2, scope: !2111)
!2116 = !DILocation(line: 150, column: 5, scope: !2111)
!2117 = !DILocation(line: 150, column: 17, scope: !2111)
!2118 = !DILocation(line: 0, scope: !2111)
!2119 = !DILocation(line: 151, column: 3, scope: !2111)
!2120 = !DILocation(line: 153, column: 23, scope: !2111)
!2121 = !DILocation(line: 153, column: 35, scope: !2111)
!2122 = !DILocation(line: 153, column: 2, scope: !2111)
!2123 = distinct !DISubprogram(name: "runtime.startUnwind", linkageName: "runtime.startUnwind", scope: !1986, file: !1986, line: 5, type: !2124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2126)
!2124 = !DISubroutineType(types: !2125)
!2125 = !{!1996}
!2126 = !{!2127}
!2127 = !DILocalVariable(name: "frame", arg: 1, scope: !2123, file: !1986, line: 5, type: !1996)
!2128 = !DILocation(line: 5, column: 6, scope: !2123)
!2129 = !DILocation(line: 6, column: 17, scope: !2123)
!2130 = !DILocation(line: 6, column: 16, scope: !2123)
!2131 = !DILocation(line: 7, column: 2, scope: !2123)
!2132 = distinct !DISubprogram(name: "(*runtime.plainError).Error", linkageName: "(*runtime.plainError).Error", scope: !1349, file: !1349, line: 13, type: !2133, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!2133 = !DISubroutineType(types: !2134)
!2134 = !{!2135}
!2135 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2136, size: 64, align: 64, dwarfAddressSpace: 0)
!2136 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.plainError", baseType: !502)
!2137 = !DILocation(line: 0, scope: !2132)
!2138 = distinct !DISubprogram(name: "(runtime.plainError).Error", linkageName: "(runtime.plainError).Error", scope: !1349, file: !1349, line: 13, type: !2139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2141)
!2139 = !DISubroutineType(types: !2140)
!2140 = !{!2136}
!2141 = !{!2142}
!2142 = !DILocalVariable(name: "e", arg: 1, scope: !2138, file: !1349, line: 13, type: !2136)
!2143 = !DILocation(line: 13, column: 21, scope: !2138)
!2144 = !DILocation(line: 13, column: 52, scope: !2138)
!2145 = !DILocation(line: 13, column: 38, scope: !2138)
!2146 = distinct !DISubprogram(name: "(runtime.plainError).Error$invoke", linkageName: "(runtime.plainError).Error$invoke", scope: !1349, file: !1349, line: 13, type: !2139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!2147 = !DILocation(line: 13, column: 21, scope: !2146)
!2148 = distinct !DISubprogram(name: "runtime.runtimeFatal", linkageName: "runtime.runtimeFatal", scope: !90, file: !90, line: 113, type: !2036, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2149)
!2149 = !{!2150}
!2150 = !DILocalVariable(name: "msg", arg: 1, scope: !2148, file: !90, line: 113, type: !502)
!2151 = !DILocation(line: 113, column: 6, scope: !2148)
!2152 = !DILocation(line: 0, scope: !2148)
!2153 = !DILocation(line: 115, column: 7, scope: !2148)
!2154 = !DILocation(line: 117, column: 13, scope: !2148)
!2155 = !DILocation(line: 118, column: 14, scope: !2148)
!2156 = !DILocation(line: 118, column: 13, scope: !2148)
!2157 = !DILocation(line: 119, column: 9, scope: !2148)
!2158 = !DILocation(line: 120, column: 7, scope: !2148)
!2159 = !DILocation(line: 121, column: 2, scope: !2148)
!2160 = distinct !DISubprogram(name: "runtime.runtimePanic", linkageName: "runtime.runtimePanic", scope: !90, file: !90, line: 105, type: !2161, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2163)
!2161 = !DISubroutineType(types: !2162)
!2162 = !{!1962}
!2163 = !{!2164}
!2164 = !DILocalVariable(name: "err", arg: 1, scope: !2160, file: !90, line: 105, type: !1962)
!2165 = !DILocation(line: 105, column: 6, scope: !2160)
!2166 = !DILocation(line: 108, column: 30, scope: !2160)
!2167 = !DILocation(line: 108, column: 35, scope: !2160)
!2168 = !DILocation(line: 108, column: 16, scope: !2160)
!2169 = !DILocation(line: 109, column: 2, scope: !2160)
!2170 = distinct !DISubprogram(name: "runtime.printint32", linkageName: "runtime.printint32", scope: !108, file: !108, line: 65, type: !2171, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2173)
!2171 = !DISubroutineType(types: !2172)
!2172 = !{!87}
!2173 = !{!2174}
!2174 = !DILocalVariable(name: "n", arg: 1, scope: !2170, file: !108, line: 65, type: !87)
!2175 = !DILocation(line: 65, column: 6, scope: !2170)
!2176 = !DILocation(line: 68, column: 5, scope: !2170)
!2177 = !DILocation(line: 68, column: 7, scope: !2170)
!2178 = !DILocation(line: 0, scope: !2170)
!2179 = !DILocation(line: 69, column: 10, scope: !2170)
!2180 = !DILocation(line: 70, column: 8, scope: !2170)
!2181 = !DILocation(line: 70, column: 7, scope: !2170)
!2182 = !DILocation(line: 70, column: 3, scope: !2170)
!2183 = !DILocation(line: 65, column: 17, scope: !2170)
!2184 = !DILocation(line: 72, column: 21, scope: !2170)
!2185 = !DILocation(line: 72, column: 13, scope: !2170)
!2186 = !DILocation(line: 73, column: 2, scope: !2170)
!2187 = distinct !DISubprogram(name: "runtime.printuint64", linkageName: "runtime.printuint64", scope: !108, file: !108, line: 76, type: !2188, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2190)
!2188 = !DISubroutineType(types: !2189)
!2189 = !{!11}
!2190 = !{!2191, !2192, !2194, !2195, !2196, !2197}
!2191 = !DILocalVariable(name: "n", arg: 1, scope: !2187, file: !108, line: 76, type: !11)
!2192 = !DILocalVariable(name: "digits", scope: !2187, file: !108, line: 77, type: !2193)
!2193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !204, size: 160, align: 8, elements: !142)
!2194 = !DILocalVariable(name: "firstdigit", scope: !2187, file: !108, line: 79, type: !1570)
!2195 = !DILocalVariable(name: "i", scope: !2187, file: !108, line: 80, type: !1570)
!2196 = !DILocalVariable(name: "digit", scope: !2187, file: !108, line: 81, type: !204)
!2197 = !DILocalVariable(name: "i", scope: !2187, file: !108, line: 89, type: !1570)
!2198 = !DILocation(line: 76, column: 6, scope: !2187)
!2199 = !DILocation(line: 77, column: 2, scope: !2187)
!2200 = !DILocation(line: 79, column: 2, scope: !2187)
!2201 = !DILocation(line: 80, column: 6, scope: !2187)
!2202 = !DILocation(line: 0, scope: !2187)
!2203 = !DILocation(line: 76, column: 18, scope: !2187)
!2204 = !DILocation(line: 80, column: 15, scope: !2187)
!2205 = !DILocation(line: 80, column: 17, scope: !2187)
!2206 = !DILocation(line: 81, column: 17, scope: !2187)
!2207 = !DILocation(line: 81, column: 18, scope: !2187)
!2208 = !DILocation(line: 81, column: 22, scope: !2187)
!2209 = !DILocation(line: 81, column: 16, scope: !2187)
!2210 = !DILocation(line: 81, column: 3, scope: !2187)
!2211 = !DILocation(line: 82, column: 10, scope: !2187)
!2212 = !DILocation(line: 82, column: 15, scope: !2187)
!2213 = !DILocation(line: 82, column: 9, scope: !2187)
!2214 = !DILocation(line: 83, column: 6, scope: !2187)
!2215 = !DILocation(line: 83, column: 12, scope: !2187)
!2216 = !DILocation(line: 84, column: 17, scope: !2187)
!2217 = !DILocation(line: 84, column: 4, scope: !2187)
!2218 = !DILocation(line: 86, column: 3, scope: !2187)
!2219 = !DILocation(line: 80, column: 23, scope: !2187)
!2220 = !DILocation(line: 89, column: 11, scope: !2187)
!2221 = !DILocation(line: 89, column: 6, scope: !2187)
!2222 = !DILocation(line: 89, column: 23, scope: !2187)
!2223 = !DILocation(line: 89, column: 25, scope: !2187)
!2224 = !DILocation(line: 90, column: 18, scope: !2187)
!2225 = !DILocation(line: 90, column: 17, scope: !2187)
!2226 = !DILocation(line: 90, column: 10, scope: !2187)
!2227 = !DILocation(line: 89, column: 31, scope: !2187)
!2228 = !DILocation(line: 92, column: 2, scope: !2187)
!2229 = distinct !DISubprogram(name: "runtime.printuint32", linkageName: "runtime.printuint32", scope: !108, file: !108, line: 61, type: !2230, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2232)
!2230 = !DISubroutineType(types: !2231)
!2231 = !{!32}
!2232 = !{!2233}
!2233 = !DILocalVariable(name: "n", arg: 1, scope: !2229, file: !108, line: 61, type: !32)
!2234 = !DILocation(line: 61, column: 6, scope: !2229)
!2235 = !DILocation(line: 62, column: 21, scope: !2229)
!2236 = !DILocation(line: 62, column: 20, scope: !2229)
!2237 = !DILocation(line: 62, column: 13, scope: !2229)
!2238 = !DILocation(line: 63, column: 2, scope: !2229)
!2239 = distinct !DISubprogram(name: "runtime.dynamicLoader", linkageName: "__dynamic_loader", scope: !56, file: !56, line: 30, type: !2240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2248)
!2240 = !DISubroutineType(types: !2241)
!2241 = !{!38, !2242}
!2242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2243, size: 64, align: 64, dwarfAddressSpace: 0)
!2243 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.dyn64", baseType: !2244)
!2244 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !2245)
!2245 = !{!2246, !2247}
!2246 = !DIDerivedType(tag: DW_TAG_member, name: "Tag", baseType: !1552, size: 64, align: 64)
!2247 = !DIDerivedType(tag: DW_TAG_member, name: "Val", baseType: !11, size: 64, align: 64, offset: 64)
!2248 = !{!2249, !2250, !2251, !2259, !2260, !2261, !2263}
!2249 = !DILocalVariable(name: "base", arg: 1, scope: !2239, file: !56, line: 30, type: !38)
!2250 = !DILocalVariable(name: "dyn", arg: 2, scope: !2239, file: !56, line: 30, type: !2242)
!2251 = !DILocalVariable(name: "rela", scope: !2239, file: !56, line: 31, type: !2252)
!2252 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2253, size: 64, align: 64, dwarfAddressSpace: 0)
!2253 = !DIDerivedType(tag: DW_TAG_typedef, name: "runtime.rela64", baseType: !2254)
!2254 = !DICompositeType(tag: DW_TAG_structure_type, size: 192, align: 64, elements: !2255)
!2255 = !{!2256, !2257, !2258}
!2256 = !DIDerivedType(tag: DW_TAG_member, name: "Off", baseType: !11, size: 64, align: 64)
!2257 = !DIDerivedType(tag: DW_TAG_member, name: "Info", baseType: !11, size: 64, align: 64, offset: 64)
!2258 = !DIDerivedType(tag: DW_TAG_member, name: "Addend", baseType: !1552, size: 64, align: 64, offset: 128)
!2259 = !DILocalVariable(name: "relasz", scope: !2239, file: !56, line: 32, type: !11)
!2260 = !DILocalVariable(name: "ptr", scope: !2239, file: !56, line: 46, type: !9)
!2261 = !DILocalVariable(name: "ptr", scope: !2239, file: !56, line: 65, type: !2262)
!2262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64, align: 64, dwarfAddressSpace: 0)
!2263 = !DILocalVariable(name: "rptr", scope: !2239, file: !56, line: 73, type: !9)
!2264 = !DILocation(line: 30, column: 6, scope: !2239)
!2265 = !DILocation(line: 31, column: 6, scope: !2239)
!2266 = !DILocation(line: 32, column: 2, scope: !2239)
!2267 = !DILocation(line: 0, scope: !2239)
!2268 = !DILocation(line: 35, column: 26, scope: !2239)
!2269 = !DILocation(line: 35, column: 10, scope: !2239)
!2270 = !DILocation(line: 30, column: 34, scope: !2239)
!2271 = !DILocation(line: 38, column: 6, scope: !2239)
!2272 = !DILocation(line: 38, column: 10, scope: !2239)
!2273 = !DILocation(line: 38, column: 14, scope: !2239)
!2274 = !DILocation(line: 39, column: 10, scope: !2239)
!2275 = !DILocation(line: 39, column: 14, scope: !2239)
!2276 = !DILocation(line: 40, column: 8, scope: !2239)
!2277 = !DILocation(line: 41, column: 36, scope: !2239)
!2278 = !DILocation(line: 41, column: 51, scope: !2239)
!2279 = !DILocation(line: 41, column: 55, scope: !2239)
!2280 = !DILocation(line: 41, column: 41, scope: !2239)
!2281 = !DILocation(line: 41, column: 35, scope: !2239)
!2282 = !DILocation(line: 41, column: 4, scope: !2239)
!2283 = !DILocation(line: 46, column: 25, scope: !2239)
!2284 = !DILocation(line: 46, column: 3, scope: !2239)
!2285 = !DILocation(line: 47, column: 20, scope: !2239)
!2286 = !DILocation(line: 47, column: 19, scope: !2239)
!2287 = !DILocation(line: 47, column: 3, scope: !2239)
!2288 = !DILocation(line: 48, column: 18, scope: !2239)
!2289 = !DILocation(line: 48, column: 3, scope: !2239)
!2290 = !DILocation(line: 42, column: 8, scope: !2239)
!2291 = !DILocation(line: 43, column: 20, scope: !2239)
!2292 = !DILocation(line: 43, column: 24, scope: !2239)
!2293 = !DILocation(line: 43, column: 29, scope: !2239)
!2294 = !DILocation(line: 43, column: 4, scope: !2239)
!2295 = !DILocation(line: 51, column: 5, scope: !2239)
!2296 = !DILocation(line: 51, column: 10, scope: !2239)
!2297 = !DILocation(line: 52, column: 15, scope: !2239)
!2298 = !DILocation(line: 56, column: 33, scope: !2239)
!2299 = !DILocation(line: 56, column: 10, scope: !2239)
!2300 = !DILocation(line: 59, column: 6, scope: !2239)
!2301 = !DILocation(line: 59, column: 13, scope: !2239)
!2302 = !DILocation(line: 59, column: 20, scope: !2239)
!2303 = !DILocation(line: 59, column: 25, scope: !2239)
!2304 = !DILocation(line: 60, column: 10, scope: !2239)
!2305 = !DILocation(line: 60, column: 15, scope: !2239)
!2306 = !DILocation(line: 61, column: 8, scope: !2239)
!2307 = !DILocation(line: 63, column: 36, scope: !2239)
!2308 = !DILocation(line: 63, column: 41, scope: !2239)
!2309 = !DILocation(line: 63, column: 58, scope: !2239)
!2310 = !DILocation(line: 63, column: 71, scope: !2239)
!2311 = !DILocation(line: 63, column: 76, scope: !2239)
!2312 = !DILocation(line: 63, column: 62, scope: !2239)
!2313 = !DILocation(line: 63, column: 12, scope: !2239)
!2314 = !DILocation(line: 65, column: 36, scope: !2239)
!2315 = !DILocation(line: 65, column: 51, scope: !2239)
!2316 = !DILocation(line: 65, column: 56, scope: !2239)
!2317 = !DILocation(line: 65, column: 41, scope: !2239)
!2318 = !DILocation(line: 65, column: 35, scope: !2239)
!2319 = !DILocation(line: 65, column: 4, scope: !2239)
!2320 = !DILocation(line: 66, column: 5, scope: !2239)
!2321 = !DILocation(line: 66, column: 18, scope: !2239)
!2322 = !DILocation(line: 66, column: 33, scope: !2239)
!2323 = !DILocation(line: 66, column: 38, scope: !2239)
!2324 = !DILocation(line: 66, column: 23, scope: !2239)
!2325 = !DILocation(line: 66, column: 4, scope: !2239)
!2326 = !DILocation(line: 73, column: 26, scope: !2239)
!2327 = !DILocation(line: 73, column: 3, scope: !2239)
!2328 = !DILocation(line: 74, column: 21, scope: !2239)
!2329 = !DILocation(line: 74, column: 20, scope: !2239)
!2330 = !DILocation(line: 74, column: 3, scope: !2239)
!2331 = !DILocation(line: 75, column: 20, scope: !2239)
!2332 = !DILocation(line: 75, column: 3, scope: !2239)
!2333 = !DILocation(line: 76, column: 3, scope: !2239)
!2334 = !DILocation(line: 69, column: 41, scope: !2239)
!2335 = !DILocation(line: 69, column: 46, scope: !2239)
!2336 = !DILocation(line: 69, column: 12, scope: !2239)
!2337 = !DILocation(line: 78, column: 2, scope: !2239)
!2338 = distinct !DISubprogram(name: "runtime.printlock", linkageName: "runtime.printlock", scope: !171, file: !171, line: 99, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!2339 = !DILocation(line: 101, column: 2, scope: !2338)
!2340 = distinct !DISubprogram(name: "runtime.printspace", linkageName: "runtime.printspace", scope: !108, file: !108, line: 282, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!2341 = !DILocation(line: 283, column: 9, scope: !2340)
!2342 = !DILocation(line: 284, column: 2, scope: !2340)
!2343 = distinct !DISubprogram(name: "runtime.printunlock", linkageName: "runtime.printunlock", scope: !171, file: !171, line: 103, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!2344 = !DILocation(line: 105, column: 2, scope: !2343)
!2345 = distinct !DISubprogram(name: "runtime.fminimum", linkageName: "fminimum", scope: !1336, file: !1336, line: 60, type: !2346, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2348)
!2346 = !DISubroutineType(types: !2347)
!2347 = !{!276, !276}
!2348 = !{!2349, !2350}
!2349 = !DILocalVariable(name: "x", arg: 1, scope: !2345, file: !1336, line: 60, type: !276)
!2350 = !DILocalVariable(name: "y", arg: 2, scope: !2345, file: !1336, line: 60, type: !276)
!2351 = !DILocation(line: 60, column: 6, scope: !2345)
!2352 = !DILocation(line: 61, column: 24, scope: !2345)
!2353 = !DILocation(line: 61, column: 27, scope: !2345)
!2354 = !DILocation(line: 61, column: 23, scope: !2345)
!2355 = !DILocation(line: 61, column: 2, scope: !2345)
!2356 = distinct !DISubprogram(name: "runtime.minimumFloat64", linkageName: "runtime.minimumFloat64", scope: !1336, file: !1336, line: 87, type: !2346, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2357)
!2357 = !{!2358, !2359}
!2358 = !DILocalVariable(name: "x", arg: 1, scope: !2356, file: !1336, line: 87, type: !276)
!2359 = !DILocalVariable(name: "y", arg: 2, scope: !2356, file: !1336, line: 87, type: !276)
!2360 = !DILocation(line: 87, column: 6, scope: !2356)
!2361 = !DILocation(line: 88, column: 38, scope: !2356)
!2362 = !DILocation(line: 88, column: 41, scope: !2356)
!2363 = !DILocation(line: 88, column: 37, scope: !2356)
!2364 = !DILocation(line: 88, column: 2, scope: !2356)
!2365 = distinct !DISubprogram(name: "runtime.minimumFloat[float64, int64]", linkageName: "runtime.minimumFloat[basic:float64,basic:int64]", scope: !1336, file: !1336, line: 101, type: !2366, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2368)
!2366 = !DISubroutineType(types: !2367)
!2367 = !{!276, !276, !1552, !1552}
!2368 = !{!2369, !2370, !2371, !2372, !2373, !2374}
!2369 = !DILocalVariable(name: "x", arg: 1, scope: !2365, file: !1336, line: 101, type: !276)
!2370 = !DILocalVariable(name: "y", arg: 2, scope: !2365, file: !1336, line: 101, type: !276)
!2371 = !DILocalVariable(name: "minPosNaN", arg: 3, scope: !2365, file: !1336, line: 101, type: !1552)
!2372 = !DILocalVariable(name: "magMask", arg: 4, scope: !2365, file: !1336, line: 101, type: !1552)
!2373 = !DILocalVariable(name: "xBits", scope: !2365, file: !1336, line: 102, type: !263)
!2374 = !DILocalVariable(name: "yBits", scope: !2365, file: !1336, line: 103, type: !263)
!2375 = !DILocation(line: 101, column: 6, scope: !2365)
!2376 = !DILocation(line: 101, column: 40, scope: !2365)
!2377 = !DILocation(line: 101, column: 43, scope: !2365)
!2378 = !DILocation(line: 102, column: 11, scope: !2365)
!2379 = !DILocation(line: 102, column: 2, scope: !2365)
!2380 = !DILocation(line: 103, column: 11, scope: !2365)
!2381 = !DILocation(line: 103, column: 2, scope: !2365)
!2382 = !DILocation(line: 107, column: 7, scope: !2365)
!2383 = !DILocation(line: 107, column: 16, scope: !2365)
!2384 = !DILocation(line: 107, column: 13, scope: !2365)
!2385 = !DILocation(line: 0, scope: !2365)
!2386 = !DILocation(line: 108, column: 10, scope: !2365)
!2387 = !DILocation(line: 108, column: 3, scope: !2365)
!2388 = !DILocation(line: 109, column: 7, scope: !2365)
!2389 = !DILocation(line: 109, column: 16, scope: !2365)
!2390 = !DILocation(line: 109, column: 13, scope: !2365)
!2391 = !DILocation(line: 110, column: 10, scope: !2365)
!2392 = !DILocation(line: 110, column: 3, scope: !2365)
!2393 = !DILocation(line: 118, column: 5, scope: !2365)
!2394 = !DILocation(line: 118, column: 11, scope: !2365)
!2395 = !DILocation(line: 119, column: 12, scope: !2365)
!2396 = !DILocation(line: 119, column: 3, scope: !2365)
!2397 = !DILocation(line: 121, column: 5, scope: !2365)
!2398 = !DILocation(line: 121, column: 11, scope: !2365)
!2399 = !DILocation(line: 122, column: 12, scope: !2365)
!2400 = !DILocation(line: 122, column: 3, scope: !2365)
!2401 = !DILocation(line: 124, column: 5, scope: !2365)
!2402 = !DILocation(line: 124, column: 14, scope: !2365)
!2403 = !DILocation(line: 124, column: 11, scope: !2365)
!2404 = !DILocation(line: 125, column: 10, scope: !2365)
!2405 = !DILocation(line: 125, column: 3, scope: !2365)
!2406 = !DILocation(line: 127, column: 10, scope: !2365)
!2407 = !DILocation(line: 127, column: 3, scope: !2365)
!2408 = distinct !DISubprogram(name: "runtime.fminimumf", linkageName: "fminimumf", scope: !1336, file: !1336, line: 65, type: !2409, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2412)
!2409 = !DISubroutineType(types: !2410)
!2410 = !{!2411, !2411}
!2411 = !DIBasicType(name: "float32", size: 32, encoding: DW_ATE_float)
!2412 = !{!2413, !2414}
!2413 = !DILocalVariable(name: "x", arg: 1, scope: !2408, file: !1336, line: 65, type: !2411)
!2414 = !DILocalVariable(name: "y", arg: 2, scope: !2408, file: !1336, line: 65, type: !2411)
!2415 = !DILocation(line: 65, column: 6, scope: !2408)
!2416 = !DILocation(line: 66, column: 24, scope: !2408)
!2417 = !DILocation(line: 66, column: 27, scope: !2408)
!2418 = !DILocation(line: 66, column: 23, scope: !2408)
!2419 = !DILocation(line: 66, column: 2, scope: !2408)
!2420 = distinct !DISubprogram(name: "runtime.minimumFloat32", linkageName: "runtime.minimumFloat32", scope: !1336, file: !1336, line: 83, type: !2409, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2421)
!2421 = !{!2422, !2423}
!2422 = !DILocalVariable(name: "x", arg: 1, scope: !2420, file: !1336, line: 83, type: !2411)
!2423 = !DILocalVariable(name: "y", arg: 2, scope: !2420, file: !1336, line: 83, type: !2411)
!2424 = !DILocation(line: 83, column: 6, scope: !2420)
!2425 = !DILocation(line: 84, column: 38, scope: !2420)
!2426 = !DILocation(line: 84, column: 41, scope: !2420)
!2427 = !DILocation(line: 84, column: 37, scope: !2420)
!2428 = !DILocation(line: 84, column: 2, scope: !2420)
!2429 = distinct !DISubprogram(name: "runtime.minimumFloat[float32, int32]", linkageName: "runtime.minimumFloat[basic:float32,basic:int32]", scope: !1336, file: !1336, line: 101, type: !2430, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2432)
!2430 = !DISubroutineType(types: !2431)
!2431 = !{!2411, !2411, !87, !87}
!2432 = !{!2433, !2434, !2435, !2436, !2437, !2438}
!2433 = !DILocalVariable(name: "x", arg: 1, scope: !2429, file: !1336, line: 101, type: !2411)
!2434 = !DILocalVariable(name: "y", arg: 2, scope: !2429, file: !1336, line: 101, type: !2411)
!2435 = !DILocalVariable(name: "minPosNaN", arg: 3, scope: !2429, file: !1336, line: 101, type: !87)
!2436 = !DILocalVariable(name: "magMask", arg: 4, scope: !2429, file: !1336, line: 101, type: !87)
!2437 = !DILocalVariable(name: "xBits", scope: !2429, file: !1336, line: 102, type: !263)
!2438 = !DILocalVariable(name: "yBits", scope: !2429, file: !1336, line: 103, type: !263)
!2439 = !DILocation(line: 101, column: 6, scope: !2429)
!2440 = !DILocation(line: 101, column: 40, scope: !2429)
!2441 = !DILocation(line: 101, column: 43, scope: !2429)
!2442 = !DILocation(line: 102, column: 11, scope: !2429)
!2443 = !DILocation(line: 102, column: 2, scope: !2429)
!2444 = !DILocation(line: 103, column: 11, scope: !2429)
!2445 = !DILocation(line: 103, column: 2, scope: !2429)
!2446 = !DILocation(line: 107, column: 7, scope: !2429)
!2447 = !DILocation(line: 107, column: 16, scope: !2429)
!2448 = !DILocation(line: 107, column: 13, scope: !2429)
!2449 = !DILocation(line: 0, scope: !2429)
!2450 = !DILocation(line: 108, column: 10, scope: !2429)
!2451 = !DILocation(line: 108, column: 3, scope: !2429)
!2452 = !DILocation(line: 109, column: 7, scope: !2429)
!2453 = !DILocation(line: 109, column: 16, scope: !2429)
!2454 = !DILocation(line: 109, column: 13, scope: !2429)
!2455 = !DILocation(line: 110, column: 10, scope: !2429)
!2456 = !DILocation(line: 110, column: 3, scope: !2429)
!2457 = !DILocation(line: 118, column: 5, scope: !2429)
!2458 = !DILocation(line: 118, column: 11, scope: !2429)
!2459 = !DILocation(line: 119, column: 12, scope: !2429)
!2460 = !DILocation(line: 119, column: 3, scope: !2429)
!2461 = !DILocation(line: 121, column: 5, scope: !2429)
!2462 = !DILocation(line: 121, column: 11, scope: !2429)
!2463 = !DILocation(line: 122, column: 12, scope: !2429)
!2464 = !DILocation(line: 122, column: 3, scope: !2429)
!2465 = !DILocation(line: 124, column: 5, scope: !2429)
!2466 = !DILocation(line: 124, column: 14, scope: !2429)
!2467 = !DILocation(line: 124, column: 11, scope: !2429)
!2468 = !DILocation(line: 125, column: 10, scope: !2429)
!2469 = !DILocation(line: 125, column: 3, scope: !2429)
!2470 = !DILocation(line: 127, column: 10, scope: !2429)
!2471 = !DILocation(line: 127, column: 3, scope: !2429)
!2472 = distinct !DISubprogram(name: "runtime.fmaximum", linkageName: "fmaximum", scope: !1336, file: !1336, line: 70, type: !2346, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2473)
!2473 = !{!2474, !2475}
!2474 = !DILocalVariable(name: "x", arg: 1, scope: !2472, file: !1336, line: 70, type: !276)
!2475 = !DILocalVariable(name: "y", arg: 2, scope: !2472, file: !1336, line: 70, type: !276)
!2476 = !DILocation(line: 70, column: 6, scope: !2472)
!2477 = !DILocation(line: 71, column: 24, scope: !2472)
!2478 = !DILocation(line: 71, column: 27, scope: !2472)
!2479 = !DILocation(line: 71, column: 23, scope: !2472)
!2480 = !DILocation(line: 71, column: 2, scope: !2472)
!2481 = distinct !DISubprogram(name: "runtime.maximumFloat64", linkageName: "runtime.maximumFloat64", scope: !1336, file: !1336, line: 95, type: !2346, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2482)
!2482 = !{!2483, !2484}
!2483 = !DILocalVariable(name: "x", arg: 1, scope: !2481, file: !1336, line: 95, type: !276)
!2484 = !DILocalVariable(name: "y", arg: 2, scope: !2481, file: !1336, line: 95, type: !276)
!2485 = !DILocation(line: 95, column: 6, scope: !2481)
!2486 = !DILocation(line: 96, column: 38, scope: !2481)
!2487 = !DILocation(line: 96, column: 41, scope: !2481)
!2488 = !DILocation(line: 96, column: 37, scope: !2481)
!2489 = !DILocation(line: 96, column: 2, scope: !2481)
!2490 = distinct !DISubprogram(name: "runtime.maximumFloat[float64, int64]", linkageName: "runtime.maximumFloat[basic:float64,basic:int64]", scope: !1336, file: !1336, line: 133, type: !2366, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2491)
!2491 = !{!2492, !2493, !2494, !2495, !2496, !2497, !2498}
!2492 = !DILocalVariable(name: "x", arg: 1, scope: !2490, file: !1336, line: 133, type: !276)
!2493 = !DILocalVariable(name: "y", arg: 2, scope: !2490, file: !1336, line: 133, type: !276)
!2494 = !DILocalVariable(name: "minPosNaN", arg: 3, scope: !2490, file: !1336, line: 133, type: !1552)
!2495 = !DILocalVariable(name: "magMask", arg: 4, scope: !2490, file: !1336, line: 133, type: !1552)
!2496 = !DILocalVariable(name: "xBits", scope: !2490, file: !1336, line: 134, type: !263)
!2497 = !DILocalVariable(name: "yBits", scope: !2490, file: !1336, line: 135, type: !263)
!2498 = !DILocalVariable(name: "maxNegNaN", scope: !2490, file: !1336, line: 149, type: !263)
!2499 = !DILocation(line: 133, column: 6, scope: !2490)
!2500 = !DILocation(line: 133, column: 40, scope: !2490)
!2501 = !DILocation(line: 133, column: 43, scope: !2490)
!2502 = !DILocation(line: 134, column: 11, scope: !2490)
!2503 = !DILocation(line: 134, column: 2, scope: !2490)
!2504 = !DILocation(line: 135, column: 11, scope: !2490)
!2505 = !DILocation(line: 135, column: 2, scope: !2490)
!2506 = !DILocation(line: 142, column: 5, scope: !2490)
!2507 = !DILocation(line: 142, column: 11, scope: !2490)
!2508 = !DILocation(line: 0, scope: !2490)
!2509 = !DILocation(line: 143, column: 12, scope: !2490)
!2510 = !DILocation(line: 143, column: 3, scope: !2490)
!2511 = !DILocation(line: 145, column: 5, scope: !2490)
!2512 = !DILocation(line: 145, column: 11, scope: !2490)
!2513 = !DILocation(line: 146, column: 12, scope: !2490)
!2514 = !DILocation(line: 146, column: 3, scope: !2490)
!2515 = !DILocation(line: 149, column: 16, scope: !2490)
!2516 = !DILocation(line: 149, column: 15, scope: !2490)
!2517 = !DILocation(line: 149, column: 2, scope: !2490)
!2518 = !DILocation(line: 151, column: 7, scope: !2490)
!2519 = !DILocation(line: 151, column: 16, scope: !2490)
!2520 = !DILocation(line: 151, column: 13, scope: !2490)
!2521 = !DILocation(line: 152, column: 10, scope: !2490)
!2522 = !DILocation(line: 152, column: 3, scope: !2490)
!2523 = !DILocation(line: 153, column: 7, scope: !2490)
!2524 = !DILocation(line: 153, column: 16, scope: !2490)
!2525 = !DILocation(line: 153, column: 13, scope: !2490)
!2526 = !DILocation(line: 154, column: 10, scope: !2490)
!2527 = !DILocation(line: 154, column: 3, scope: !2490)
!2528 = !DILocation(line: 156, column: 5, scope: !2490)
!2529 = !DILocation(line: 156, column: 14, scope: !2490)
!2530 = !DILocation(line: 156, column: 11, scope: !2490)
!2531 = !DILocation(line: 157, column: 10, scope: !2490)
!2532 = !DILocation(line: 157, column: 3, scope: !2490)
!2533 = !DILocation(line: 159, column: 10, scope: !2490)
!2534 = !DILocation(line: 159, column: 3, scope: !2490)
!2535 = distinct !DISubprogram(name: "runtime.fmaximumf", linkageName: "fmaximumf", scope: !1336, file: !1336, line: 75, type: !2409, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2536)
!2536 = !{!2537, !2538}
!2537 = !DILocalVariable(name: "x", arg: 1, scope: !2535, file: !1336, line: 75, type: !2411)
!2538 = !DILocalVariable(name: "y", arg: 2, scope: !2535, file: !1336, line: 75, type: !2411)
!2539 = !DILocation(line: 75, column: 6, scope: !2535)
!2540 = !DILocation(line: 76, column: 24, scope: !2535)
!2541 = !DILocation(line: 76, column: 27, scope: !2535)
!2542 = !DILocation(line: 76, column: 23, scope: !2535)
!2543 = !DILocation(line: 76, column: 2, scope: !2535)
!2544 = distinct !DISubprogram(name: "runtime.maximumFloat32", linkageName: "runtime.maximumFloat32", scope: !1336, file: !1336, line: 91, type: !2409, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2545)
!2545 = !{!2546, !2547}
!2546 = !DILocalVariable(name: "x", arg: 1, scope: !2544, file: !1336, line: 91, type: !2411)
!2547 = !DILocalVariable(name: "y", arg: 2, scope: !2544, file: !1336, line: 91, type: !2411)
!2548 = !DILocation(line: 91, column: 6, scope: !2544)
!2549 = !DILocation(line: 92, column: 38, scope: !2544)
!2550 = !DILocation(line: 92, column: 41, scope: !2544)
!2551 = !DILocation(line: 92, column: 37, scope: !2544)
!2552 = !DILocation(line: 92, column: 2, scope: !2544)
!2553 = distinct !DISubprogram(name: "runtime.maximumFloat[float32, int32]", linkageName: "runtime.maximumFloat[basic:float32,basic:int32]", scope: !1336, file: !1336, line: 133, type: !2430, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2554)
!2554 = !{!2555, !2556, !2557, !2558, !2559, !2560, !2561}
!2555 = !DILocalVariable(name: "x", arg: 1, scope: !2553, file: !1336, line: 133, type: !2411)
!2556 = !DILocalVariable(name: "y", arg: 2, scope: !2553, file: !1336, line: 133, type: !2411)
!2557 = !DILocalVariable(name: "minPosNaN", arg: 3, scope: !2553, file: !1336, line: 133, type: !87)
!2558 = !DILocalVariable(name: "magMask", arg: 4, scope: !2553, file: !1336, line: 133, type: !87)
!2559 = !DILocalVariable(name: "xBits", scope: !2553, file: !1336, line: 134, type: !263)
!2560 = !DILocalVariable(name: "yBits", scope: !2553, file: !1336, line: 135, type: !263)
!2561 = !DILocalVariable(name: "maxNegNaN", scope: !2553, file: !1336, line: 149, type: !263)
!2562 = !DILocation(line: 133, column: 6, scope: !2553)
!2563 = !DILocation(line: 133, column: 40, scope: !2553)
!2564 = !DILocation(line: 133, column: 43, scope: !2553)
!2565 = !DILocation(line: 134, column: 11, scope: !2553)
!2566 = !DILocation(line: 134, column: 2, scope: !2553)
!2567 = !DILocation(line: 135, column: 11, scope: !2553)
!2568 = !DILocation(line: 135, column: 2, scope: !2553)
!2569 = !DILocation(line: 142, column: 5, scope: !2553)
!2570 = !DILocation(line: 142, column: 11, scope: !2553)
!2571 = !DILocation(line: 0, scope: !2553)
!2572 = !DILocation(line: 143, column: 12, scope: !2553)
!2573 = !DILocation(line: 143, column: 3, scope: !2553)
!2574 = !DILocation(line: 145, column: 5, scope: !2553)
!2575 = !DILocation(line: 145, column: 11, scope: !2553)
!2576 = !DILocation(line: 146, column: 12, scope: !2553)
!2577 = !DILocation(line: 146, column: 3, scope: !2553)
!2578 = !DILocation(line: 149, column: 16, scope: !2553)
!2579 = !DILocation(line: 149, column: 15, scope: !2553)
!2580 = !DILocation(line: 149, column: 2, scope: !2553)
!2581 = !DILocation(line: 151, column: 7, scope: !2553)
!2582 = !DILocation(line: 151, column: 16, scope: !2553)
!2583 = !DILocation(line: 151, column: 13, scope: !2553)
!2584 = !DILocation(line: 152, column: 10, scope: !2553)
!2585 = !DILocation(line: 152, column: 3, scope: !2553)
!2586 = !DILocation(line: 153, column: 7, scope: !2553)
!2587 = !DILocation(line: 153, column: 16, scope: !2553)
!2588 = !DILocation(line: 153, column: 13, scope: !2553)
!2589 = !DILocation(line: 154, column: 10, scope: !2553)
!2590 = !DILocation(line: 154, column: 3, scope: !2553)
!2591 = !DILocation(line: 156, column: 5, scope: !2553)
!2592 = !DILocation(line: 156, column: 14, scope: !2553)
!2593 = !DILocation(line: 156, column: 11, scope: !2553)
!2594 = !DILocation(line: 157, column: 10, scope: !2553)
!2595 = !DILocation(line: 157, column: 3, scope: !2553)
!2596 = !DILocation(line: 159, column: 10, scope: !2553)
!2597 = !DILocation(line: 159, column: 3, scope: !2553)
!2598 = distinct !DISubprogram(name: "runtime.free", linkageName: "runtime.free", scope: !1415, file: !1415, line: 25, type: !2599, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2601)
!2599 = !DISubroutineType(types: !2600)
!2600 = !{!9}
!2601 = !{!2602}
!2602 = !DILocalVariable(name: "ptr", arg: 1, scope: !2598, file: !1415, line: 25, type: !9)
!2603 = !DILocation(line: 25, column: 6, scope: !2598)
!2604 = !DILocation(line: 27, column: 2, scope: !2598)
!2605 = distinct !DISubprogram(name: "runtime.initHeap", linkageName: "runtime.initHeap", scope: !1415, file: !1415, line: 49, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!2606 = !DILocation(line: 51, column: 2, scope: !2605)
!2607 = distinct !DISubprogram(name: "runtime.main", linkageName: "main", scope: !37, file: !37, line: 80, type: !2608, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2610)
!2608 = !DISubroutineType(types: !2609)
!2609 = !{!87, !84}
!2610 = !{!2611, !2612, !2613, !2614, !2615}
!2611 = !DILocalVariable(name: "argc", arg: 1, scope: !2607, file: !37, line: 80, type: !87)
!2612 = !DILocalVariable(name: "argv", arg: 2, scope: !2607, file: !37, line: 80, type: !84)
!2613 = !DILocalVariable(name: "main_argc", scope: !2607, file: !37, line: 105, type: !87)
!2614 = !DILocalVariable(name: "main_argv", scope: !2607, file: !37, line: 106, type: !84)
!2615 = !DILocalVariable(name: "stackTop", scope: !2607, file: !37, line: 75, type: !38)
!2616 = !DILocation(line: 80, column: 6, scope: !2607)
!2617 = !DILocation(line: 0, scope: !2607)
!2618 = !DILocation(line: 83, column: 15, scope: !2607)
!2619 = !DILocation(line: 87, column: 14, scope: !2607)
!2620 = !DILocation(line: 87, column: 2, scope: !2607)
!2621 = !DILocation(line: 88, column: 14, scope: !2607)
!2622 = !DILocation(line: 88, column: 2, scope: !2607)
!2623 = !DILocation(line: 92, column: 31, scope: !2607)
!2624 = !DILocation(line: 97, column: 35, scope: !2607)
!2625 = !DILocation(line: 97, column: 2, scope: !2607)
!2626 = !DILocation(line: 98, column: 9, scope: !2607)
!2627 = !DILocation(line: 101, column: 2, scope: !2607)
!2628 = distinct !DISubprogram(name: "runtime.allocateHeap", linkageName: "runtime.allocateHeap", scope: !37, file: !37, line: 323, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2629)
!2629 = !{!2630, !2631, !2632, !2633, !2634}
!2630 = !DILocalVariable(name: "heapMaxSize", scope: !2628, file: !37, line: 319, type: !38)
!2631 = !DILocalVariable(name: "addr", scope: !2628, file: !37, line: 329, type: !9)
!2632 = !DILocalVariable(name: "heapStart", scope: !2628, file: !37, line: 321, type: !38)
!2633 = !DILocalVariable(name: "heapSize", scope: !2628, file: !37, line: 318, type: !38)
!2634 = !DILocalVariable(name: "heapEnd", scope: !2628, file: !37, line: 321, type: !38)
!2635 = !DILocation(line: 327, column: 2, scope: !2628)
!2636 = !DILocation(line: 0, scope: !2628)
!2637 = !DILocation(line: 329, column: 21, scope: !2628)
!2638 = !DILocation(line: 329, column: 15, scope: !2628)
!2639 = !DILocation(line: 329, column: 3, scope: !2628)
!2640 = !DILocation(line: 330, column: 6, scope: !2628)
!2641 = !DILocation(line: 330, column: 11, scope: !2628)
!2642 = !DILocation(line: 335, column: 4, scope: !2628)
!2643 = !DILocation(line: 336, column: 7, scope: !2628)
!2644 = !DILocation(line: 336, column: 19, scope: !2628)
!2645 = !DILocation(line: 337, column: 17, scope: !2628)
!2646 = !DILocation(line: 341, column: 23, scope: !2628)
!2647 = !DILocation(line: 341, column: 22, scope: !2628)
!2648 = !DILocation(line: 341, column: 3, scope: !2628)
!2649 = !DILocation(line: 342, column: 13, scope: !2628)
!2650 = !DILocation(line: 342, column: 25, scope: !2628)
!2651 = !DILocation(line: 342, column: 23, scope: !2628)
!2652 = !DILocation(line: 342, column: 3, scope: !2628)
!2653 = !DILocation(line: 345, column: 2, scope: !2628)
!2654 = distinct !DISubprogram(name: "runtime.runMain", linkageName: "runtime.runMain", scope: !37, file: !37, line: 135, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332)
!2655 = !DILocation(line: 136, column: 5, scope: !2654)
!2656 = !DILocation(line: 137, column: 2, scope: !2654)
!2657 = distinct !DISubprogram(name: "runtime.run", linkageName: "runtime.run", scope: !171, file: !171, line: 23, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2658)
!2658 = !{!2659}
!2659 = !DILocalVariable(name: "mainExited", scope: !2657, file: !171, line: 16, type: !21)
!2660 = !DILocation(line: 24, column: 10, scope: !2657)
!2661 = !DILocation(line: 25, column: 10, scope: !2657)
!2662 = !DILocation(line: 26, column: 9, scope: !2657)
!2663 = !DILocation(line: 27, column: 10, scope: !2657)
!2664 = !DILocation(line: 28, column: 2, scope: !2657)
!2665 = !DILocation(line: 29, column: 2, scope: !2657)
!2666 = distinct !DISubprogram(name: "runtime.initAll", linkageName: "runtime.initAll", scope: !1405, file: !1405, line: 24, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1861)
!2667 = !DILocation(line: 24, scope: !2666)
!2668 = distinct !DISubprogram(name: "runtime.tinygo_sigpanic", linkageName: "tinygo_sigpanic", scope: !37, file: !37, line: 150, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2669)
!2669 = !{!2670, !2671}
!2670 = !DILocalVariable(name: "tinygo_caught_signal", scope: !2668, file: !37, line: 143, type: !87)
!2671 = !DILocalVariable(name: "sig", scope: !2668, file: !37, line: 151, type: !87)
!2672 = !DILocation(line: 151, column: 9, scope: !2668)
!2673 = !DILocation(line: 151, column: 2, scope: !2668)
!2674 = !DILocation(line: 152, column: 9, scope: !2668)
!2675 = !DILocation(line: 153, column: 7, scope: !2668)
!2676 = !DILocation(line: 0, scope: !2668)
!2677 = !DILocation(line: 154, column: 15, scope: !2668)
!2678 = !DILocation(line: 160, column: 2, scope: !2668)
!2679 = !DILocation(line: 153, column: 20, scope: !2668)
!2680 = !DILocation(line: 155, column: 7, scope: !2668)
!2681 = !DILocation(line: 156, column: 15, scope: !2668)
!2682 = !DILocation(line: 158, column: 15, scope: !2668)
!2683 = distinct !DISubprogram(name: "runtime.tinygo_handle_fatal_signal", linkageName: "tinygo_handle_fatal_signal", scope: !37, file: !37, line: 168, type: !2684, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2686)
!2684 = !DISubroutineType(types: !2685)
!2685 = !{!87, !38}
!2686 = !{!2687, !2688}
!2687 = !DILocalVariable(name: "sig", arg: 1, scope: !2683, file: !37, line: 168, type: !87)
!2688 = !DILocalVariable(name: "addr", arg: 2, scope: !2683, file: !37, line: 168, type: !38)
!2689 = !DILocation(line: 168, column: 6, scope: !2683)
!2690 = !DILocation(line: 0, scope: !2683)
!2691 = !DILocation(line: 170, column: 7, scope: !2683)
!2692 = !DILocation(line: 174, column: 5, scope: !2683)
!2693 = !DILocation(line: 174, column: 10, scope: !2683)
!2694 = !DILocation(line: 175, column: 14, scope: !2683)
!2695 = !DILocation(line: 176, column: 12, scope: !2683)
!2696 = !DILocation(line: 176, column: 11, scope: !2683)
!2697 = !DILocation(line: 180, column: 13, scope: !2683)
!2698 = !DILocation(line: 181, column: 9, scope: !2683)
!2699 = !DILocation(line: 182, column: 7, scope: !2683)
!2700 = !DILocation(line: 183, column: 10, scope: !2683)
!2701 = !DILocation(line: 200, column: 8, scope: !2683)
!2702 = !DILocation(line: 200, column: 7, scope: !2683)
!2703 = !DILocation(line: 201, column: 2, scope: !2683)
!2704 = !DILocation(line: 184, column: 7, scope: !2683)
!2705 = !DILocation(line: 185, column: 10, scope: !2683)
!2706 = !DILocation(line: 186, column: 7, scope: !2683)
!2707 = !DILocation(line: 187, column: 10, scope: !2683)
!2708 = !DILocation(line: 189, column: 11, scope: !2683)
!2709 = !DILocation(line: 189, column: 10, scope: !2683)
!2710 = !DILocation(line: 178, column: 14, scope: !2683)
!2711 = distinct !DISubprogram(name: "runtime.tinygo_signal_handler", linkageName: "tinygo_signal_handler", scope: !37, file: !37, line: 464, type: !2171, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1332, retainedNodes: !2712)
!2712 = !{!2713}
!2713 = !DILocalVariable(name: "s", arg: 1, scope: !2711, file: !37, line: 464, type: !87)
!2714 = !DILocation(line: 464, column: 6, scope: !2711)
!2715 = !DILocation(line: 465, column: 41, scope: !2711)
!2716 = !DILocation(line: 465, column: 31, scope: !2711)
!2717 = !DILocation(line: 465, column: 20, scope: !2711)
!2718 = !DILocation(line: 469, column: 21, scope: !2711)
!2719 = !DILocation(line: 469, column: 25, scope: !2711)
!2720 = !DILocation(line: 0, scope: !2711)
!2721 = !DILocation(line: 473, column: 22, scope: !2711)
!2722 = !DILocation(line: 475, column: 2, scope: !2711)
!2723 = distinct !DISubprogram(name: "main.parentTgid", linkageName: "main.parentTgid", scope: !174, file: !174, line: 107, type: !2724, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1859, retainedNodes: !2733)
!2724 = !DISubroutineType(types: !2725)
!2725 = !{!2726}
!2726 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2727, size: 64, align: 64, dwarfAddressSpace: 0)
!2727 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreTaskStruct", baseType: !2728)
!2728 = !DICompositeType(tag: DW_TAG_structure_type, size: 128, align: 64, elements: !2729)
!2729 = !{!2730, !2731, !2732}
!2730 = !DIDerivedType(tag: DW_TAG_member, name: "ExitCode", baseType: !87, size: 32, align: 32)
!2731 = !DIDerivedType(tag: DW_TAG_member, name: "Tgid", baseType: !87, size: 32, align: 32, offset: 32)
!2732 = !DIDerivedType(tag: DW_TAG_member, name: "RealParent", baseType: !2726, size: 64, align: 64, offset: 64)
!2733 = !{!2734, !2735, !2736}
!2734 = !DILocalVariable(name: "task", arg: 1, scope: !2723, file: !174, line: 107, type: !2726)
!2735 = !DILocalVariable(name: "parent", scope: !2723, file: !174, line: 108, type: !2726)
!2736 = !DILocalVariable(name: "tgid", scope: !2723, file: !174, line: 109, type: !87)
!2737 = !DILocation(line: 107, column: 6, scope: !2723)
!2738 = !DILocation(line: 108, column: 6, scope: !2723)
!2739 = !DILocation(line: 109, column: 6, scope: !2723)
!2740 = !DILocation(line: 110, column: 65, scope: !2723)
!2741 = !DILocation(line: 110, column: 70, scope: !2723)
!2742 = !DILocation(line: 110, column: 20, scope: !2723)
!2743 = !DILocation(line: 111, column: 63, scope: !2723)
!2744 = !DILocation(line: 111, column: 70, scope: !2723)
!2745 = !DILocation(line: 111, column: 20, scope: !2723)
!2746 = !DILocation(line: 112, column: 9, scope: !2723)
!2747 = !DILocation(line: 112, column: 2, scope: !2723)
!2748 = distinct !DISubprogram(name: "main.handle_exec", linkageName: "handle_exec", scope: !174, file: !174, line: 118, type: !2599, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1859, retainedNodes: !2749)
!2749 = !{!2750, !2751, !2752, !2753, !2754, !2755, !2771, !2772, !2773, !2774, !2775, !2781}
!2750 = !DILocalVariable(name: "ctx", arg: 1, scope: !2748, file: !174, line: 118, type: !9)
!2751 = !DILocalVariable(name: "pid", scope: !2748, file: !174, line: 119, type: !32)
!2752 = !DILocalVariable(name: "ts", scope: !2748, file: !174, line: 120, type: !11)
!2753 = !DILocalVariable(name: "minDurationNs", scope: !2748, file: !174, line: 59, type: !11)
!2754 = !DILocalVariable(name: "p", scope: !2748, file: !174, line: 127, type: !9)
!2755 = !DILocalVariable(name: "e", scope: !2748, file: !174, line: 131, type: !2756)
!2756 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2757, size: 64, align: 64, dwarfAddressSpace: 0)
!2757 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.event", baseType: !2758)
!2758 = !DICompositeType(tag: DW_TAG_structure_type, size: 1344, align: 64, elements: !2759)
!2759 = !{!2760, !2761, !2762, !2763, !2764, !2766, !2770}
!2760 = !DIDerivedType(tag: DW_TAG_member, name: "Pid", baseType: !87, size: 32, align: 32)
!2761 = !DIDerivedType(tag: DW_TAG_member, name: "Ppid", baseType: !87, size: 32, align: 32, offset: 32)
!2762 = !DIDerivedType(tag: DW_TAG_member, name: "ExitCode", baseType: !32, size: 32, align: 32, offset: 64)
!2763 = !DIDerivedType(tag: DW_TAG_member, name: "DurationNs", baseType: !11, size: 64, align: 64, offset: 128)
!2764 = !DIDerivedType(tag: DW_TAG_member, name: "Comm", baseType: !2765, size: 128, align: 8, offset: 192)
!2765 = !DICompositeType(tag: DW_TAG_array_type, baseType: !204, size: 128, align: 8, elements: !131)
!2766 = !DIDerivedType(tag: DW_TAG_member, name: "Filename", baseType: !2767, size: 1016, align: 8, offset: 320)
!2767 = !DICompositeType(tag: DW_TAG_array_type, baseType: !204, size: 1016, align: 8, elements: !2768)
!2768 = !{!2769}
!2769 = !DISubrange(count: 127, lowerBound: 0)
!2770 = !DIDerivedType(tag: DW_TAG_member, name: "ExitEvent", baseType: !21, size: 8, align: 8, offset: 1336)
!2771 = !DILocalVariable(name: "task", scope: !2748, file: !174, line: 132, type: !2726)
!2772 = !DILocalVariable(name: "ExitEvent", scope: !2748, file: !174, line: 41, type: !21)
!2773 = !DILocalVariable(name: "Pid", scope: !2748, file: !174, line: 35, type: !87)
!2774 = !DILocalVariable(name: "Ppid", scope: !2748, file: !174, line: 36, type: !87)
!2775 = !DILocalVariable(name: "tp", scope: !2748, file: !174, line: 139, type: !2776)
!2776 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2777, size: 64, align: 64, dwarfAddressSpace: 0)
!2777 = !DIDerivedType(tag: DW_TAG_typedef, name: "main.bpfCoreTraceEventRawSchedProcessExec", baseType: !2778)
!2778 = !DICompositeType(tag: DW_TAG_structure_type, size: 32, align: 32, elements: !2779)
!2779 = !{!2780}
!2780 = !DIDerivedType(tag: DW_TAG_member, name: "__data_loc_filename", baseType: !32, size: 32, align: 32)
!2781 = !DILocalVariable(name: "fnameOff", scope: !2748, file: !174, line: 140, type: !38)
!2782 = !DILocation(line: 118, column: 6, scope: !2748)
!2783 = !DILocation(line: 119, column: 2, scope: !2748)
!2784 = !DILocation(line: 119, column: 36, scope: !2748)
!2785 = !DILocation(line: 119, column: 39, scope: !2748)
!2786 = !DILocation(line: 119, column: 15, scope: !2748)
!2787 = !DILocation(line: 120, column: 2, scope: !2748)
!2788 = !DILocation(line: 120, column: 21, scope: !2748)
!2789 = !DILocation(line: 121, column: 18, scope: !2748)
!2790 = !DILocation(line: 123, column: 5, scope: !2748)
!2791 = !DILocation(line: 123, column: 19, scope: !2748)
!2792 = !DILocation(line: 0, scope: !2748)
!2793 = !DILocation(line: 124, column: 3, scope: !2748)
!2794 = !DILocation(line: 127, column: 24, scope: !2748)
!2795 = !DILocation(line: 127, column: 2, scope: !2748)
!2796 = !DILocation(line: 128, column: 5, scope: !2748)
!2797 = !DILocation(line: 128, column: 7, scope: !2748)
!2798 = !DILocation(line: 129, column: 3, scope: !2748)
!2799 = !DILocation(line: 131, column: 16, scope: !2748)
!2800 = !DILocation(line: 131, column: 2, scope: !2748)
!2801 = !DILocation(line: 132, column: 48, scope: !2748)
!2802 = !DILocation(line: 132, column: 2, scope: !2748)
!2803 = !DILocation(line: 134, column: 2, scope: !2748)
!2804 = !DILocation(line: 134, column: 4, scope: !2748)
!2805 = !DILocation(line: 135, column: 2, scope: !2748)
!2806 = !DILocation(line: 135, column: 16, scope: !2748)
!2807 = !DILocation(line: 135, column: 4, scope: !2748)
!2808 = !DILocation(line: 136, column: 2, scope: !2748)
!2809 = !DILocation(line: 136, column: 22, scope: !2748)
!2810 = !DILocation(line: 136, column: 21, scope: !2748)
!2811 = !DILocation(line: 136, column: 4, scope: !2748)
!2812 = !DILocation(line: 137, column: 36, scope: !2748)
!2813 = !DILocation(line: 137, column: 38, scope: !2748)
!2814 = !DILocation(line: 137, column: 19, scope: !2748)
!2815 = !DILocation(line: 139, column: 48, scope: !2748)
!2816 = !DILocation(line: 139, column: 2, scope: !2748)
!2817 = !DILocation(line: 140, column: 22, scope: !2748)
!2818 = !DILocation(line: 140, column: 25, scope: !2748)
!2819 = !DILocation(line: 140, column: 45, scope: !2748)
!2820 = !DILocation(line: 140, column: 21, scope: !2748)
!2821 = !DILocation(line: 140, column: 2, scope: !2748)
!2822 = !DILocation(line: 141, column: 40, scope: !2748)
!2823 = !DILocation(line: 141, column: 42, scope: !2748)
!2824 = !DILocation(line: 141, column: 92, scope: !2748)
!2825 = !DILocation(line: 141, column: 91, scope: !2748)
!2826 = !DILocation(line: 141, column: 97, scope: !2748)
!2827 = !DILocation(line: 141, column: 96, scope: !2748)
!2828 = !DILocation(line: 141, column: 83, scope: !2748)
!2829 = !DILocation(line: 141, column: 23, scope: !2748)
!2830 = !DILocation(line: 143, column: 19, scope: !2748)
!2831 = !DILocation(line: 143, column: 18, scope: !2748)
!2832 = !DILocation(line: 144, column: 2, scope: !2748)
!2833 = distinct !DISubprogram(name: "main.handle_exit", linkageName: "handle_exit", scope: !174, file: !174, line: 150, type: !2599, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1859, retainedNodes: !2834)
!2834 = !{!2835, !2836, !2837, !2838, !2839, !2840, !2841, !2842, !2843, !2844, !2845, !2846, !2847, !2848, !2849, !2850}
!2835 = !DILocalVariable(name: "ctx", arg: 1, scope: !2833, file: !174, line: 150, type: !9)
!2836 = !DILocalVariable(name: "id", scope: !2833, file: !174, line: 151, type: !11)
!2837 = !DILocalVariable(name: "pid", scope: !2833, file: !174, line: 152, type: !32)
!2838 = !DILocalVariable(name: "tid", scope: !2833, file: !174, line: 153, type: !32)
!2839 = !DILocalVariable(name: "durationNs", scope: !2833, file: !174, line: 158, type: !11)
!2840 = !DILocalVariable(name: "start", scope: !2833, file: !174, line: 159, type: !9)
!2841 = !DILocalVariable(name: "minDurationNs", scope: !2833, file: !174, line: 59, type: !11)
!2842 = !DILocalVariable(name: "p", scope: !2833, file: !174, line: 170, type: !9)
!2843 = !DILocalVariable(name: "e", scope: !2833, file: !174, line: 174, type: !2756)
!2844 = !DILocalVariable(name: "task", scope: !2833, file: !174, line: 175, type: !2726)
!2845 = !DILocalVariable(name: "ExitEvent", scope: !2833, file: !174, line: 41, type: !21)
!2846 = !DILocalVariable(name: "DurationNs", scope: !2833, file: !174, line: 38, type: !11)
!2847 = !DILocalVariable(name: "Pid", scope: !2833, file: !174, line: 35, type: !87)
!2848 = !DILocalVariable(name: "Ppid", scope: !2833, file: !174, line: 36, type: !87)
!2849 = !DILocalVariable(name: "exitCode", scope: !2833, file: !174, line: 181, type: !87)
!2850 = !DILocalVariable(name: "ExitCode", scope: !2833, file: !174, line: 37, type: !32)
!2851 = !DILocation(line: 150, column: 6, scope: !2833)
!2852 = !DILocation(line: 151, column: 28, scope: !2833)
!2853 = !DILocation(line: 151, column: 2, scope: !2833)
!2854 = !DILocation(line: 152, column: 2, scope: !2833)
!2855 = !DILocation(line: 152, column: 16, scope: !2833)
!2856 = !DILocation(line: 152, column: 19, scope: !2833)
!2857 = !DILocation(line: 152, column: 15, scope: !2833)
!2858 = !DILocation(line: 153, column: 16, scope: !2833)
!2859 = !DILocation(line: 153, column: 15, scope: !2833)
!2860 = !DILocation(line: 153, column: 2, scope: !2833)
!2861 = !DILocation(line: 154, column: 5, scope: !2833)
!2862 = !DILocation(line: 154, column: 12, scope: !2833)
!2863 = !DILocation(line: 154, column: 9, scope: !2833)
!2864 = !DILocation(line: 0, scope: !2833)
!2865 = !DILocation(line: 155, column: 3, scope: !2833)
!2866 = !DILocation(line: 158, column: 6, scope: !2833)
!2867 = !DILocation(line: 159, column: 30, scope: !2833)
!2868 = !DILocation(line: 159, column: 5, scope: !2833)
!2869 = !DILocation(line: 159, column: 82, scope: !2833)
!2870 = !DILocation(line: 159, column: 88, scope: !2833)
!2871 = !DILocation(line: 160, column: 29, scope: !2833)
!2872 = !DILocation(line: 160, column: 45, scope: !2833)
!2873 = !DILocation(line: 160, column: 34, scope: !2833)
!2874 = !DILocation(line: 160, column: 32, scope: !2833)
!2875 = !DILocation(line: 160, column: 3, scope: !2833)
!2876 = !DILocation(line: 164, column: 18, scope: !2833)
!2877 = !DILocation(line: 166, column: 5, scope: !2833)
!2878 = !DILocation(line: 166, column: 19, scope: !2833)
!2879 = !DILocation(line: 166, column: 27, scope: !2833)
!2880 = !DILocation(line: 166, column: 40, scope: !2833)
!2881 = !DILocation(line: 166, column: 38, scope: !2833)
!2882 = !DILocation(line: 167, column: 3, scope: !2833)
!2883 = !DILocation(line: 170, column: 24, scope: !2833)
!2884 = !DILocation(line: 170, column: 2, scope: !2833)
!2885 = !DILocation(line: 171, column: 5, scope: !2833)
!2886 = !DILocation(line: 171, column: 7, scope: !2833)
!2887 = !DILocation(line: 172, column: 3, scope: !2833)
!2888 = !DILocation(line: 174, column: 16, scope: !2833)
!2889 = !DILocation(line: 174, column: 2, scope: !2833)
!2890 = !DILocation(line: 175, column: 48, scope: !2833)
!2891 = !DILocation(line: 175, column: 2, scope: !2833)
!2892 = !DILocation(line: 177, column: 2, scope: !2833)
!2893 = !DILocation(line: 177, column: 4, scope: !2833)
!2894 = !DILocation(line: 178, column: 2, scope: !2833)
!2895 = !DILocation(line: 178, column: 17, scope: !2833)
!2896 = !DILocation(line: 178, column: 4, scope: !2833)
!2897 = !DILocation(line: 179, column: 2, scope: !2833)
!2898 = !DILocation(line: 179, column: 16, scope: !2833)
!2899 = !DILocation(line: 179, column: 4, scope: !2833)
!2900 = !DILocation(line: 180, column: 2, scope: !2833)
!2901 = !DILocation(line: 180, column: 22, scope: !2833)
!2902 = !DILocation(line: 180, column: 21, scope: !2833)
!2903 = !DILocation(line: 180, column: 4, scope: !2833)
!2904 = !DILocation(line: 181, column: 6, scope: !2833)
!2905 = !DILocation(line: 182, column: 67, scope: !2833)
!2906 = !DILocation(line: 182, column: 72, scope: !2833)
!2907 = !DILocation(line: 182, column: 20, scope: !2833)
!2908 = !DILocation(line: 183, column: 2, scope: !2833)
!2909 = !DILocation(line: 183, column: 22, scope: !2833)
!2910 = !DILocation(line: 183, column: 30, scope: !2833)
!2911 = !DILocation(line: 183, column: 35, scope: !2833)
!2912 = !DILocation(line: 183, column: 4, scope: !2833)
!2913 = !DILocation(line: 184, column: 36, scope: !2833)
!2914 = !DILocation(line: 184, column: 38, scope: !2833)
!2915 = !DILocation(line: 184, column: 19, scope: !2833)
!2916 = !DILocation(line: 186, column: 19, scope: !2833)
!2917 = !DILocation(line: 186, column: 18, scope: !2833)
!2918 = !DILocation(line: 187, column: 2, scope: !2833)
!2919 = !DILocation(line: 161, column: 12, scope: !2833)
!2920 = !DILocation(line: 161, column: 26, scope: !2833)
!2921 = !DILocation(line: 162, column: 3, scope: !2833)
!2922 = distinct !DISubprogram(name: "main.main", linkageName: "main.main", scope: !174, file: !174, line: 190, type: !1918, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !1859)
!2923 = !DILocation(line: 190, column: 15, scope: !2922)

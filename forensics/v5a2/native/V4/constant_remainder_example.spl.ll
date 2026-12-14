declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.mark(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 %arg0)
  ret i32 %arg0

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = sext i32 %v1 to i64
  %v6 = mul i64 %v5, 354224107
  %v7 = ashr i64 %v6, 35
  %v8 = trunc i64 %v7 to i32
  %v9 = ashr i32 %v1, 31
  %v10 = sub i32 %v8, %v9
  %v11 = mul i32 %v10, 97
  %v12 = sub i32 %v1, %v11
  %v13 = call i32 @write(i32 %v12)
  %v16 = mul i64 %v5, 175916583
  %v17 = ashr i64 %v16, 44
  %v18 = trunc i64 %v17 to i32
  %v20 = sub i32 %v18, %v9
  %v21 = mul i32 %v20, 100003
  %v22 = sub i32 %v1, %v21
  %v23 = call i32 @write(i32 %v22)
  %v26 = mul i64 %v5, 2863311531
  %v27 = ashr i64 %v26, 33
  %v28 = trunc i64 %v27 to i32
  %v30 = sub i32 %v28, %v9
  %v31 = mul i32 %v30, 3
  %v32 = sub i32 %v1, %v31
  %v33 = call i32 @write(i32 %v32)
  %v35 = lshr i32 %v1, 31
  %v36 = add i32 %v1, %v35
  %v37 = and i32 %v36, -2
  %v38 = sub i32 %v1, %v37
  %v39 = call i32 @write(i32 %v38)
  %v42 = and i32 %v9, 1073741823
  %v43 = add i32 %v1, %v42
  %v44 = and i32 %v43, -1073741824
  %v45 = sub i32 %v1, %v44
  %v46 = call i32 @write(i32 %v45)
  %v49 = mul i64 %v5, 1073741825
  %v50 = ashr i64 %v49, 61
  %v51 = trunc i64 %v50 to i32
  %v53 = sub i32 %v51, %v9
  %v54 = mul i32 %v53, 2147483647
  %v55 = sub i32 %v1, %v54
  %v56 = call i32 @write(i32 %v55)
  %v58 = sext i32 %v3 to i64
  %v59 = mul i64 %v58, 175916583
  %v60 = ashr i64 %v59, 44
  %v61 = trunc i64 %v60 to i32
  %v62 = ashr i32 %v3, 31
  %v63 = sub i32 %v61, %v62
  %v64 = mul i32 %v63, 100003
  %v65 = sub i32 %v3, %v64
  %v66 = call i32 @write(i32 %v65)
  %v69 = mul i64 %v58, 354224107
  %v70 = ashr i64 %v69, 35
  %v71 = trunc i64 %v70 to i32
  %v73 = sub i32 %v71, %v62
  %v74 = mul i32 %v73, 97
  %v75 = sub i32 %v3, %v74
  %v76 = call i32 @write(i32 %v75)
  %v86 = call i32 @write(i32 %v75)
  %v88 = add i32 %v3, 1
  %v149 = call i32 @write(i32 %v88)
  %v90 = sext i32 %v88 to i64
  %v91 = mul i64 %v90, 354224107
  %v92 = ashr i64 %v91, 35
  %v93 = trunc i64 %v92 to i32
  %v94 = ashr i32 %v88, 31
  %v95 = sub i32 %v93, %v94
  %v96 = mul i32 %v95, 97
  %v97 = sub i32 %v88, %v96
  %v98 = call i32 @write(i32 %v97)
  %v100 = call i32 @write(i32 %v88)
  %v150 = call i32 @write(i32 11)
  %v103 = srem i32 %v88, 11
  %v104 = call i32 @write(i32 %v103)
  %v151 = call i32 @write(i32 %v88)
  %v107 = call i32 @write(i32 0)
  %v152 = call i32 @write(i32 %v88)
  %v110 = call i32 @write(i32 0)
  %v112 = icmp eq i32 %v1, -2147483648
  %v113 = select i1 %v112, i32 0, i32 %v1
  %v114 = call i32 @write(i32 %v113)
  %v116 = icmp eq i32 %v88, -2147483648
  %v117 = select i1 %v116, i32 0, i32 %v88
  %v118 = call i32 @write(i32 %v117)
  %v121 = zext i1 %v112 to i32
  %v122 = call i32 @write(i32 %v121)
  %v125 = and i32 %v9, 7
  %v126 = add i32 %v1, %v125
  %v127 = ashr i32 %v126, 3
  %v128 = sub i32 0, %v127
  %v129 = call i32 @write(i32 %v128)
  %v137 = call i32 @write(i32 %v30)
  %v145 = sub i32 0, %v95
  %v146 = call i32 @write(i32 %v145)
  %v147 = call i32 @write(i32 -5)
  %v148 = call i32 @write(i32 3)
  ret i32 0

}

define i32 @spl.fn.mark.const.0(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 11)
  ret i32 11

}

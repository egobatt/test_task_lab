set SRC      ..                      
set RTL_DIR  $SRC/../rtl             
set COMPILE_OPTS "-sv +acc +incdir+$SRC/pkg"

set rtl    data_comparator_bug.sv
set outdir res_bug

set tests {
  data_comp_smoke_test
  data_comp_corner_test
  data_comp_random_test
  data_comp_b2b_test
  data_comp_reset_test
  data_comp_reset_rand_test
}

set NoQuitOnFinish 1      ;
onbreak {resume}          ;

quit -sim
file delete {*}[glob -nocomplain *.ucdb]
file delete {*}[glob -nocomplain *_test.log]
if {![file exists work]} {vlib work}

vlog {*}$COMPILE_OPTS +cover=bcesf $SRC/if/data_comp_if.sv $RTL_DIR/$rtl
vlog {*}$COMPILE_OPTS $SRC/pkg/data_comp_pkg.sv $SRC/top/tb_top.sv

foreach t $tests {
  echo "=================== $t ==================="
  transcript file ${t}.log
  vsim -coverage -voptargs="+acc" work.tb_top +UVM_TESTNAME=$t +UVM_NO_RELNOTES
  coverage save -onexit ${t}.ucdb
  run -all
  quit -sim
}
transcript file ""

set ucdbs [glob -nocomplain *_test.ucdb]
if {[llength $ucdbs] == 0} {
  puts "!!! Не найдено ни одного .ucdb"
} else {
  puts [exec vcover merge total.ucdb {*}$ucdbs]
  catch {exec vcover report -details -cvg total.ucdb -output cov_all.txt}
  catch {exec vcover report -details -cvg -zeros total.ucdb -output zeros.txt}
  catch {exec vcover report -details total.ucdb -output code_cov.txt}
}

puts ""
puts "================ СВОДКА ($rtl) ================"
foreach t $tests {
  set e "?"; set fa "?"; set chk ""; set cov ""
  if {![catch {set f [open ${t}.log r]}]} {
    set data [read $f]; close $f
    regexp {UVM_ERROR :\s+(\d+)} $data -> e
    regexp {UVM_FATAL :\s+(\d+)} $data -> fa
    regexp {\[SB_REPORT\][^\n]*} $data chk
    regexp {\[COV\][^\n]*} $data cov
  }
  puts [format "%-28s UVM_ERROR=%-5s UVM_FATAL=%s" $t $e $fa]
  if {$chk ne ""} {puts "    $chk"}
  if {$cov ne ""} {puts "    $cov"}
}
puts "Итоговое покрытие: cov_all.txt, незакрытые бины: zeros.txt"
puts "Открыть базу:  vsim -viewcov total.ucdb"

file mkdir $outdir
foreach f [concat [glob -nocomplain *_test.log] [glob -nocomplain *.ucdb] [glob -nocomplain cov_all.txt zeros.txt code_cov.txt]] {
  file rename -force $f $outdir/
}
puts "Результаты скопированы в папку $outdir"

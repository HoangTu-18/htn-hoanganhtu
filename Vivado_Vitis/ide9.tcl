set here [file dirname [file normalize [info script]]]
cd $here
set ws [file join $here Vitis9]
setws $ws
if {![file exists $ws/sortdemo/.project]} {
 app create -name sortdemo -hw $here/sort9.xsa -proc microblaze_0 -os standalone -lang C -template {Empty Application}
}
file copy -force main.c $ws/sortdemo/src/main.c
app build -name sortdemo
puts "ELF [file size $ws/sortdemo/Debug/sortdemo.elf]"
exit

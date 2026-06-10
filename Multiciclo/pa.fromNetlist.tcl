
# PlanAhead Launch Script for Post-Synthesis floorplanning, created by Project Navigator

create_project -name Multiciclo -dir "D:/Documentos/MEOSIA/Segundo/AC/Multiciclo/planAhead_run_5" -part xc6slx16csg324-3
set_property design_mode GateLvl [get_property srcset [current_run -impl]]
set_property edif_top_file "D:/Documentos/MEOSIA/Segundo/AC/Multiciclo/MULTICICLO.ngc" [ get_property srcset [ current_run ] ]
add_files -norecurse { {D:/Documentos/MEOSIA/Segundo/AC/Multiciclo} {ipcore_dir} }
set_property target_constrs_file "PINES.ucf" [current_fileset -constrset]
add_files [list {PINES.ucf}] -fileset [get_property constrset [current_run]]
link_design

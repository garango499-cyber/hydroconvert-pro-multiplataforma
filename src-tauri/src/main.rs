// Oculta la ventana de consola en Windows en compilacion release
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

fn main() {
    hydroconvert_pro_lib::run()
}

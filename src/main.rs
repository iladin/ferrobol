// cobolc — a compiler for a practical subset of COBOL, written in Rust.
//
//   cobolc prog.cbl          compile and run (VM backend)
//   cobolc prog.cbl --asm    compile and disassemble the bytecode
//
// Modules: lexer -> parser (AST) -> bytecode (CG) -> vm | native (Cranelift).

mod ast;
mod bytecode;
mod lexer;
mod native;
mod parser;
mod vm;

use std::env;

use crate::bytecode::{compile, disasm};
use crate::lexer::Lexer;
use crate::parser::Parser;
use crate::vm::VM;

// ============================== main ==============================

fn main() {
    let args: Vec<String> = env::args().skip(1).collect();
    let mut src_path = None;
    let mut asm = false;
    let mut native = false;
    let mut no_run = false;
    for a in &args {
        match a.as_str() {
            "--asm" | "-asm" => asm = true,
            "--native" | "-native" => native = true,
            "--no-run" | "-no-run" => no_run = true,
            _ => src_path = Some(a.clone()),
        }
    }
    let Some(path) = src_path else {
        eprintln!("usage: cobolc <file.cbl> [--asm] [--native] [--no-run]");
        std::process::exit(2);
    };
    let src = match std::fs::read_to_string(&path) {
        Ok(s) => s,
        Err(e) => {
            eprintln!("error: cannot read {}: {}", path, e);
            std::process::exit(1);
        }
    };

    let (toks, lines) = match Lexer::new(&src).run() {
        Ok(t) => t,
        Err(e) => {
            eprintln!("lex error: {}", e);
            std::process::exit(1);
        }
    };
    let prog = match Parser::new(toks, lines).parse() {
        Ok(p) => p,
        Err(e) => {
            eprintln!("parse error: {}", e);
            std::process::exit(1);
        }
    };
    let comp = match compile(&prog) {
        Ok(c) => c,
        Err(e) => {
            eprintln!("codegen error: {}", e);
            std::process::exit(1);
        }
    };

    eprintln!(
        "compiled {} ({} data items, {} paragraphs, {} instructions)",
        prog.program_id,
        prog.data.len(),
        prog.paragraphs.len(),
        comp.ins.len()
    );

    if asm {
        disasm(&comp);
        return;
    }

    if native {
        let pb = std::path::PathBuf::from(&path);
        let obj = pb.with_extension("obj");
        let exe = pb.with_extension("exe");
        match native::build_native_exe(&comp, &obj, &exe) {
            Ok(()) => eprintln!("native: {} -> {}", obj.display(), exe.display()),
            Err(e) => {
                eprintln!("native build error: {}", e);
                std::process::exit(1);
            }
        }
        if no_run {
            return;
        }
        let exe_abs = exe.canonicalize().unwrap_or_else(|_| exe.clone());
        match std::process::Command::new(&exe_abs).status() {
            Ok(st) => std::process::exit(st.code().unwrap_or(1)),
            Err(e) => {
                eprintln!("cannot run {}: {}", exe.display(), e);
                std::process::exit(1);
            }
        }
    }

    if no_run {
        return;
    }
    let mut vm = VM::new(&comp);
    if let Err(e) = vm.run() {
        eprintln!("runtime error: {}", e);
        std::process::exit(1);
    }
}

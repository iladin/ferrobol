# cobolc — status & next ideas

## Status (green)
- 29-program suite passes on both backends (stack VM + Cranelift native .exe), output identical.
- Dual backends: `cobolc prog.cbl` (VM), `cobolc prog.cbl --native` (standalone exe via rust-lld).
- Constant folding with jump/call target remapping (bytecode.rs: fold_constants).
- Intrinsics: LENGTH, INTEGER, MAX, MIN, SUM, MEAN, NUMVAL (numeric results scaled ×100).
- Subscripted MOVE targets and sources (T(I) on both sides).
- Subscripted DISPLAY items (DISPLAY T(I)).
- OCCURS DEPENDING ON (`OCCURS a TO b TIMES DEPENDING ON n`): runtime bound checks, VM + native.
- PIC adjacent-character repetition (`PIC XX`, `PIC XXX`) in both WORKING-STORAGE and record PIC clauses.
- OCCURS tables with runtime subscripts (LoadVarS/StoreVarS, bounds-checked on both backends).

## Next ideas (pick one)
- REDEFINES clauses (shared-storage overlay).
- Dead-code elimination pass; native basic-block merging for speed.

## Gotchas learned
- native.rs Ins arms run in () context — emit rt_err+retn(cx.c(1)), never Rust `return Err`.
- cranelift IntCC: SignedGreaterThan/SignedLessThan (no GreaterThan).
- All numerics scaled ×100 — LENGTH-style results need ×100.
- StoreVarS stack order: [value, index], index on top — pop index first.
- cx helpers: ld/st take ir::Value addresses; blk/at/brif/icmp(IntCC,..)/bor/sdiv/retn.
- edit_file new_string must be real content, never placeholders.

# Ferrobol — status & next ideas

## Status (green)
- 36-program suite passes on both backends (stack VM + Cranelift native .exe), output identical; negative tests live in neg/ (must exit 1).
- Dual backends: `ferrobol prog.cbl` (VM), `ferrobol prog.cbl --native` (standalone exe via rust-lld).
- Constant folding with jump/call target remapping (bytecode.rs: fold_constants).
- Intrinsics: LENGTH, INTEGER, MAX, MIN, SUM, MEAN, NUMVAL (numeric results scaled ×100).
- Subscripted MOVE targets and sources (T(I) on both sides).
- Subscripted DISPLAY items (DISPLAY T(I)).
- OCCURS DEPENDING ON (`OCCURS a TO b TIMES DEPENDING ON n`): runtime bound checks, VM + native.
- PIC adjacent-character repetition (`PIC XX`, `PIC XXX`) in both WORKING-STORAGE and record PIC clauses.
- OCCURS tables with runtime subscripts (LoadVarS/StoreVarS, bounds-checked on both backends).

## Done since last check
- ROUNDED clause: `ROUNDED` on COMPUTE/ADD/SUBTRACT/MULTIPLY/DIVIDE rounds the result to the receiving field's decimal places (half away from zero) via the new Ins::Round opcode; both backends; test rounded.cbl
- SET/INDEX: `SET v TO n`, `SET v UP BY n`, `SET v DOWN BY n` (desugared to MOVE/ADD/SUBTRACT in the parser); `USAGE INDEX` data clause accepted; string operands rejected (neg/setstr.cbl); test setidx.cbl
- REDEFINES: overlay items link in VarDecl (`link`); every named-variable store propagates via the new Ins::AliasCopy (converts Num<->Str per the partner's PIC); init values propagate in vm::init_values (shared by VM and native, later declaration wins); REDEFINES on OCCURS tables / unknown targets / chained redefinitions rejected at compile time; tests redef.cbl, neg/redef-unknown.cbl, neg/redef-table.cbl
- COPY book/replace: textual `.cpy` inclusion in main.rs (expand_copies), searches source dir then copybooks/, nested COPYs (depth<=16), case-insensitive keyword scan; REPLACING not supported; tests copytest.cbl (nested), neg/copymiss.cbl
- Dead-code elimination: unreachable code removed (BFS reachability from pc 0 + jump/call targets), branch targets remapped; test dead.cbl
- Nested (multi-dimensional) OCCURS tables: `GRID OCCURS 3 TIMES OCCURS 4 TIMES`, accessed `GRID(I,J)` or `GRID(I)(J)`; per-dimension bounds checks via the new Ins::Raise opcode; flat index `1 + sum (idx_j-1)*stride_j` composed in codegen (VM/native subscript opcodes unchanged); tests nested.cbl, chained.cbl, neg/oob.cbl

- Native basic-block merging: consecutive non-terminating instructions share one Cranelift block; blocks start only at terminators, branch targets, and post-call; the Ret dispatch table is restricted to real call sites (fixes a dominance bug where fall-through edges broke raw values). Perf-neutral vs the pre-merge build (cranelift already folded fall-through pairs) — kept for the cleaner CFG (~1/3 the blocks). FERROBOL_DUMP=1 dumps text IR for debugging.

## Next ideas (pick one)
- REDEFINES on OCCURS tables (needs per-element alias propagation).
- Zoned-decimal byte-level REDEFINES semantics (current model converts values).
- SET with multiple targets (`SET a, b TO n`) and POINTER usage.

## Gotchas learned
- Paragraph code is emitted per-chunk and concatenated; branch targets patched directly with paragraph-local positions are WRONG — always register fixups (Target::Label + new_label) so the layout bases get added.
- native.rs Ins arms run in () context — emit rt_err+retn(cx.c(1)), never Rust `return Err`.
- cranelift IntCC: SignedGreaterThan/SignedLessThan (no GreaterThan).
- All numerics scaled ×100 — LENGTH-style results need ×100.
- StoreVarS stack order: [value, index], index on top — pop index first.
- cx helpers: ld/st take ir::Value addresses; blk/at/brif/icmp(IntCC,..)/bor/sdiv/retn.
- edit_file new_string must be real content, never placeholders.

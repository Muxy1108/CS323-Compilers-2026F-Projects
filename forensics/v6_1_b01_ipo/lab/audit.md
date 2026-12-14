## ZIP inspection before implementation

v2, v4, v5, A all use the same grammar. See V2/hash, V4/hash, V5/hash, A/hash, archives, history and status.
- FunctionInliner V2 and V4 differ in the changed-caller cleanup switch. Both use up to six blocks, budget 96, recursive expansion up to six, specializeConstantArguments, predecessor remapping and continuation PHIs. V5 and A share the much smaller 24-instruction single-block path plus the optional 32-instruction extension (off). Preserve its fixed point before IPO.
- V2/V4 FunctionIR only add instructionCount and replaceInstruction over A for unrelated lowering. IRGenerator dispatches per-function scalar passes then module inlining. A adds MemoryOptimizer as the final pass after inlining. Preserve this ordering.
- Historical ScalarOptimizer consumes FunctionEffects and calls LoopUnroller. A retains A2 and exposes DCE to M3L. New scalar cleanup uses only SCCP, CFG cleanup, CSE, DCE. No new loop passes.
- V2/V4 TailRecursionConverter lacks V5/A's integer-only parameter and stack guards and simultaneous argument rename fix. Keep A unchanged.
- V2/V4 FunctionEffects use the same initially read-only fixed point over written roots (globals and formal arguments). For I4 use conservative recursion and call barriers in DSE.

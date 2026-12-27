/* _ZN14ScriptCommands22SystemWaitForStreaming4skipEv
 * ScriptCommands::SystemWaitForStreaming::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21395
 * Address: 0x00613144  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21395
 * Status: analysis listing
 */

00613144 <_ZN14ScriptCommands22SystemWaitForStreaming4skipEv>:
  613144:	e59f3010 	ldr	r3, [pc, #16]	; 61315c <_ZN14ScriptCommands22SystemWaitForStreaming4skipEv+0x18>
  613148:	e3a02001 	mov	r2, #1	; 0x1
  61314c:	e79f3003 	ldr	r3, [pc, r3]
  613150:	e5933000 	ldr	r3, [r3]
  613154:	e5c326b0 	strb	r2, [r3, #1712]
  613158:	e12fff1e 	bx	lr
  61315c:	00875aa0 	.word	0x00875aa0

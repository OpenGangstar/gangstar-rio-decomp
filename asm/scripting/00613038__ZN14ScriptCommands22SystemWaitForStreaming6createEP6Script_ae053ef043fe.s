/* _ZN14ScriptCommands22SystemWaitForStreaming6createEP6Script
 * ScriptCommands::SystemWaitForStreaming::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10578
 * Address: 0x00613038  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10578
 * Status: analysis listing
 */

00613038 <_ZN14ScriptCommands22SystemWaitForStreaming6createEP6Script>:
  613038:	e59f102c 	ldr	r1, [pc, #44]	; 61306c <_ZN14ScriptCommands22SystemWaitForStreaming6createEP6Script+0x34>
  61303c:	e3012ce8 	movw	r2, #7400	; 0x1ce8
  613040:	e92d4070 	push	{r4, r5, r6, lr}
  613044:	e3a03001 	mov	r3, #1	; 0x1
  613048:	e1a04000 	mov	r4, r0
  61304c:	e08f1001 	add	r1, pc, r1
  613050:	e3a00028 	mov	r0, #40	; 0x28
  613054:	ebf5e494 	bl	38c2ac <_Z11CustomAllocjPKcii>
  613058:	e1a01004 	mov	r1, r4
  61305c:	e1a05000 	mov	r5, r0
  613060:	eb000017 	bl	6130c4 <_ZN14ScriptCommands22SystemWaitForStreamingC1EP6Script>
  613064:	e1a00005 	mov	r0, r5
  613068:	e8bd8070 	pop	{r4, r5, r6, pc}
  61306c:	00740398 	.word	0x00740398

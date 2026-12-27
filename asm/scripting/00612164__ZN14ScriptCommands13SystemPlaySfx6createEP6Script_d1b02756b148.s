/* _ZN14ScriptCommands13SystemPlaySfx6createEP6Script
 * ScriptCommands::SystemPlaySfx::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33116
 * Address: 0x00612164  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33116
 * Status: analysis listing
 */

00612164 <_ZN14ScriptCommands13SystemPlaySfx6createEP6Script>:
  612164:	e59f102c 	ldr	r1, [pc, #44]	; 612198 <_ZN14ScriptCommands13SystemPlaySfx6createEP6Script+0x34>
  612168:	e3012c03 	movw	r2, #7171	; 0x1c03
  61216c:	e92d4070 	push	{r4, r5, r6, lr}
  612170:	e3a03001 	mov	r3, #1	; 0x1
  612174:	e1a04000 	mov	r4, r0
  612178:	e08f1001 	add	r1, pc, r1
  61217c:	e3a00014 	mov	r0, #20	; 0x14
  612180:	ebf5e849 	bl	38c2ac <_Z11CustomAllocjPKcii>
  612184:	e1a01004 	mov	r1, r4
  612188:	e1a05000 	mov	r5, r0
  61218c:	eb00001b 	bl	612200 <_ZN14ScriptCommands13SystemPlaySfxC1EP6Script>
  612190:	e1a00005 	mov	r0, r5
  612194:	e8bd8070 	pop	{r4, r5, r6, pc}
  612198:	0074126c 	.word	0x0074126c

/* _ZN14ScriptCommands11SystemDebug6createEP6Script
 * ScriptCommands::SystemDebug::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19232
 * Address: 0x00613370  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19232
 * Status: analysis listing
 */

00613370 <_ZN14ScriptCommands11SystemDebug6createEP6Script>:
  613370:	e59f102c 	ldr	r1, [pc, #44]	; 6133a4 <_ZN14ScriptCommands11SystemDebug6createEP6Script+0x34>
  613374:	e3012d7e 	movw	r2, #7550	; 0x1d7e
  613378:	e92d4070 	push	{r4, r5, r6, lr}
  61337c:	e3a03001 	mov	r3, #1	; 0x1
  613380:	e1a04000 	mov	r4, r0
  613384:	e08f1001 	add	r1, pc, r1
  613388:	e3a00014 	mov	r0, #20	; 0x14
  61338c:	ebf5e3c6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  613390:	e1a01004 	mov	r1, r4
  613394:	e1a05000 	mov	r5, r0
  613398:	eb00001b 	bl	61340c <_ZN14ScriptCommands11SystemDebugC1EP6Script>
  61339c:	e1a00005 	mov	r0, r5
  6133a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6133a4:	00740060 	.word	0x00740060

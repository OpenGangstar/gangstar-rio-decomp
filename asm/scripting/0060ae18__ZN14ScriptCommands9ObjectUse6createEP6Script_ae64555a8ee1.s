/* _ZN14ScriptCommands9ObjectUse6createEP6Script
 * ScriptCommands::ObjectUse::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24723
 * Address: 0x0060ae18  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24723
 * Status: analysis listing
 */

0060ae18 <_ZN14ScriptCommands9ObjectUse6createEP6Script>:
  60ae18:	e59f102c 	ldr	r1, [pc, #44]	; 60ae4c <_ZN14ScriptCommands9ObjectUse6createEP6Script+0x34>
  60ae1c:	e3012359 	movw	r2, #4953	; 0x1359
  60ae20:	e92d4070 	push	{r4, r5, r6, lr}
  60ae24:	e3a03001 	mov	r3, #1	; 0x1
  60ae28:	e1a04000 	mov	r4, r0
  60ae2c:	e08f1001 	add	r1, pc, r1
  60ae30:	e3a00014 	mov	r0, #20	; 0x14
  60ae34:	ebf6051c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60ae38:	e1a01004 	mov	r1, r4
  60ae3c:	e1a05000 	mov	r5, r0
  60ae40:	eb00001b 	bl	60aeb4 <_ZN14ScriptCommands9ObjectUseC1EP6Script>
  60ae44:	e1a00005 	mov	r0, r5
  60ae48:	e8bd8070 	pop	{r4, r5, r6, pc}
  60ae4c:	007485b8 	.word	0x007485b8

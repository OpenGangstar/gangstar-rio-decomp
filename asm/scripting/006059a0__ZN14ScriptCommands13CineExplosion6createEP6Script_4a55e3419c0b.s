/* _ZN14ScriptCommands13CineExplosion6createEP6Script
 * ScriptCommands::CineExplosion::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19408
 * Address: 0x006059a0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19408
 * Status: analysis listing
 */

006059a0 <_ZN14ScriptCommands13CineExplosion6createEP6Script>:
  6059a0:	e59f102c 	ldr	r1, [pc, #44]	; 6059d4 <_ZN14ScriptCommands13CineExplosion6createEP6Script+0x34>
  6059a4:	e3002d7f 	movw	r2, #3455	; 0xd7f
  6059a8:	e92d4070 	push	{r4, r5, r6, lr}
  6059ac:	e3a03001 	mov	r3, #1	; 0x1
  6059b0:	e1a04000 	mov	r4, r0
  6059b4:	e08f1001 	add	r1, pc, r1
  6059b8:	e3a00014 	mov	r0, #20	; 0x14
  6059bc:	ebf61a3a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6059c0:	e1a01004 	mov	r1, r4
  6059c4:	e1a05000 	mov	r5, r0
  6059c8:	eb00001b 	bl	605a3c <_ZN14ScriptCommands13CineExplosionC1EP6Script>
  6059cc:	e1a00005 	mov	r0, r5
  6059d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6059d4:	0074da30 	.word	0x0074da30

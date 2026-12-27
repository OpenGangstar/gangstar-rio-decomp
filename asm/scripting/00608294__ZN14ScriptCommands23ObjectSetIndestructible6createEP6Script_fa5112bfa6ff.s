/* _ZN14ScriptCommands23ObjectSetIndestructible6createEP6Script
 * ScriptCommands::ObjectSetIndestructible::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36167
 * Address: 0x00608294  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 36167
 * Status: analysis listing
 */

00608294 <_ZN14ScriptCommands23ObjectSetIndestructible6createEP6Script>:
  608294:	e59f102c 	ldr	r1, [pc, #44]	; 6082c8 <_ZN14ScriptCommands23ObjectSetIndestructible6createEP6Script+0x34>
  608298:	e30120e4 	movw	r2, #4324	; 0x10e4
  60829c:	e92d4070 	push	{r4, r5, r6, lr}
  6082a0:	e3a03001 	mov	r3, #1	; 0x1
  6082a4:	e1a04000 	mov	r4, r0
  6082a8:	e08f1001 	add	r1, pc, r1
  6082ac:	e3a0001c 	mov	r0, #28	; 0x1c
  6082b0:	ebf60ffd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6082b4:	e1a01004 	mov	r1, r4
  6082b8:	e1a05000 	mov	r5, r0
  6082bc:	eb00001c 	bl	608334 <_ZN14ScriptCommands23ObjectSetIndestructibleC1EP6Script>
  6082c0:	e1a00005 	mov	r0, r5
  6082c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6082c8:	0074b13c 	.word	0x0074b13c

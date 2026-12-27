/* _ZN14ScriptCommands13PlayerSetName6createEP6Script
 * ScriptCommands::PlayerSetName::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27282
 * Address: 0x0060bb9c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27282
 * Status: analysis listing
 */

0060bb9c <_ZN14ScriptCommands13PlayerSetName6createEP6Script>:
  60bb9c:	e59f102c 	ldr	r1, [pc, #44]	; 60bbd0 <_ZN14ScriptCommands13PlayerSetName6createEP6Script+0x34>
  60bba0:	e3012495 	movw	r2, #5269	; 0x1495
  60bba4:	e92d4070 	push	{r4, r5, r6, lr}
  60bba8:	e3a03001 	mov	r3, #1	; 0x1
  60bbac:	e1a04000 	mov	r4, r0
  60bbb0:	e08f1001 	add	r1, pc, r1
  60bbb4:	e3a00014 	mov	r0, #20	; 0x14
  60bbb8:	ebf601bb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60bbbc:	e1a01004 	mov	r1, r4
  60bbc0:	e1a05000 	mov	r5, r0
  60bbc4:	eb000017 	bl	60bc28 <_ZN14ScriptCommands13PlayerSetNameC1EP6Script>
  60bbc8:	e1a00005 	mov	r0, r5
  60bbcc:	e8bd8070 	pop	{r4, r5, r6, pc}
  60bbd0:	00747834 	.word	0x00747834

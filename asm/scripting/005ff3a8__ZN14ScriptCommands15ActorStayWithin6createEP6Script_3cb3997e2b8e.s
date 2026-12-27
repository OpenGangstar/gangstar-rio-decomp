/* _ZN14ScriptCommands15ActorStayWithin6createEP6Script
 * ScriptCommands::ActorStayWithin::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8104
 * Address: 0x005ff3a8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8104
 * Status: analysis listing
 */

005ff3a8 <_ZN14ScriptCommands15ActorStayWithin6createEP6Script>:
  5ff3a8:	e59f102c 	ldr	r1, [pc, #44]	; 5ff3dc <_ZN14ScriptCommands15ActorStayWithin6createEP6Script+0x34>
  5ff3ac:	e3002644 	movw	r2, #1604	; 0x644
  5ff3b0:	e92d4070 	push	{r4, r5, r6, lr}
  5ff3b4:	e3a03001 	mov	r3, #1	; 0x1
  5ff3b8:	e1a04000 	mov	r4, r0
  5ff3bc:	e08f1001 	add	r1, pc, r1
  5ff3c0:	e3a00028 	mov	r0, #40	; 0x28
  5ff3c4:	ebf633b8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ff3c8:	e1a01004 	mov	r1, r4
  5ff3cc:	e1a05000 	mov	r5, r0
  5ff3d0:	eb000020 	bl	5ff458 <_ZN14ScriptCommands15ActorStayWithinC1EP6Script>
  5ff3d4:	e1a00005 	mov	r0, r5
  5ff3d8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff3dc:	00754028 	.word	0x00754028

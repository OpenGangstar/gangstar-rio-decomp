/* _ZN14ScriptCommands13ActorDriveBad6createEP6Script
 * ScriptCommands::ActorDriveBad::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12746
 * Address: 0x005fc62c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12746
 * Status: analysis listing
 */

005fc62c <_ZN14ScriptCommands13ActorDriveBad6createEP6Script>:
  5fc62c:	e59f102c 	ldr	r1, [pc, #44]	; 5fc660 <_ZN14ScriptCommands13ActorDriveBad6createEP6Script+0x34>
  5fc630:	e3a02fc6 	mov	r2, #792	; 0x318
  5fc634:	e92d4070 	push	{r4, r5, r6, lr}
  5fc638:	e3a03001 	mov	r3, #1	; 0x1
  5fc63c:	e1a04000 	mov	r4, r0
  5fc640:	e08f1001 	add	r1, pc, r1
  5fc644:	e3a0003c 	mov	r0, #60	; 0x3c
  5fc648:	ebf63f17 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fc64c:	e1a01004 	mov	r1, r4
  5fc650:	e1a05000 	mov	r5, r0
  5fc654:	eb000046 	bl	5fc774 <_ZN14ScriptCommands13ActorDriveBadC1EP6Script>
  5fc658:	e1a00005 	mov	r0, r5
  5fc65c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fc660:	00756da4 	.word	0x00756da4

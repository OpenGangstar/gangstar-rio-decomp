/* _ZN14ScriptCommands20ActorDriveRecklessly6createEP6Script
 * ScriptCommands::ActorDriveRecklessly::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2760
 * Address: 0x005fd0a0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2760
 * Status: analysis listing
 */

005fd0a0 <_ZN14ScriptCommands20ActorDriveRecklessly6createEP6Script>:
  5fd0a0:	e59f102c 	ldr	r1, [pc, #44]	; 5fd0d4 <_ZN14ScriptCommands20ActorDriveRecklessly6createEP6Script+0x34>
  5fd0a4:	e300241c 	movw	r2, #1052	; 0x41c
  5fd0a8:	e92d4070 	push	{r4, r5, r6, lr}
  5fd0ac:	e3a03001 	mov	r3, #1	; 0x1
  5fd0b0:	e1a04000 	mov	r4, r0
  5fd0b4:	e08f1001 	add	r1, pc, r1
  5fd0b8:	e3a00018 	mov	r0, #24	; 0x18
  5fd0bc:	ebf63c7a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fd0c0:	e1a01004 	mov	r1, r4
  5fd0c4:	e1a05000 	mov	r5, r0
  5fd0c8:	eb00001c 	bl	5fd140 <_ZN14ScriptCommands20ActorDriveRecklesslyC1EP6Script>
  5fd0cc:	e1a00005 	mov	r0, r5
  5fd0d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fd0d4:	00756330 	.word	0x00756330

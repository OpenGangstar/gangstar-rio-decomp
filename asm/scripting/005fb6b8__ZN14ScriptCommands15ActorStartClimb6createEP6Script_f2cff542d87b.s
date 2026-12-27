/* _ZN14ScriptCommands15ActorStartClimb6createEP6Script
 * ScriptCommands::ActorStartClimb::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16048
 * Address: 0x005fb6b8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16048
 * Status: analysis listing
 */

005fb6b8 <_ZN14ScriptCommands15ActorStartClimb6createEP6Script>:
  5fb6b8:	e59f102c 	ldr	r1, [pc, #44]	; 5fb6ec <_ZN14ScriptCommands15ActorStartClimb6createEP6Script+0x34>
  5fb6bc:	e3a02f82 	mov	r2, #520	; 0x208
  5fb6c0:	e92d4070 	push	{r4, r5, r6, lr}
  5fb6c4:	e3a03001 	mov	r3, #1	; 0x1
  5fb6c8:	e1a04000 	mov	r4, r0
  5fb6cc:	e08f1001 	add	r1, pc, r1
  5fb6d0:	e3a00014 	mov	r0, #20	; 0x14
  5fb6d4:	ebf642f4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fb6d8:	e1a01004 	mov	r1, r4
  5fb6dc:	e1a05000 	mov	r5, r0
  5fb6e0:	eb00001b 	bl	5fb754 <_ZN14ScriptCommands15ActorStartClimbC1EP6Script>
  5fb6e4:	e1a00005 	mov	r0, r5
  5fb6e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fb6ec:	00757d18 	.word	0x00757d18

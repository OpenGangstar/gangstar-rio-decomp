/* _ZN14ScriptCommands10ActorDrive6createEP6Script
 * ScriptCommands::ActorDrive::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36308
 * Address: 0x005fbcb0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 36308
 * Status: analysis listing
 */

005fbcb0 <_ZN14ScriptCommands10ActorDrive6createEP6Script>:
  5fbcb0:	e59f102c 	ldr	r1, [pc, #44]	; 5fbce4 <_ZN14ScriptCommands10ActorDrive6createEP6Script+0x34>
  5fbcb4:	e3a02f9b 	mov	r2, #620	; 0x26c
  5fbcb8:	e92d4070 	push	{r4, r5, r6, lr}
  5fbcbc:	e3a03001 	mov	r3, #1	; 0x1
  5fbcc0:	e1a04000 	mov	r4, r0
  5fbcc4:	e08f1001 	add	r1, pc, r1
  5fbcc8:	e3a00014 	mov	r0, #20	; 0x14
  5fbccc:	ebf64176 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fbcd0:	e1a01004 	mov	r1, r4
  5fbcd4:	e1a05000 	mov	r5, r0
  5fbcd8:	eb00001b 	bl	5fbd4c <_ZN14ScriptCommands10ActorDriveC1EP6Script>
  5fbcdc:	e1a00005 	mov	r0, r5
  5fbce0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fbce4:	00757720 	.word	0x00757720

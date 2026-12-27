/* _ZN14ScriptCommands17ActorCorrectCrash6createEP6Script
 * ScriptCommands::ActorCorrectCrash::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35351
 * Address: 0x005fdba4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35351
 * Status: analysis listing
 */

005fdba4 <_ZN14ScriptCommands17ActorCorrectCrash6createEP6Script>:
  5fdba4:	e59f102c 	ldr	r1, [pc, #44]	; 5fdbd8 <_ZN14ScriptCommands17ActorCorrectCrash6createEP6Script+0x34>
  5fdba8:	e30024a8 	movw	r2, #1192	; 0x4a8
  5fdbac:	e92d4070 	push	{r4, r5, r6, lr}
  5fdbb0:	e3a03001 	mov	r3, #1	; 0x1
  5fdbb4:	e1a04000 	mov	r4, r0
  5fdbb8:	e08f1001 	add	r1, pc, r1
  5fdbbc:	e3a00014 	mov	r0, #20	; 0x14
  5fdbc0:	ebf639b9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fdbc4:	e1a01004 	mov	r1, r4
  5fdbc8:	e1a05000 	mov	r5, r0
  5fdbcc:	eb00001b 	bl	5fdc40 <_ZN14ScriptCommands17ActorCorrectCrashC1EP6Script>
  5fdbd0:	e1a00005 	mov	r0, r5
  5fdbd4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fdbd8:	0075582c 	.word	0x0075582c

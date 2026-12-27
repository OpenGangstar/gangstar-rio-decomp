/* _ZN14ScriptCommands11ActorAttack6createEP6Script
 * ScriptCommands::ActorAttack::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27120
 * Address: 0x005fa5cc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27120
 * Status: analysis listing
 */

005fa5cc <_ZN14ScriptCommands11ActorAttack6createEP6Script>:
  5fa5cc:	e59f102c 	ldr	r1, [pc, #44]	; 5fa600 <_ZN14ScriptCommands11ActorAttack6createEP6Script+0x34>
  5fa5d0:	e3a020a6 	mov	r2, #166	; 0xa6
  5fa5d4:	e92d4070 	push	{r4, r5, r6, lr}
  5fa5d8:	e3a03001 	mov	r3, #1	; 0x1
  5fa5dc:	e1a04000 	mov	r4, r0
  5fa5e0:	e08f1001 	add	r1, pc, r1
  5fa5e4:	e3a00024 	mov	r0, #36	; 0x24
  5fa5e8:	ebf6472f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fa5ec:	e1a01004 	mov	r1, r4
  5fa5f0:	e1a05000 	mov	r5, r0
  5fa5f4:	eb00001e 	bl	5fa674 <_ZN14ScriptCommands11ActorAttackC1EP6Script>
  5fa5f8:	e1a00005 	mov	r0, r5
  5fa5fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fa600:	00758e04 	.word	0x00758e04

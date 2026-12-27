/* _ZN14ScriptCommands16ActorMeleeAttack6createEP6Script
 * ScriptCommands::ActorMeleeAttack::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7458
 * Address: 0x00600460  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7458
 * Status: analysis listing
 */

00600460 <_ZN14ScriptCommands16ActorMeleeAttack6createEP6Script>:
  600460:	e59f102c 	ldr	r1, [pc, #44]	; 600494 <_ZN14ScriptCommands16ActorMeleeAttack6createEP6Script+0x34>
  600464:	e300273d 	movw	r2, #1853	; 0x73d
  600468:	e92d4070 	push	{r4, r5, r6, lr}
  60046c:	e3a03001 	mov	r3, #1	; 0x1
  600470:	e1a04000 	mov	r4, r0
  600474:	e08f1001 	add	r1, pc, r1
  600478:	e3a00014 	mov	r0, #20	; 0x14
  60047c:	ebf62f8a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  600480:	e1a01004 	mov	r1, r4
  600484:	e1a05000 	mov	r5, r0
  600488:	eb00001b 	bl	6004fc <_ZN14ScriptCommands16ActorMeleeAttackC1EP6Script>
  60048c:	e1a00005 	mov	r0, r5
  600490:	e8bd8070 	pop	{r4, r5, r6, pc}
  600494:	00752f70 	.word	0x00752f70

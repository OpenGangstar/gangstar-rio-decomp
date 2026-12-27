/* _ZN14ScriptCommands17PlayerSetInInputs6createEP6Script
 * ScriptCommands::PlayerSetInInputs::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8703
 * Address: 0x0060d44c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8703
 * Status: analysis listing
 */

0060d44c <_ZN14ScriptCommands17PlayerSetInInputs6createEP6Script>:
  60d44c:	e59f104c 	ldr	r1, [pc, #76]	; 60d4a0 <_ZN14ScriptCommands17PlayerSetInInputs6createEP6Script+0x54>
  60d450:	e30125e3 	movw	r2, #5603	; 0x15e3
  60d454:	e92d4070 	push	{r4, r5, r6, lr}
  60d458:	e08f1001 	add	r1, pc, r1
  60d45c:	e1a05000 	mov	r5, r0
  60d460:	e3a03001 	mov	r3, #1	; 0x1
  60d464:	e3a00014 	mov	r0, #20	; 0x14
  60d468:	e59f4034 	ldr	r4, [pc, #52]	; 60d4a4 <_ZN14ScriptCommands17PlayerSetInInputs6createEP6Script+0x58>
  60d46c:	ebf5fb8e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60d470:	e59f2030 	ldr	r2, [pc, #48]	; 60d4a8 <_ZN14ScriptCommands17PlayerSetInInputs6createEP6Script+0x5c>
  60d474:	e08f4004 	add	r4, pc, r4
  60d478:	e3a01000 	mov	r1, #0	; 0x0
  60d47c:	e7942002 	ldr	r2, [r4, r2]
  60d480:	e5c01010 	strb	r1, [r0, #16]
  60d484:	e580100c 	str	r1, [r0, #12]
  60d488:	e2821040 	add	r1, r2, #64	; 0x40
  60d48c:	e5805004 	str	r5, [r0, #4]
  60d490:	e2822008 	add	r2, r2, #8	; 0x8
  60d494:	e5801008 	str	r1, [r0, #8]
  60d498:	e5802000 	str	r2, [r0]
  60d49c:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d4a0:	00745f8c 	.word	0x00745f8c
  60d4a4:	00878030 	.word	0x00878030
  60d4a8:	000018cc 	.word	0x000018cc

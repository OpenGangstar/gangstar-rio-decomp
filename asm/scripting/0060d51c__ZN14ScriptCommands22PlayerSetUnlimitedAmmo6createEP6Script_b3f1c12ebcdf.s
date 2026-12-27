/* _ZN14ScriptCommands22PlayerSetUnlimitedAmmo6createEP6Script
 * ScriptCommands::PlayerSetUnlimitedAmmo::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17546
 * Address: 0x0060d51c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17546
 * Status: analysis listing
 */

0060d51c <_ZN14ScriptCommands22PlayerSetUnlimitedAmmo6createEP6Script>:
  60d51c:	e59f104c 	ldr	r1, [pc, #76]	; 60d570 <_ZN14ScriptCommands22PlayerSetUnlimitedAmmo6createEP6Script+0x54>
  60d520:	e30125ed 	movw	r2, #5613	; 0x15ed
  60d524:	e92d4070 	push	{r4, r5, r6, lr}
  60d528:	e08f1001 	add	r1, pc, r1
  60d52c:	e1a05000 	mov	r5, r0
  60d530:	e3a03001 	mov	r3, #1	; 0x1
  60d534:	e3a00014 	mov	r0, #20	; 0x14
  60d538:	e59f4034 	ldr	r4, [pc, #52]	; 60d574 <_ZN14ScriptCommands22PlayerSetUnlimitedAmmo6createEP6Script+0x58>
  60d53c:	ebf5fb5a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60d540:	e59f2030 	ldr	r2, [pc, #48]	; 60d578 <_ZN14ScriptCommands22PlayerSetUnlimitedAmmo6createEP6Script+0x5c>
  60d544:	e08f4004 	add	r4, pc, r4
  60d548:	e3a01000 	mov	r1, #0	; 0x0
  60d54c:	e7942002 	ldr	r2, [r4, r2]
  60d550:	e5c01010 	strb	r1, [r0, #16]
  60d554:	e580100c 	str	r1, [r0, #12]
  60d558:	e2821040 	add	r1, r2, #64	; 0x40
  60d55c:	e5805004 	str	r5, [r0, #4]
  60d560:	e2822008 	add	r2, r2, #8	; 0x8
  60d564:	e5801008 	str	r1, [r0, #8]
  60d568:	e5802000 	str	r2, [r0]
  60d56c:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d570:	00745ebc 	.word	0x00745ebc
  60d574:	00877f60 	.word	0x00877f60
  60d578:	00001a34 	.word	0x00001a34

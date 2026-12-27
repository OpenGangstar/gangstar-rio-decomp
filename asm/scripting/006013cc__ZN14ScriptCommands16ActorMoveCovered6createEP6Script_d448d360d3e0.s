/* _ZN14ScriptCommands16ActorMoveCovered6createEP6Script
 * ScriptCommands::ActorMoveCovered::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35849
 * Address: 0x006013cc  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35849
 * Status: analysis listing
 */

006013cc <_ZN14ScriptCommands16ActorMoveCovered6createEP6Script>:
  6013cc:	e59f1058 	ldr	r1, [pc, #88]	; 60142c <_ZN14ScriptCommands16ActorMoveCovered6createEP6Script+0x60>
  6013d0:	e3002833 	movw	r2, #2099	; 0x833
  6013d4:	e92d4070 	push	{r4, r5, r6, lr}
  6013d8:	e08f1001 	add	r1, pc, r1
  6013dc:	e1a05000 	mov	r5, r0
  6013e0:	e3a03001 	mov	r3, #1	; 0x1
  6013e4:	e3a00018 	mov	r0, #24	; 0x18
  6013e8:	e59f4040 	ldr	r4, [pc, #64]	; 601430 <_ZN14ScriptCommands16ActorMoveCovered6createEP6Script+0x64>
  6013ec:	ebf62bae 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6013f0:	e59f203c 	ldr	r2, [pc, #60]	; 601434 <_ZN14ScriptCommands16ActorMoveCovered6createEP6Script+0x68>
  6013f4:	e08f4004 	add	r4, pc, r4
  6013f8:	eddf7a0a 	flds	s15, [pc, #40]
  6013fc:	e3a01000 	mov	r1, #0	; 0x0
  601400:	e7942002 	ldr	r2, [r4, r2]
  601404:	e580100c 	str	r1, [r0, #12]
  601408:	edc07a05 	fsts	s15, [r0, #20]
  60140c:	e2821040 	add	r1, r2, #64	; 0x40
  601410:	e5805004 	str	r5, [r0, #4]
  601414:	e2822008 	add	r2, r2, #8	; 0x8
  601418:	edc07a04 	fsts	s15, [r0, #16]
  60141c:	e5801008 	str	r1, [r0, #8]
  601420:	e5802000 	str	r2, [r0]
  601424:	e8bd8070 	pop	{r4, r5, r6, pc}
  601428:	00000000 	.word	0x00000000
  60142c:	0075200c 	.word	0x0075200c
  601430:	008840b0 	.word	0x008840b0
  601434:	000031bc 	.word	0x000031bc

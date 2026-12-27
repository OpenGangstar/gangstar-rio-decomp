/* _ZN14ScriptCommands21ActorSetMoveAnimation6createEP6Script
 * ScriptCommands::ActorSetMoveAnimation::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10314
 * Address: 0x00603288  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10314
 * Status: analysis listing
 */

00603288 <_ZN14ScriptCommands21ActorSetMoveAnimation6createEP6Script>:
  603288:	e59f1068 	ldr	r1, [pc, #104]	; 6032f8 <_ZN14ScriptCommands21ActorSetMoveAnimation6createEP6Script+0x70>
  60328c:	e3002a64 	movw	r2, #2660	; 0xa64
  603290:	e92d4070 	push	{r4, r5, r6, lr}
  603294:	e08f1001 	add	r1, pc, r1
  603298:	e1a05000 	mov	r5, r0
  60329c:	e3a03001 	mov	r3, #1	; 0x1
  6032a0:	e3a0001c 	mov	r0, #28	; 0x1c
  6032a4:	e59f4050 	ldr	r4, [pc, #80]	; 6032fc <_ZN14ScriptCommands21ActorSetMoveAnimation6createEP6Script+0x74>
  6032a8:	ebf623ff 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6032ac:	e59f104c 	ldr	r1, [pc, #76]	; 603300 <_ZN14ScriptCommands21ActorSetMoveAnimation6createEP6Script+0x78>
  6032b0:	e59f204c 	ldr	r2, [pc, #76]	; 603304 <_ZN14ScriptCommands21ActorSetMoveAnimation6createEP6Script+0x7c>
  6032b4:	e08f4004 	add	r4, pc, r4
  6032b8:	e3a0c000 	mov	ip, #0	; 0x0
  6032bc:	eddf7a0c 	flds	s15, [pc, #48]
  6032c0:	e7941001 	ldr	r1, [r4, r1]
  6032c4:	e7942002 	ldr	r2, [r4, r2]
  6032c8:	e281100c 	add	r1, r1, #12	; 0xc
  6032cc:	e5805004 	str	r5, [r0, #4]
  6032d0:	edc07a05 	fsts	s15, [r0, #20]
  6032d4:	e5801018 	str	r1, [r0, #24]
  6032d8:	e2821040 	add	r1, r2, #64	; 0x40
  6032dc:	e5c0c010 	strb	ip, [r0, #16]
  6032e0:	e2822008 	add	r2, r2, #8	; 0x8
  6032e4:	e5801008 	str	r1, [r0, #8]
  6032e8:	e5802000 	str	r2, [r0]
  6032ec:	e580c00c 	str	ip, [r0, #12]
  6032f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6032f4:	00000000 	.word	0x00000000
  6032f8:	00750150 	.word	0x00750150
  6032fc:	008821f0 	.word	0x008821f0
  603300:	000041b8 	.word	0x000041b8
  603304:	00004388 	.word	0x00004388

/* _ZN14ScriptCommands15ActorGetInCover6createEP6Script
 * ScriptCommands::ActorGetInCover::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28852
 * Address: 0x0060333c  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28852
 * Status: analysis listing
 */

0060333c <_ZN14ScriptCommands15ActorGetInCover6createEP6Script>:
  60333c:	e59f105c 	ldr	r1, [pc, #92]	; 6033a0 <_ZN14ScriptCommands15ActorGetInCover6createEP6Script+0x64>
  603340:	e3002a6e 	movw	r2, #2670	; 0xa6e
  603344:	e92d4070 	push	{r4, r5, r6, lr}
  603348:	e08f1001 	add	r1, pc, r1
  60334c:	e1a05000 	mov	r5, r0
  603350:	e3a03001 	mov	r3, #1	; 0x1
  603354:	e3a00018 	mov	r0, #24	; 0x18
  603358:	e59f4044 	ldr	r4, [pc, #68]	; 6033a4 <_ZN14ScriptCommands15ActorGetInCover6createEP6Script+0x68>
  60335c:	ebf623d2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  603360:	e59f1040 	ldr	r1, [pc, #64]	; 6033a8 <_ZN14ScriptCommands15ActorGetInCover6createEP6Script+0x6c>
  603364:	e59f2040 	ldr	r2, [pc, #64]	; 6033ac <_ZN14ScriptCommands15ActorGetInCover6createEP6Script+0x70>
  603368:	e08f4004 	add	r4, pc, r4
  60336c:	e3a0c000 	mov	ip, #0	; 0x0
  603370:	e7941001 	ldr	r1, [r4, r1]
  603374:	e7942002 	ldr	r2, [r4, r2]
  603378:	e281100c 	add	r1, r1, #12	; 0xc
  60337c:	e5805004 	str	r5, [r0, #4]
  603380:	e5801014 	str	r1, [r0, #20]
  603384:	e2821040 	add	r1, r2, #64	; 0x40
  603388:	e5c0c010 	strb	ip, [r0, #16]
  60338c:	e2822008 	add	r2, r2, #8	; 0x8
  603390:	e5801008 	str	r1, [r0, #8]
  603394:	e5802000 	str	r2, [r0]
  603398:	e580c00c 	str	ip, [r0, #12]
  60339c:	e8bd8070 	pop	{r4, r5, r6, pc}
  6033a0:	0075009c 	.word	0x0075009c
  6033a4:	0088213c 	.word	0x0088213c
  6033a8:	000041b8 	.word	0x000041b8
  6033ac:	000040e4 	.word	0x000040e4

/* _ZN14ScriptCommands14ActorMeleeKick6createEP6Script
 * ScriptCommands::ActorMeleeKick::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16336
 * Address: 0x006003c8  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16336
 * Status: analysis listing
 */

006003c8 <_ZN14ScriptCommands14ActorMeleeKick6createEP6Script>:
  6003c8:	e59f1058 	ldr	r1, [pc, #88]	; 600428 <_ZN14ScriptCommands14ActorMeleeKick6createEP6Script+0x60>
  6003cc:	e3002733 	movw	r2, #1843	; 0x733
  6003d0:	e92d4070 	push	{r4, r5, r6, lr}
  6003d4:	e08f1001 	add	r1, pc, r1
  6003d8:	e1a05000 	mov	r5, r0
  6003dc:	e3a03001 	mov	r3, #1	; 0x1
  6003e0:	e3a00014 	mov	r0, #20	; 0x14
  6003e4:	e59f4040 	ldr	r4, [pc, #64]	; 60042c <_ZN14ScriptCommands14ActorMeleeKick6createEP6Script+0x64>
  6003e8:	ebf62faf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6003ec:	e59f103c 	ldr	r1, [pc, #60]	; 600430 <_ZN14ScriptCommands14ActorMeleeKick6createEP6Script+0x68>
  6003f0:	e59f203c 	ldr	r2, [pc, #60]	; 600434 <_ZN14ScriptCommands14ActorMeleeKick6createEP6Script+0x6c>
  6003f4:	e08f4004 	add	r4, pc, r4
  6003f8:	e3a0c000 	mov	ip, #0	; 0x0
  6003fc:	e7941001 	ldr	r1, [r4, r1]
  600400:	e7942002 	ldr	r2, [r4, r2]
  600404:	e281100c 	add	r1, r1, #12	; 0xc
  600408:	e5805004 	str	r5, [r0, #4]
  60040c:	e5801010 	str	r1, [r0, #16]
  600410:	e2821040 	add	r1, r2, #64	; 0x40
  600414:	e580c00c 	str	ip, [r0, #12]
  600418:	e2822008 	add	r2, r2, #8	; 0x8
  60041c:	e5801008 	str	r1, [r0, #8]
  600420:	e5802000 	str	r2, [r0]
  600424:	e8bd8070 	pop	{r4, r5, r6, pc}
  600428:	00753010 	.word	0x00753010
  60042c:	008850b0 	.word	0x008850b0
  600430:	000041b8 	.word	0x000041b8
  600434:	00002f24 	.word	0x00002f24

/* _ZN14ScriptCommands13ActorMeleeHit6createEP6Script
 * ScriptCommands::ActorMeleeHit::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23072
 * Address: 0x00600330  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23072
 * Status: analysis listing
 */

00600330 <_ZN14ScriptCommands13ActorMeleeHit6createEP6Script>:
  600330:	e59f1058 	ldr	r1, [pc, #88]	; 600390 <_ZN14ScriptCommands13ActorMeleeHit6createEP6Script+0x60>
  600334:	e3002729 	movw	r2, #1833	; 0x729
  600338:	e92d4070 	push	{r4, r5, r6, lr}
  60033c:	e08f1001 	add	r1, pc, r1
  600340:	e1a05000 	mov	r5, r0
  600344:	e3a03001 	mov	r3, #1	; 0x1
  600348:	e3a00014 	mov	r0, #20	; 0x14
  60034c:	e59f4040 	ldr	r4, [pc, #64]	; 600394 <_ZN14ScriptCommands13ActorMeleeHit6createEP6Script+0x64>
  600350:	ebf62fd5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  600354:	e59f103c 	ldr	r1, [pc, #60]	; 600398 <_ZN14ScriptCommands13ActorMeleeHit6createEP6Script+0x68>
  600358:	e59f203c 	ldr	r2, [pc, #60]	; 60039c <_ZN14ScriptCommands13ActorMeleeHit6createEP6Script+0x6c>
  60035c:	e08f4004 	add	r4, pc, r4
  600360:	e3a0c000 	mov	ip, #0	; 0x0
  600364:	e7941001 	ldr	r1, [r4, r1]
  600368:	e7942002 	ldr	r2, [r4, r2]
  60036c:	e281100c 	add	r1, r1, #12	; 0xc
  600370:	e5805004 	str	r5, [r0, #4]
  600374:	e5801010 	str	r1, [r0, #16]
  600378:	e2821040 	add	r1, r2, #64	; 0x40
  60037c:	e580c00c 	str	ip, [r0, #12]
  600380:	e2822008 	add	r2, r2, #8	; 0x8
  600384:	e5801008 	str	r1, [r0, #8]
  600388:	e5802000 	str	r2, [r0]
  60038c:	e8bd8070 	pop	{r4, r5, r6, pc}
  600390:	007530a8 	.word	0x007530a8
  600394:	00885148 	.word	0x00885148
  600398:	000041b8 	.word	0x000041b8
  60039c:	000034a4 	.word	0x000034a4

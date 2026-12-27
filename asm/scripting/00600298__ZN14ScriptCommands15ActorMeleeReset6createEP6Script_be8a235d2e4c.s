/* _ZN14ScriptCommands15ActorMeleeReset6createEP6Script
 * ScriptCommands::ActorMeleeReset::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30242
 * Address: 0x00600298  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30242
 * Status: analysis listing
 */

00600298 <_ZN14ScriptCommands15ActorMeleeReset6createEP6Script>:
  600298:	e59f1058 	ldr	r1, [pc, #88]	; 6002f8 <_ZN14ScriptCommands15ActorMeleeReset6createEP6Script+0x60>
  60029c:	e300271f 	movw	r2, #1823	; 0x71f
  6002a0:	e92d4070 	push	{r4, r5, r6, lr}
  6002a4:	e08f1001 	add	r1, pc, r1
  6002a8:	e1a05000 	mov	r5, r0
  6002ac:	e3a03001 	mov	r3, #1	; 0x1
  6002b0:	e3a00014 	mov	r0, #20	; 0x14
  6002b4:	e59f4040 	ldr	r4, [pc, #64]	; 6002fc <_ZN14ScriptCommands15ActorMeleeReset6createEP6Script+0x64>
  6002b8:	ebf62ffb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6002bc:	e59f103c 	ldr	r1, [pc, #60]	; 600300 <_ZN14ScriptCommands15ActorMeleeReset6createEP6Script+0x68>
  6002c0:	e59f203c 	ldr	r2, [pc, #60]	; 600304 <_ZN14ScriptCommands15ActorMeleeReset6createEP6Script+0x6c>
  6002c4:	e08f4004 	add	r4, pc, r4
  6002c8:	e3a0c000 	mov	ip, #0	; 0x0
  6002cc:	e7941001 	ldr	r1, [r4, r1]
  6002d0:	e7942002 	ldr	r2, [r4, r2]
  6002d4:	e281100c 	add	r1, r1, #12	; 0xc
  6002d8:	e5805004 	str	r5, [r0, #4]
  6002dc:	e5801010 	str	r1, [r0, #16]
  6002e0:	e2821040 	add	r1, r2, #64	; 0x40
  6002e4:	e580c00c 	str	ip, [r0, #12]
  6002e8:	e2822008 	add	r2, r2, #8	; 0x8
  6002ec:	e5801008 	str	r1, [r0, #8]
  6002f0:	e5802000 	str	r2, [r0]
  6002f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6002f8:	00753140 	.word	0x00753140
  6002fc:	008851e0 	.word	0x008851e0
  600300:	000041b8 	.word	0x000041b8
  600304:	00000774 	.word	0x00000774

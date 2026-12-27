/* _ZN14ScriptCommands9ActorSail6createEP6Script
 * ScriptCommands::ActorSail::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26116
 * Address: 0x005fd4c0  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26116
 * Status: analysis listing
 */

005fd4c0 <_ZN14ScriptCommands9ActorSail6createEP6Script>:
  5fd4c0:	e59f1058 	ldr	r1, [pc, #88]	; 5fd520 <_ZN14ScriptCommands9ActorSail6createEP6Script+0x60>
  5fd4c4:	e3002456 	movw	r2, #1110	; 0x456
  5fd4c8:	e92d4070 	push	{r4, r5, r6, lr}
  5fd4cc:	e08f1001 	add	r1, pc, r1
  5fd4d0:	e1a05000 	mov	r5, r0
  5fd4d4:	e3a03001 	mov	r3, #1	; 0x1
  5fd4d8:	e3a00014 	mov	r0, #20	; 0x14
  5fd4dc:	e59f4040 	ldr	r4, [pc, #64]	; 5fd524 <_ZN14ScriptCommands9ActorSail6createEP6Script+0x64>
  5fd4e0:	ebf63b71 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fd4e4:	e59f103c 	ldr	r1, [pc, #60]	; 5fd528 <_ZN14ScriptCommands9ActorSail6createEP6Script+0x68>
  5fd4e8:	e59f203c 	ldr	r2, [pc, #60]	; 5fd52c <_ZN14ScriptCommands9ActorSail6createEP6Script+0x6c>
  5fd4ec:	e08f4004 	add	r4, pc, r4
  5fd4f0:	e3a0c000 	mov	ip, #0	; 0x0
  5fd4f4:	e7941001 	ldr	r1, [r4, r1]
  5fd4f8:	e7942002 	ldr	r2, [r4, r2]
  5fd4fc:	e281100c 	add	r1, r1, #12	; 0xc
  5fd500:	e5805004 	str	r5, [r0, #4]
  5fd504:	e5801010 	str	r1, [r0, #16]
  5fd508:	e2821040 	add	r1, r2, #64	; 0x40
  5fd50c:	e580c00c 	str	ip, [r0, #12]
  5fd510:	e2822008 	add	r2, r2, #8	; 0x8
  5fd514:	e5801008 	str	r1, [r0, #8]
  5fd518:	e5802000 	str	r2, [r0]
  5fd51c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fd520:	00755f18 	.word	0x00755f18
  5fd524:	00887fb8 	.word	0x00887fb8
  5fd528:	000041b8 	.word	0x000041b8
  5fd52c:	00001dd8 	.word	0x00001dd8

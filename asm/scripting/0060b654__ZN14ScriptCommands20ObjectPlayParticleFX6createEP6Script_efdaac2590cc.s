/* _ZN14ScriptCommands20ObjectPlayParticleFX6createEP6Script
 * ScriptCommands::ObjectPlayParticleFX::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18366
 * Address: 0x0060b654  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18366
 * Status: analysis listing
 */

0060b654 <_ZN14ScriptCommands20ObjectPlayParticleFX6createEP6Script>:
  60b654:	e59f105c 	ldr	r1, [pc, #92]	; 60b6b8 <_ZN14ScriptCommands20ObjectPlayParticleFX6createEP6Script+0x64>
  60b658:	e30123e8 	movw	r2, #5096	; 0x13e8
  60b65c:	e92d4070 	push	{r4, r5, r6, lr}
  60b660:	e08f1001 	add	r1, pc, r1
  60b664:	e1a05000 	mov	r5, r0
  60b668:	e3a03001 	mov	r3, #1	; 0x1
  60b66c:	e3a00018 	mov	r0, #24	; 0x18
  60b670:	e59f4044 	ldr	r4, [pc, #68]	; 60b6bc <_ZN14ScriptCommands20ObjectPlayParticleFX6createEP6Script+0x68>
  60b674:	ebf6030c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60b678:	e59f1040 	ldr	r1, [pc, #64]	; 60b6c0 <_ZN14ScriptCommands20ObjectPlayParticleFX6createEP6Script+0x6c>
  60b67c:	e59f2040 	ldr	r2, [pc, #64]	; 60b6c4 <_ZN14ScriptCommands20ObjectPlayParticleFX6createEP6Script+0x70>
  60b680:	e08f4004 	add	r4, pc, r4
  60b684:	e3a0c000 	mov	ip, #0	; 0x0
  60b688:	e7941001 	ldr	r1, [r4, r1]
  60b68c:	e7942002 	ldr	r2, [r4, r2]
  60b690:	e281100c 	add	r1, r1, #12	; 0xc
  60b694:	e5805004 	str	r5, [r0, #4]
  60b698:	e5801014 	str	r1, [r0, #20]
  60b69c:	e2821040 	add	r1, r2, #64	; 0x40
  60b6a0:	e580c010 	str	ip, [r0, #16]
  60b6a4:	e2822008 	add	r2, r2, #8	; 0x8
  60b6a8:	e5801008 	str	r1, [r0, #8]
  60b6ac:	e5802000 	str	r2, [r0]
  60b6b0:	e580c00c 	str	ip, [r0, #12]
  60b6b4:	e8bd8070 	pop	{r4, r5, r6, pc}
  60b6b8:	00747d84 	.word	0x00747d84
  60b6bc:	00879e24 	.word	0x00879e24
  60b6c0:	000041b8 	.word	0x000041b8
  60b6c4:	00003e3c 	.word	0x00003e3c

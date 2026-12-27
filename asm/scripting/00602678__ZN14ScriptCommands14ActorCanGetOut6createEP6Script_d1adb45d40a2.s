/* _ZN14ScriptCommands14ActorCanGetOut6createEP6Script
 * ScriptCommands::ActorCanGetOut::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34724
 * Address: 0x00602678  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34724
 * Status: analysis listing
 */

00602678 <_ZN14ScriptCommands14ActorCanGetOut6createEP6Script>:
  602678:	e59f105c 	ldr	r1, [pc, #92]	; 6026dc <_ZN14ScriptCommands14ActorCanGetOut6createEP6Script+0x64>
  60267c:	e3002973 	movw	r2, #2419	; 0x973
  602680:	e92d4070 	push	{r4, r5, r6, lr}
  602684:	e08f1001 	add	r1, pc, r1
  602688:	e1a05000 	mov	r5, r0
  60268c:	e3a03001 	mov	r3, #1	; 0x1
  602690:	e3a00018 	mov	r0, #24	; 0x18
  602694:	e59f4044 	ldr	r4, [pc, #68]	; 6026e0 <_ZN14ScriptCommands14ActorCanGetOut6createEP6Script+0x68>
  602698:	ebf62703 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60269c:	e59f1040 	ldr	r1, [pc, #64]	; 6026e4 <_ZN14ScriptCommands14ActorCanGetOut6createEP6Script+0x6c>
  6026a0:	e59f2040 	ldr	r2, [pc, #64]	; 6026e8 <_ZN14ScriptCommands14ActorCanGetOut6createEP6Script+0x70>
  6026a4:	e08f4004 	add	r4, pc, r4
  6026a8:	e3a0c000 	mov	ip, #0	; 0x0
  6026ac:	e7941001 	ldr	r1, [r4, r1]
  6026b0:	e7942002 	ldr	r2, [r4, r2]
  6026b4:	e281100c 	add	r1, r1, #12	; 0xc
  6026b8:	e5805004 	str	r5, [r0, #4]
  6026bc:	e5801014 	str	r1, [r0, #20]
  6026c0:	e2821040 	add	r1, r2, #64	; 0x40
  6026c4:	e5c0c010 	strb	ip, [r0, #16]
  6026c8:	e2822008 	add	r2, r2, #8	; 0x8
  6026cc:	e5801008 	str	r1, [r0, #8]
  6026d0:	e5802000 	str	r2, [r0]
  6026d4:	e580c00c 	str	ip, [r0, #12]
  6026d8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6026dc:	00750d60 	.word	0x00750d60
  6026e0:	00882e00 	.word	0x00882e00
  6026e4:	000041b8 	.word	0x000041b8
  6026e8:	00002e4c 	.word	0x00002e4c

/* _ZN14ScriptCommands15ActorFaceTarget6createEP6Script
 * ScriptCommands::ActorFaceTarget::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20935
 * Address: 0x00601480  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20935
 * Status: analysis listing
 */

00601480 <_ZN14ScriptCommands15ActorFaceTarget6createEP6Script>:
  601480:	e59f105c 	ldr	r1, [pc, #92]	; 6014e4 <_ZN14ScriptCommands15ActorFaceTarget6createEP6Script+0x64>
  601484:	e300283d 	movw	r2, #2109	; 0x83d
  601488:	e92d4070 	push	{r4, r5, r6, lr}
  60148c:	e08f1001 	add	r1, pc, r1
  601490:	e1a05000 	mov	r5, r0
  601494:	e3a03001 	mov	r3, #1	; 0x1
  601498:	e3a00018 	mov	r0, #24	; 0x18
  60149c:	e59f4044 	ldr	r4, [pc, #68]	; 6014e8 <_ZN14ScriptCommands15ActorFaceTarget6createEP6Script+0x68>
  6014a0:	ebf62b81 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6014a4:	e59f1040 	ldr	r1, [pc, #64]	; 6014ec <_ZN14ScriptCommands15ActorFaceTarget6createEP6Script+0x6c>
  6014a8:	e59f2040 	ldr	r2, [pc, #64]	; 6014f0 <_ZN14ScriptCommands15ActorFaceTarget6createEP6Script+0x70>
  6014ac:	e08f4004 	add	r4, pc, r4
  6014b0:	e3a0c000 	mov	ip, #0	; 0x0
  6014b4:	e7941001 	ldr	r1, [r4, r1]
  6014b8:	e7942002 	ldr	r2, [r4, r2]
  6014bc:	e281100c 	add	r1, r1, #12	; 0xc
  6014c0:	e5805004 	str	r5, [r0, #4]
  6014c4:	e5801014 	str	r1, [r0, #20]
  6014c8:	e2821040 	add	r1, r2, #64	; 0x40
  6014cc:	e5c0c010 	strb	ip, [r0, #16]
  6014d0:	e2822008 	add	r2, r2, #8	; 0x8
  6014d4:	e5801008 	str	r1, [r0, #8]
  6014d8:	e5802000 	str	r2, [r0]
  6014dc:	e580c00c 	str	ip, [r0, #12]
  6014e0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6014e4:	00751f58 	.word	0x00751f58
  6014e8:	00883ff8 	.word	0x00883ff8
  6014ec:	000041b8 	.word	0x000041b8
  6014f0:	00004a68 	.word	0x00004a68

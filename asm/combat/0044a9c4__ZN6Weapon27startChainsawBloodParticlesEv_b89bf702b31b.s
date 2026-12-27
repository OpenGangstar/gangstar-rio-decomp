/* _ZN6Weapon27startChainsawBloodParticlesEv
 * Weapon::startChainsawBloodParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28483
 * Address: 0x0044a9c4  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28483
 * Status: analysis listing
 */

0044a9c4 <_ZN6Weapon27startChainsawBloodParticlesEv>:
  44a9c4:	e92d4010 	push	{r4, lr}
  44a9c8:	e5903178 	ldr	r3, [r0, #376]
  44a9cc:	e1a04000 	mov	r4, r0
  44a9d0:	e3530000 	cmp	r3, #0	; 0x0
  44a9d4:	0a000023 	beq	44aa68 <_ZN6Weapon27startChainsawBloodParticlesEv+0xa4>
  44a9d8:	e1a00003 	mov	r0, r3
  44a9dc:	e3a01001 	mov	r1, #1	; 0x1
  44a9e0:	e5933000 	ldr	r3, [r3]
  44a9e4:	e1a0e00f 	mov	lr, pc
  44a9e8:	e593f054 	ldr	pc, [r3, #84]
  44a9ec:	e5940178 	ldr	r0, [r4, #376]
  44a9f0:	e3500000 	cmp	r0, #0	; 0x0
  44a9f4:	0a000025 	beq	44aa90 <_ZN6Weapon27startChainsawBloodParticlesEv+0xcc>
  44a9f8:	eb093723 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  44a9fc:	e5904000 	ldr	r4, [r0]
  44aa00:	e5943008 	ldr	r3, [r4, #8]
  44aa04:	e3530000 	cmp	r3, #0	; 0x0
  44aa08:	0a00002e 	beq	44aac8 <_ZN6Weapon27startChainsawBloodParticlesEv+0x104>
  44aa0c:	e1a00003 	mov	r0, r3
  44aa10:	e5933000 	ldr	r3, [r3]
  44aa14:	e1a0e00f 	mov	lr, pc
  44aa18:	e593f044 	ldr	pc, [r3, #68]
  44aa1c:	e5904000 	ldr	r4, [r0]
  44aa20:	e3540000 	cmp	r4, #0	; 0x0
  44aa24:	08bd8010 	popeq	{r4, pc}
  44aa28:	e1a00004 	mov	r0, r4
  44aa2c:	e5941010 	ldr	r1, [r4, #16]
  44aa30:	e5943000 	ldr	r3, [r4]
  44aa34:	e1a0e00f 	mov	lr, pc
  44aa38:	e593f010 	ldr	pc, [r3, #16]
  44aa3c:	e1a00004 	mov	r0, r4
  44aa40:	e5943000 	ldr	r3, [r4]
  44aa44:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  44aa48:	e1a0e00f 	mov	lr, pc
  44aa4c:	e593f04c 	ldr	pc, [r3, #76]
  44aa50:	e1a00004 	mov	r0, r4
  44aa54:	e5943000 	ldr	r3, [r4]
  44aa58:	e3a01001 	mov	r1, #1	; 0x1
  44aa5c:	e1a0e00f 	mov	lr, pc
  44aa60:	e593f044 	ldr	pc, [r3, #68]
  44aa64:	e8bd8010 	pop	{r4, pc}
  44aa68:	e59f0080 	ldr	r0, [pc, #128]	; 44aaf0 <_ZN6Weapon27startChainsawBloodParticlesEv+0x12c>
  44aa6c:	e3a010a6 	mov	r1, #166	; 0xa6
  44aa70:	e59f207c 	ldr	r2, [pc, #124]	; 44aaf4 <_ZN6Weapon27startChainsawBloodParticlesEv+0x130>
  44aa74:	e59f307c 	ldr	r3, [pc, #124]	; 44aaf8 <_ZN6Weapon27startChainsawBloodParticlesEv+0x134>
  44aa78:	e08f0000 	add	r0, pc, r0
  44aa7c:	e08f2002 	add	r2, pc, r2
  44aa80:	e08f3003 	add	r3, pc, r3
  44aa84:	ebfc9a3d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44aa88:	e5943178 	ldr	r3, [r4, #376]
  44aa8c:	eaffffd1 	b	44a9d8 <_ZN6Weapon27startChainsawBloodParticlesEv+0x14>
  44aa90:	e59f0064 	ldr	r0, [pc, #100]	; 44aafc <_ZN6Weapon27startChainsawBloodParticlesEv+0x138>
  44aa94:	e3a010a6 	mov	r1, #166	; 0xa6
  44aa98:	e59f2060 	ldr	r2, [pc, #96]	; 44ab00 <_ZN6Weapon27startChainsawBloodParticlesEv+0x13c>
  44aa9c:	e59f3060 	ldr	r3, [pc, #96]	; 44ab04 <_ZN6Weapon27startChainsawBloodParticlesEv+0x140>
  44aaa0:	e08f0000 	add	r0, pc, r0
  44aaa4:	e08f2002 	add	r2, pc, r2
  44aaa8:	e08f3003 	add	r3, pc, r3
  44aaac:	ebfc9a33 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44aab0:	e5940178 	ldr	r0, [r4, #376]
  44aab4:	eb0936f4 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  44aab8:	e5904000 	ldr	r4, [r0]
  44aabc:	e5943008 	ldr	r3, [r4, #8]
  44aac0:	e3530000 	cmp	r3, #0	; 0x0
  44aac4:	1affffd0 	bne	44aa0c <_ZN6Weapon27startChainsawBloodParticlesEv+0x48>
  44aac8:	e59f0038 	ldr	r0, [pc, #56]	; 44ab08 <_ZN6Weapon27startChainsawBloodParticlesEv+0x144>
  44aacc:	e3a010a6 	mov	r1, #166	; 0xa6
  44aad0:	e59f2034 	ldr	r2, [pc, #52]	; 44ab0c <_ZN6Weapon27startChainsawBloodParticlesEv+0x148>
  44aad4:	e59f3034 	ldr	r3, [pc, #52]	; 44ab10 <_ZN6Weapon27startChainsawBloodParticlesEv+0x14c>
  44aad8:	e08f0000 	add	r0, pc, r0
  44aadc:	e08f2002 	add	r2, pc, r2
  44aae0:	e08f3003 	add	r3, pc, r3
  44aae4:	ebfc9a25 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44aae8:	e5943008 	ldr	r3, [r4, #8]
  44aaec:	eaffffc6 	b	44aa0c <_ZN6Weapon27startChainsawBloodParticlesEv+0x48>
  44aaf0:	008df31c 	.word	0x008df31c
  44aaf4:	008ec4f4 	.word	0x008ec4f4
  44aaf8:	008df350 	.word	0x008df350
  44aafc:	008df2f4 	.word	0x008df2f4
  44ab00:	008ec4cc 	.word	0x008ec4cc
  44ab04:	008df328 	.word	0x008df328
  44ab08:	008df2bc 	.word	0x008df2bc
  44ab0c:	008ec504 	.word	0x008ec504
  44ab10:	008df2f0 	.word	0x008df2f0

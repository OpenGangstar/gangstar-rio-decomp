/* _ZN6Weapon27startChainsawSmokeParticlesEv
 * Weapon::startChainsawSmokeParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27012
 * Address: 0x0044ac10  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27012
 * Status: analysis listing
 */

0044ac10 <_ZN6Weapon27startChainsawSmokeParticlesEv>:
  44ac10:	e92d4010 	push	{r4, lr}
  44ac14:	e590317c 	ldr	r3, [r0, #380]
  44ac18:	e1a04000 	mov	r4, r0
  44ac1c:	e3530000 	cmp	r3, #0	; 0x0
  44ac20:	0a000023 	beq	44acb4 <_ZN6Weapon27startChainsawSmokeParticlesEv+0xa4>
  44ac24:	e1a00003 	mov	r0, r3
  44ac28:	e3a01001 	mov	r1, #1	; 0x1
  44ac2c:	e5933000 	ldr	r3, [r3]
  44ac30:	e1a0e00f 	mov	lr, pc
  44ac34:	e593f054 	ldr	pc, [r3, #84]
  44ac38:	e594017c 	ldr	r0, [r4, #380]
  44ac3c:	e3500000 	cmp	r0, #0	; 0x0
  44ac40:	0a000025 	beq	44acdc <_ZN6Weapon27startChainsawSmokeParticlesEv+0xcc>
  44ac44:	eb093690 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  44ac48:	e5904000 	ldr	r4, [r0]
  44ac4c:	e5943008 	ldr	r3, [r4, #8]
  44ac50:	e3530000 	cmp	r3, #0	; 0x0
  44ac54:	0a00002e 	beq	44ad14 <_ZN6Weapon27startChainsawSmokeParticlesEv+0x104>
  44ac58:	e1a00003 	mov	r0, r3
  44ac5c:	e5933000 	ldr	r3, [r3]
  44ac60:	e1a0e00f 	mov	lr, pc
  44ac64:	e593f044 	ldr	pc, [r3, #68]
  44ac68:	e5904000 	ldr	r4, [r0]
  44ac6c:	e3540000 	cmp	r4, #0	; 0x0
  44ac70:	08bd8010 	popeq	{r4, pc}
  44ac74:	e1a00004 	mov	r0, r4
  44ac78:	e5941010 	ldr	r1, [r4, #16]
  44ac7c:	e5943000 	ldr	r3, [r4]
  44ac80:	e1a0e00f 	mov	lr, pc
  44ac84:	e593f010 	ldr	pc, [r3, #16]
  44ac88:	e1a00004 	mov	r0, r4
  44ac8c:	e5943000 	ldr	r3, [r4]
  44ac90:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  44ac94:	e1a0e00f 	mov	lr, pc
  44ac98:	e593f04c 	ldr	pc, [r3, #76]
  44ac9c:	e1a00004 	mov	r0, r4
  44aca0:	e5943000 	ldr	r3, [r4]
  44aca4:	e3a01001 	mov	r1, #1	; 0x1
  44aca8:	e1a0e00f 	mov	lr, pc
  44acac:	e593f044 	ldr	pc, [r3, #68]
  44acb0:	e8bd8010 	pop	{r4, pc}
  44acb4:	e59f0080 	ldr	r0, [pc, #128]	; 44ad3c <_ZN6Weapon27startChainsawSmokeParticlesEv+0x12c>
  44acb8:	e3a010a6 	mov	r1, #166	; 0xa6
  44acbc:	e59f207c 	ldr	r2, [pc, #124]	; 44ad40 <_ZN6Weapon27startChainsawSmokeParticlesEv+0x130>
  44acc0:	e59f307c 	ldr	r3, [pc, #124]	; 44ad44 <_ZN6Weapon27startChainsawSmokeParticlesEv+0x134>
  44acc4:	e08f0000 	add	r0, pc, r0
  44acc8:	e08f2002 	add	r2, pc, r2
  44accc:	e08f3003 	add	r3, pc, r3
  44acd0:	ebfc99aa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44acd4:	e594317c 	ldr	r3, [r4, #380]
  44acd8:	eaffffd1 	b	44ac24 <_ZN6Weapon27startChainsawSmokeParticlesEv+0x14>
  44acdc:	e59f0064 	ldr	r0, [pc, #100]	; 44ad48 <_ZN6Weapon27startChainsawSmokeParticlesEv+0x138>
  44ace0:	e3a010a6 	mov	r1, #166	; 0xa6
  44ace4:	e59f2060 	ldr	r2, [pc, #96]	; 44ad4c <_ZN6Weapon27startChainsawSmokeParticlesEv+0x13c>
  44ace8:	e59f3060 	ldr	r3, [pc, #96]	; 44ad50 <_ZN6Weapon27startChainsawSmokeParticlesEv+0x140>
  44acec:	e08f0000 	add	r0, pc, r0
  44acf0:	e08f2002 	add	r2, pc, r2
  44acf4:	e08f3003 	add	r3, pc, r3
  44acf8:	ebfc99a0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44acfc:	e594017c 	ldr	r0, [r4, #380]
  44ad00:	eb093661 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  44ad04:	e5904000 	ldr	r4, [r0]
  44ad08:	e5943008 	ldr	r3, [r4, #8]
  44ad0c:	e3530000 	cmp	r3, #0	; 0x0
  44ad10:	1affffd0 	bne	44ac58 <_ZN6Weapon27startChainsawSmokeParticlesEv+0x48>
  44ad14:	e59f0038 	ldr	r0, [pc, #56]	; 44ad54 <_ZN6Weapon27startChainsawSmokeParticlesEv+0x144>
  44ad18:	e3a010a6 	mov	r1, #166	; 0xa6
  44ad1c:	e59f2034 	ldr	r2, [pc, #52]	; 44ad58 <_ZN6Weapon27startChainsawSmokeParticlesEv+0x148>
  44ad20:	e59f3034 	ldr	r3, [pc, #52]	; 44ad5c <_ZN6Weapon27startChainsawSmokeParticlesEv+0x14c>
  44ad24:	e08f0000 	add	r0, pc, r0
  44ad28:	e08f2002 	add	r2, pc, r2
  44ad2c:	e08f3003 	add	r3, pc, r3
  44ad30:	ebfc9992 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44ad34:	e5943008 	ldr	r3, [r4, #8]
  44ad38:	eaffffc6 	b	44ac58 <_ZN6Weapon27startChainsawSmokeParticlesEv+0x48>
  44ad3c:	008df0d0 	.word	0x008df0d0
  44ad40:	008ec2a8 	.word	0x008ec2a8
  44ad44:	008df104 	.word	0x008df104
  44ad48:	008df0a8 	.word	0x008df0a8
  44ad4c:	008ec280 	.word	0x008ec280
  44ad50:	008df0dc 	.word	0x008df0dc
  44ad54:	008df070 	.word	0x008df070
  44ad58:	008ec2b8 	.word	0x008ec2b8
  44ad5c:	008df0a4 	.word	0x008df0a4

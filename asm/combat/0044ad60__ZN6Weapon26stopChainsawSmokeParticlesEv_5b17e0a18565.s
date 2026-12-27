/* _ZN6Weapon26stopChainsawSmokeParticlesEv
 * Weapon::stopChainsawSmokeParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12141
 * Address: 0x0044ad60  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12141
 * Status: analysis listing
 */

0044ad60 <_ZN6Weapon26stopChainsawSmokeParticlesEv>:
  44ad60:	e92d4010 	push	{r4, lr}
  44ad64:	e1a04000 	mov	r4, r0
  44ad68:	e590017c 	ldr	r0, [r0, #380]
  44ad6c:	e3500000 	cmp	r0, #0	; 0x0
  44ad70:	0a00001b 	beq	44ade4 <_ZN6Weapon26stopChainsawSmokeParticlesEv+0x84>
  44ad74:	eb093644 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  44ad78:	e5904000 	ldr	r4, [r0]
  44ad7c:	e5943008 	ldr	r3, [r4, #8]
  44ad80:	e3530000 	cmp	r3, #0	; 0x0
  44ad84:	0a000024 	beq	44ae1c <_ZN6Weapon26stopChainsawSmokeParticlesEv+0xbc>
  44ad88:	e1a00003 	mov	r0, r3
  44ad8c:	e5933000 	ldr	r3, [r3]
  44ad90:	e1a0e00f 	mov	lr, pc
  44ad94:	e593f044 	ldr	pc, [r3, #68]
  44ad98:	e5904000 	ldr	r4, [r0]
  44ad9c:	e3540000 	cmp	r4, #0	; 0x0
  44ada0:	08bd8010 	popeq	{r4, pc}
  44ada4:	e1a00004 	mov	r0, r4
  44ada8:	e5941014 	ldr	r1, [r4, #20]
  44adac:	e5943000 	ldr	r3, [r4]
  44adb0:	e1a0e00f 	mov	lr, pc
  44adb4:	e593f010 	ldr	pc, [r3, #16]
  44adb8:	e1a00004 	mov	r0, r4
  44adbc:	e5943000 	ldr	r3, [r4]
  44adc0:	e3a01000 	mov	r1, #0	; 0x0
  44adc4:	e1a0e00f 	mov	lr, pc
  44adc8:	e593f04c 	ldr	pc, [r3, #76]
  44adcc:	e1a00004 	mov	r0, r4
  44add0:	e5943000 	ldr	r3, [r4]
  44add4:	e3a01000 	mov	r1, #0	; 0x0
  44add8:	e1a0e00f 	mov	lr, pc
  44addc:	e593f044 	ldr	pc, [r3, #68]
  44ade0:	e8bd8010 	pop	{r4, pc}
  44ade4:	e59f0058 	ldr	r0, [pc, #88]	; 44ae44 <_ZN6Weapon26stopChainsawSmokeParticlesEv+0xe4>
  44ade8:	e3a010a6 	mov	r1, #166	; 0xa6
  44adec:	e59f2054 	ldr	r2, [pc, #84]	; 44ae48 <_ZN6Weapon26stopChainsawSmokeParticlesEv+0xe8>
  44adf0:	e59f3054 	ldr	r3, [pc, #84]	; 44ae4c <_ZN6Weapon26stopChainsawSmokeParticlesEv+0xec>
  44adf4:	e08f0000 	add	r0, pc, r0
  44adf8:	e08f2002 	add	r2, pc, r2
  44adfc:	e08f3003 	add	r3, pc, r3
  44ae00:	ebfc995e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44ae04:	e594017c 	ldr	r0, [r4, #380]
  44ae08:	eb09361f 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  44ae0c:	e5904000 	ldr	r4, [r0]
  44ae10:	e5943008 	ldr	r3, [r4, #8]
  44ae14:	e3530000 	cmp	r3, #0	; 0x0
  44ae18:	1affffda 	bne	44ad88 <_ZN6Weapon26stopChainsawSmokeParticlesEv+0x28>
  44ae1c:	e59f002c 	ldr	r0, [pc, #44]	; 44ae50 <_ZN6Weapon26stopChainsawSmokeParticlesEv+0xf0>
  44ae20:	e3a010a6 	mov	r1, #166	; 0xa6
  44ae24:	e59f2028 	ldr	r2, [pc, #40]	; 44ae54 <_ZN6Weapon26stopChainsawSmokeParticlesEv+0xf4>
  44ae28:	e59f3028 	ldr	r3, [pc, #40]	; 44ae58 <_ZN6Weapon26stopChainsawSmokeParticlesEv+0xf8>
  44ae2c:	e08f0000 	add	r0, pc, r0
  44ae30:	e08f2002 	add	r2, pc, r2
  44ae34:	e08f3003 	add	r3, pc, r3
  44ae38:	ebfc9950 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44ae3c:	e5943008 	ldr	r3, [r4, #8]
  44ae40:	eaffffd0 	b	44ad88 <_ZN6Weapon26stopChainsawSmokeParticlesEv+0x28>
  44ae44:	008defa0 	.word	0x008defa0
  44ae48:	008ec178 	.word	0x008ec178
  44ae4c:	008defd4 	.word	0x008defd4
  44ae50:	008def68 	.word	0x008def68
  44ae54:	008ec1b0 	.word	0x008ec1b0
  44ae58:	008def9c 	.word	0x008def9c

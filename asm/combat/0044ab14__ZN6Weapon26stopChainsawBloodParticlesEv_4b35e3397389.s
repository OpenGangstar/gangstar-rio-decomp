/* _ZN6Weapon26stopChainsawBloodParticlesEv
 * Weapon::stopChainsawBloodParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8105
 * Address: 0x0044ab14  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8105
 * Status: analysis listing
 */

0044ab14 <_ZN6Weapon26stopChainsawBloodParticlesEv>:
  44ab14:	e92d4010 	push	{r4, lr}
  44ab18:	e1a04000 	mov	r4, r0
  44ab1c:	e5900178 	ldr	r0, [r0, #376]
  44ab20:	e3500000 	cmp	r0, #0	; 0x0
  44ab24:	0a00001b 	beq	44ab98 <_ZN6Weapon26stopChainsawBloodParticlesEv+0x84>
  44ab28:	eb0936d7 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  44ab2c:	e5904000 	ldr	r4, [r0]
  44ab30:	e5943008 	ldr	r3, [r4, #8]
  44ab34:	e3530000 	cmp	r3, #0	; 0x0
  44ab38:	0a000024 	beq	44abd0 <_ZN6Weapon26stopChainsawBloodParticlesEv+0xbc>
  44ab3c:	e1a00003 	mov	r0, r3
  44ab40:	e5933000 	ldr	r3, [r3]
  44ab44:	e1a0e00f 	mov	lr, pc
  44ab48:	e593f044 	ldr	pc, [r3, #68]
  44ab4c:	e5904000 	ldr	r4, [r0]
  44ab50:	e3540000 	cmp	r4, #0	; 0x0
  44ab54:	08bd8010 	popeq	{r4, pc}
  44ab58:	e1a00004 	mov	r0, r4
  44ab5c:	e5941014 	ldr	r1, [r4, #20]
  44ab60:	e5943000 	ldr	r3, [r4]
  44ab64:	e1a0e00f 	mov	lr, pc
  44ab68:	e593f010 	ldr	pc, [r3, #16]
  44ab6c:	e1a00004 	mov	r0, r4
  44ab70:	e5943000 	ldr	r3, [r4]
  44ab74:	e3a01000 	mov	r1, #0	; 0x0
  44ab78:	e1a0e00f 	mov	lr, pc
  44ab7c:	e593f04c 	ldr	pc, [r3, #76]
  44ab80:	e1a00004 	mov	r0, r4
  44ab84:	e5943000 	ldr	r3, [r4]
  44ab88:	e3a01000 	mov	r1, #0	; 0x0
  44ab8c:	e1a0e00f 	mov	lr, pc
  44ab90:	e593f044 	ldr	pc, [r3, #68]
  44ab94:	e8bd8010 	pop	{r4, pc}
  44ab98:	e59f0058 	ldr	r0, [pc, #88]	; 44abf8 <_ZN6Weapon26stopChainsawBloodParticlesEv+0xe4>
  44ab9c:	e3a010a6 	mov	r1, #166	; 0xa6
  44aba0:	e59f2054 	ldr	r2, [pc, #84]	; 44abfc <_ZN6Weapon26stopChainsawBloodParticlesEv+0xe8>
  44aba4:	e59f3054 	ldr	r3, [pc, #84]	; 44ac00 <_ZN6Weapon26stopChainsawBloodParticlesEv+0xec>
  44aba8:	e08f0000 	add	r0, pc, r0
  44abac:	e08f2002 	add	r2, pc, r2
  44abb0:	e08f3003 	add	r3, pc, r3
  44abb4:	ebfc99f1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44abb8:	e5940178 	ldr	r0, [r4, #376]
  44abbc:	eb0936b2 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  44abc0:	e5904000 	ldr	r4, [r0]
  44abc4:	e5943008 	ldr	r3, [r4, #8]
  44abc8:	e3530000 	cmp	r3, #0	; 0x0
  44abcc:	1affffda 	bne	44ab3c <_ZN6Weapon26stopChainsawBloodParticlesEv+0x28>
  44abd0:	e59f002c 	ldr	r0, [pc, #44]	; 44ac04 <_ZN6Weapon26stopChainsawBloodParticlesEv+0xf0>
  44abd4:	e3a010a6 	mov	r1, #166	; 0xa6
  44abd8:	e59f2028 	ldr	r2, [pc, #40]	; 44ac08 <_ZN6Weapon26stopChainsawBloodParticlesEv+0xf4>
  44abdc:	e59f3028 	ldr	r3, [pc, #40]	; 44ac0c <_ZN6Weapon26stopChainsawBloodParticlesEv+0xf8>
  44abe0:	e08f0000 	add	r0, pc, r0
  44abe4:	e08f2002 	add	r2, pc, r2
  44abe8:	e08f3003 	add	r3, pc, r3
  44abec:	ebfc99e3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44abf0:	e5943008 	ldr	r3, [r4, #8]
  44abf4:	eaffffd0 	b	44ab3c <_ZN6Weapon26stopChainsawBloodParticlesEv+0x28>
  44abf8:	008df1ec 	.word	0x008df1ec
  44abfc:	008ec3c4 	.word	0x008ec3c4
  44ac00:	008df220 	.word	0x008df220
  44ac04:	008df1b4 	.word	0x008df1b4
  44ac08:	008ec3fc 	.word	0x008ec3fc
  44ac0c:	008df1e8 	.word	0x008df1e8

/* _ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb
 * LevelObject::startParticlesFX(LevelObject::AttachedParticleSystem&, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31857
 * Address: 0x003cedb4  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 31857
 * Status: analysis listing
 */

003cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>:
  3cedb4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3cedb8:	e5903000 	ldr	r3, [r0]
  3cedbc:	e1a04000 	mov	r4, r0
  3cedc0:	e1a07001 	mov	r7, r1
  3cedc4:	e3530000 	cmp	r3, #0	; 0x0
  3cedc8:	e1a06002 	mov	r6, r2
  3cedcc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3cedd0:	e1a00003 	mov	r0, r3
  3cedd4:	e3a01001 	mov	r1, #1	; 0x1
  3cedd8:	e5933000 	ldr	r3, [r3]
  3ceddc:	e1a0e00f 	mov	lr, pc
  3cede0:	e593f054 	ldr	pc, [r3, #84]
  3cede4:	e5940000 	ldr	r0, [r4]
  3cede8:	eb0b2627 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  3cedec:	e5905000 	ldr	r5, [r0]
  3cedf0:	e5953008 	ldr	r3, [r5, #8]
  3cedf4:	e3530000 	cmp	r3, #0	; 0x0
  3cedf8:	0a000026 	beq	3cee98 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb+0xe4>
  3cedfc:	e1a00003 	mov	r0, r3
  3cee00:	e5933000 	ldr	r3, [r3]
  3cee04:	e1a0e00f 	mov	lr, pc
  3cee08:	e593f044 	ldr	pc, [r3, #68]
  3cee0c:	e5905000 	ldr	r5, [r0]
  3cee10:	e3550000 	cmp	r5, #0	; 0x0
  3cee14:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3cee18:	e1a00005 	mov	r0, r5
  3cee1c:	e5951010 	ldr	r1, [r5, #16]
  3cee20:	e5953000 	ldr	r3, [r5]
  3cee24:	e1a0e00f 	mov	lr, pc
  3cee28:	e593f010 	ldr	pc, [r3, #16]
  3cee2c:	e1a01007 	mov	r1, r7
  3cee30:	e5953000 	ldr	r3, [r5]
  3cee34:	e1a00005 	mov	r0, r5
  3cee38:	e1a0e00f 	mov	lr, pc
  3cee3c:	e593f044 	ldr	pc, [r3, #68]
  3cee40:	e3560000 	cmp	r6, #0	; 0x0
  3cee44:	1a000009 	bne	3cee70 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb+0xbc>
  3cee48:	e59f3070 	ldr	r3, [pc, #112]	; 3ceec0 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb+0x10c>
  3cee4c:	e1a00005 	mov	r0, r5
  3cee50:	e585400c 	str	r4, [r5, #12]
  3cee54:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  3cee58:	e79f3003 	ldr	r3, [pc, r3]
  3cee5c:	e5853008 	str	r3, [r5, #8]
  3cee60:	e5953000 	ldr	r3, [r5]
  3cee64:	e1a0e00f 	mov	lr, pc
  3cee68:	e593f04c 	ldr	pc, [r3, #76]
  3cee6c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3cee70:	e59f304c 	ldr	r3, [pc, #76]	; 3ceec4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb+0x110>
  3cee74:	e1a00005 	mov	r0, r5
  3cee78:	e585400c 	str	r4, [r5, #12]
  3cee7c:	e3a0143f 	mov	r1, #1056964608	; 0x3f000000
  3cee80:	e79f3003 	ldr	r3, [pc, r3]
  3cee84:	e5853008 	str	r3, [r5, #8]
  3cee88:	e5953000 	ldr	r3, [r5]
  3cee8c:	e1a0e00f 	mov	lr, pc
  3cee90:	e593f04c 	ldr	pc, [r3, #76]
  3cee94:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3cee98:	e59f0028 	ldr	r0, [pc, #40]	; 3ceec8 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb+0x114>
  3cee9c:	e3a010a6 	mov	r1, #166	; 0xa6
  3ceea0:	e59f2024 	ldr	r2, [pc, #36]	; 3ceecc <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb+0x118>
  3ceea4:	e59f3024 	ldr	r3, [pc, #36]	; 3ceed0 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb+0x11c>
  3ceea8:	e08f0000 	add	r0, pc, r0
  3ceeac:	e08f2002 	add	r2, pc, r2
  3ceeb0:	e08f3003 	add	r3, pc, r3
  3ceeb4:	ebfe8931 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ceeb8:	e5953008 	ldr	r3, [r5, #8]
  3ceebc:	eaffffce 	b	3cedfc <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb+0x48>
  3ceec0:	00ab9590 	.word	0x00ab9590
  3ceec4:	00abb10c 	.word	0x00abb10c
  3ceec8:	0095aeec 	.word	0x0095aeec
  3ceecc:	009671a0 	.word	0x009671a0
  3ceed0:	0095af20 	.word	0x0095af20

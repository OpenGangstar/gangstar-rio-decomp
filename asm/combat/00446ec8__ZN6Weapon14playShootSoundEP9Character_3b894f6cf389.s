/* _ZN6Weapon14playShootSoundEP9Character
 * Weapon::playShootSound(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23458
 * Address: 0x00446ec8  Size: 0x1a4
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23458
 * Status: analysis listing
 */

00446ec8 <_ZN6Weapon14playShootSoundEP9Character>:
  446ec8:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  446ecc:	eddf7a65 	flds	s15, [pc, #404]
  446ed0:	e2515000 	subs	r5, r1, #0	; 0x0
  446ed4:	e24dd088 	sub	sp, sp, #136	; 0x88
  446ed8:	e1a06000 	mov	r6, r0
  446edc:	edcd7a21 	fsts	s15, [sp, #132]
  446ee0:	edcd7a1f 	fsts	s15, [sp, #124]
  446ee4:	edcd7a20 	fsts	s15, [sp, #128]
  446ee8:	0a00000a 	beq	446f18 <_ZN6Weapon14playShootSoundEP9Character+0x50>
  446eec:	e5953884 	ldr	r3, [r5, #2180]
  446ef0:	e3530000 	cmp	r3, #0	; 0x0
  446ef4:	0a000007 	beq	446f18 <_ZN6Weapon14playShootSoundEP9Character+0x50>
  446ef8:	e30038b8 	movw	r3, #2232	; 0x8b8
  446efc:	e3a00c01 	mov	r0, #256	; 0x100
  446f00:	e3a01000 	mov	r1, #0	; 0x0
  446f04:	e18580d3 	ldrd	r8, [r5, r3]
  446f08:	e0082000 	and	r2, r8, r0
  446f0c:	e0093001 	and	r3, r9, r1
  446f10:	e3520c01 	cmp	r2, #256	; 0x100
  446f14:	0a00002e 	beq	446fd4 <_ZN6Weapon14playShootSoundEP9Character+0x10c>
  446f18:	e5953000 	ldr	r3, [r5]
  446f1c:	e28d0064 	add	r0, sp, #100	; 0x64
  446f20:	e1a01005 	mov	r1, r5
  446f24:	e1a0e00f 	mov	lr, pc
  446f28:	e593f06c 	ldr	pc, [r3, #108]
  446f2c:	eddd6a19 	flds	s13, [sp, #100]
  446f30:	ed9d7a1a 	flds	s14, [sp, #104]
  446f34:	eddd7a1b 	flds	s15, [sp, #108]
  446f38:	edcd6a1f 	fsts	s13, [sp, #124]
  446f3c:	ed8d7a20 	fsts	s14, [sp, #128]
  446f40:	edcd7a21 	fsts	s15, [sp, #132]
  446f44:	e5963108 	ldr	r3, [r6, #264]
  446f48:	e513300c 	ldr	r3, [r3, #-12]
  446f4c:	e3530000 	cmp	r3, #0	; 0x0
  446f50:	0a00000c 	beq	446f88 <_ZN6Weapon14playShootSoundEP9Character+0xc0>
  446f54:	e5d6414c 	ldrb	r4, [r6, #332]
  446f58:	e3540000 	cmp	r4, #0	; 0x0
  446f5c:	0a00000b 	beq	446f90 <_ZN6Weapon14playShootSoundEP9Character+0xc8>
  446f60:	e5d63158 	ldrb	r3, [r6, #344]
  446f64:	e3530000 	cmp	r3, #0	; 0x0
  446f68:	0a000038 	beq	447050 <_ZN6Weapon14playShootSoundEP9Character+0x188>
  446f6c:	e1a00006 	mov	r0, r6
  446f70:	e1a02005 	mov	r2, r5
  446f74:	e28d1058 	add	r1, sp, #88	; 0x58
  446f78:	edcd6a16 	fsts	s13, [sp, #88]
  446f7c:	ed8d7a17 	fsts	s14, [sp, #92]
  446f80:	edcd7a18 	fsts	s15, [sp, #96]
  446f84:	ebffff3c 	bl	446c7c <_ZN6Weapon19playStartShootSoundEN6glitch4core8vector3dIfEEP9Character>
  446f88:	e28dd088 	add	sp, sp, #136	; 0x88
  446f8c:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  446f90:	e3550000 	cmp	r5, #0	; 0x0
  446f94:	0a000021 	beq	447020 <_ZN6Weapon14playShootSoundEP9Character+0x158>
  446f98:	e1a00005 	mov	r0, r5
  446f9c:	eb048f58 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  446fa0:	e3500000 	cmp	r0, #0	; 0x0
  446fa4:	0a00001d 	beq	447020 <_ZN6Weapon14playShootSoundEP9Character+0x158>
  446fa8:	ebfd2760 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  446fac:	e28d5030 	add	r5, sp, #48	; 0x30
  446fb0:	e5962108 	ldr	r2, [r6, #264]
  446fb4:	e28d307c 	add	r3, sp, #124	; 0x7c
  446fb8:	e58d4000 	str	r4, [sp]
  446fbc:	e1a01000 	mov	r1, r0
  446fc0:	e1a00005 	mov	r0, r5
  446fc4:	eb003604 	bl	4547dc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x4b0>
  446fc8:	e1a00005 	mov	r0, r5
  446fcc:	eb134609 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  446fd0:	eaffffec 	b	446f88 <_ZN6Weapon14playShootSoundEP9Character+0xc0>
  446fd4:	e3530000 	cmp	r3, #0	; 0x0
  446fd8:	1affffce 	bne	446f18 <_ZN6Weapon14playShootSoundEP9Character+0x50>
  446fdc:	e5953000 	ldr	r3, [r5]
  446fe0:	e1a00005 	mov	r0, r5
  446fe4:	e1a0e00f 	mov	lr, pc
  446fe8:	e593f140 	ldr	pc, [r3, #320]
  446fec:	e1a03000 	mov	r3, r0
  446ff0:	e1a01000 	mov	r1, r0
  446ff4:	e28d0070 	add	r0, sp, #112	; 0x70
  446ff8:	e5933000 	ldr	r3, [r3]
  446ffc:	e1a0e00f 	mov	lr, pc
  447000:	e593f06c 	ldr	pc, [r3, #108]
  447004:	eddd6a1c 	flds	s13, [sp, #112]
  447008:	ed9d7a1d 	flds	s14, [sp, #116]
  44700c:	eddd7a1e 	flds	s15, [sp, #120]
  447010:	edcd6a1f 	fsts	s13, [sp, #124]
  447014:	ed8d7a20 	fsts	s14, [sp, #128]
  447018:	edcd7a21 	fsts	s15, [sp, #132]
  44701c:	eaffffc8 	b	446f44 <_ZN6Weapon14playShootSoundEP9Character+0x7c>
  447020:	ebfd2742 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  447024:	e28d4008 	add	r4, sp, #8	; 0x8
  447028:	e5962118 	ldr	r2, [r6, #280]
  44702c:	e28d307c 	add	r3, sp, #124	; 0x7c
  447030:	e3a0c000 	mov	ip, #0	; 0x0
  447034:	e58dc000 	str	ip, [sp]
  447038:	e1a01000 	mov	r1, r0
  44703c:	e1a00004 	mov	r0, r4
  447040:	eb0035e5 	bl	4547dc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x4b0>
  447044:	e1a00004 	mov	r0, r4
  447048:	eb1345ea 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  44704c:	eaffffcd 	b	446f88 <_ZN6Weapon14playShootSoundEP9Character+0xc0>
  447050:	ebfd2736 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  447054:	e2851ea7 	add	r1, r5, #2672	; 0xa70
  447058:	e2811008 	add	r1, r1, #8	; 0x8
  44705c:	e28d207c 	add	r2, sp, #124	; 0x7c
  447060:	eb03ede6 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  447064:	eaffffc7 	b	446f88 <_ZN6Weapon14playShootSoundEP9Character+0xc0>
  447068:	00000000 	.word	0x00000000

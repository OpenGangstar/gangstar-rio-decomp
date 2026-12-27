/* _ZNK14WeaponSelector8drawAmmoEv
 * WeaponSelector::drawAmmo() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 589
 * Address: 0x0043cf3c  Size: 0x1bc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 589
 * Status: analysis listing
 */

0043cf3c <_ZNK14WeaponSelector8drawAmmoEv>:
  43cf3c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  43cf40:	e59030c0 	ldr	r3, [r0, #192]
  43cf44:	e59f5194 	ldr	r5, [pc, #404]	; 43d0e0 <_ZNK14WeaponSelector8drawAmmoEv+0x1a4>
  43cf48:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  43cf4c:	e3530000 	cmp	r3, #0	; 0x0
  43cf50:	e1a04000 	mov	r4, r0
  43cf54:	e08f5005 	add	r5, pc, r5
  43cf58:	0a000016 	beq	43cfb8 <_ZNK14WeaponSelector8drawAmmoEv+0x7c>
  43cf5c:	e59f3180 	ldr	r3, [pc, #384]	; 43d0e4 <_ZNK14WeaponSelector8drawAmmoEv+0x1a8>
  43cf60:	e7957003 	ldr	r7, [r5, r3]
  43cf64:	e5973000 	ldr	r3, [r7]
  43cf68:	e3130001 	tst	r3, #1	; 0x1
  43cf6c:	0a000013 	beq	43cfc0 <_ZNK14WeaponSelector8drawAmmoEv+0x84>
  43cf70:	e59f6170 	ldr	r6, [pc, #368]	; 43d0e8 <_ZNK14WeaponSelector8drawAmmoEv+0x1ac>
  43cf74:	e59f3170 	ldr	r3, [pc, #368]	; 43d0ec <_ZNK14WeaponSelector8drawAmmoEv+0x1b0>
  43cf78:	e7950006 	ldr	r0, [r5, r6]
  43cf7c:	e7955003 	ldr	r5, [r5, r3]
  43cf80:	e5953000 	ldr	r3, [r5]
  43cf84:	e5931700 	ldr	r1, [r3, #1792]
  43cf88:	eb003a0b 	bl	44b7bc <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  43cf8c:	e3500000 	cmp	r0, #0	; 0x0
  43cf90:	1a000008 	bne	43cfb8 <_ZNK14WeaponSelector8drawAmmoEv+0x7c>
  43cf94:	e59400c0 	ldr	r0, [r4, #192]
  43cf98:	eb003363 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  43cf9c:	e250300f 	subs	r3, r0, #15	; 0xf
  43cfa0:	13a03001 	movne	r3, #1	; 0x1
  43cfa4:	e3500000 	cmp	r0, #0	; 0x0
  43cfa8:	b3a03000 	movlt	r3, #0	; 0x0
  43cfac:	e1a06000 	mov	r6, r0
  43cfb0:	e3530000 	cmp	r3, #0	; 0x0
  43cfb4:	1a000012 	bne	43d004 <_ZNK14WeaponSelector8drawAmmoEv+0xc8>
  43cfb8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  43cfbc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  43cfc0:	e1a00007 	mov	r0, r7
  43cfc4:	ebfccfbb 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43cfc8:	e3500000 	cmp	r0, #0	; 0x0
  43cfcc:	0affffe7 	beq	43cf70 <_ZNK14WeaponSelector8drawAmmoEv+0x34>
  43cfd0:	e59f6110 	ldr	r6, [pc, #272]	; 43d0e8 <_ZNK14WeaponSelector8drawAmmoEv+0x1ac>
  43cfd4:	e7958006 	ldr	r8, [r5, r6]
  43cfd8:	e1a00008 	mov	r0, r8
  43cfdc:	eb003808 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  43cfe0:	e1a00007 	mov	r0, r7
  43cfe4:	ebfcd061 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43cfe8:	e59f3100 	ldr	r3, [pc, #256]	; 43d0f0 <_ZNK14WeaponSelector8drawAmmoEv+0x1b4>
  43cfec:	e1a00008 	mov	r0, r8
  43cff0:	e7951003 	ldr	r1, [r5, r3]
  43cff4:	e59f30f8 	ldr	r3, [pc, #248]	; 43d0f4 <_ZNK14WeaponSelector8drawAmmoEv+0x1b8>
  43cff8:	e7952003 	ldr	r2, [r5, r3]
  43cffc:	ebfcce87 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43d000:	eaffffdb 	b	43cf74 <_ZNK14WeaponSelector8drawAmmoEv+0x38>
  43d004:	e59400c0 	ldr	r0, [r4, #192]
  43d008:	eb0033c8 	bl	449f30 <_ZNK6Weapon16isVehicleMountedEv>
  43d00c:	e2508000 	subs	r8, r0, #0	; 0x0
  43d010:	1affffe8 	bne	43cfb8 <_ZNK14WeaponSelector8drawAmmoEv+0x7c>
  43d014:	ebfd4f82 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  43d018:	e5953000 	ldr	r3, [r5]
  43d01c:	e1a01006 	mov	r1, r6
  43d020:	e28d5018 	add	r5, sp, #24	; 0x18
  43d024:	e5932700 	ldr	r2, [r3, #1792]
  43d028:	eb003a4e 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  43d02c:	e1a06000 	mov	r6, r0
  43d030:	ebfd517e 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  43d034:	e59430c0 	ldr	r3, [r4, #192]
  43d038:	e59420c4 	ldr	r2, [r4, #196]
  43d03c:	e59470c8 	ldr	r7, [r4, #200]
  43d040:	e5252004 	str	r2, [r5, #-4]!
  43d044:	e1a02005 	mov	r2, r5
  43d048:	e593a09c 	ldr	sl, [r3, #156]
  43d04c:	e1a03007 	mov	r3, r7
  43d050:	e06a1006 	rsb	r1, sl, r6
  43d054:	e3500e32 	cmp	r0, #800	; 0x320
  43d058:	e1a00004 	mov	r0, r4
  43d05c:	a3e06001 	mvnge	r6, #1	; 0x1
  43d060:	b3a06001 	movlt	r6, #1	; 0x1
  43d064:	e58d6000 	str	r6, [sp]
  43d068:	eb000022 	bl	43d0f8 <_ZNK14WeaponSelector10drawNumberEiRiii>
  43d06c:	e594902c 	ldr	r9, [r4, #44]
  43d070:	e3a01033 	mov	r1, #51	; 0x33
  43d074:	e59db014 	ldr	fp, [sp, #20]
  43d078:	e1a00009 	mov	r0, r9
  43d07c:	eb06b910 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  43d080:	e3a01033 	mov	r1, #51	; 0x33
  43d084:	e5903004 	ldr	r3, [r0, #4]
  43d088:	e1a00009 	mov	r0, r9
  43d08c:	e58d300c 	str	r3, [sp, #12]
  43d090:	eb06b90b 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  43d094:	e59d300c 	ldr	r3, [sp, #12]
  43d098:	e3a01033 	mov	r1, #51	; 0x33
  43d09c:	e594c02c 	ldr	ip, [r4, #44]
  43d0a0:	e063b00b 	rsb	fp, r3, fp
  43d0a4:	e1a03007 	mov	r3, r7
  43d0a8:	e5902000 	ldr	r2, [r0]
  43d0ac:	e1a0000c 	mov	r0, ip
  43d0b0:	e58d8000 	str	r8, [sp]
  43d0b4:	e08b2002 	add	r2, fp, r2
  43d0b8:	e0662002 	rsb	r2, r6, r2
  43d0bc:	e58d2014 	str	r2, [sp, #20]
  43d0c0:	eb06ba4f 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43d0c4:	e1a00004 	mov	r0, r4
  43d0c8:	e1a0100a 	mov	r1, sl
  43d0cc:	e1a02005 	mov	r2, r5
  43d0d0:	e1a03007 	mov	r3, r7
  43d0d4:	e58d6000 	str	r6, [sp]
  43d0d8:	eb000006 	bl	43d0f8 <_ZNK14WeaponSelector10drawNumberEiRiii>
  43d0dc:	eaffffb5 	b	43cfb8 <_ZNK14WeaponSelector8drawAmmoEv+0x7c>
  43d0e0:	00a48550 	.word	0x00a48550
  43d0e4:	000021d8 	.word	0x000021d8
  43d0e8:	000020f0 	.word	0x000020f0
  43d0ec:	00003748 	.word	0x00003748
  43d0f0:	00001e00 	.word	0x00001e00
  43d0f4:	00001838 	.word	0x00001838

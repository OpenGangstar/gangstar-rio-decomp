/* _ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos
 * WeaponManager::releaseWeaponInfos(WeaponInfos*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29606
 * Address: 0x0044ce40  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 29606
 * Status: analysis listing
 */

0044ce40 <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos>:
  44ce40:	e59f30c4 	ldr	r3, [pc, #196]	; 44cf0c <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0xcc>
  44ce44:	e92d4070 	push	{r4, r5, r6, lr}
  44ce48:	e1a04000 	mov	r4, r0
  44ce4c:	e5902004 	ldr	r2, [r0, #4]
  44ce50:	e79f3003 	ldr	r3, [pc, r3]
  44ce54:	e5900000 	ldr	r0, [r0]
  44ce58:	e24dd008 	sub	sp, sp, #8	; 0x8
  44ce5c:	e5933000 	ldr	r3, [r3]
  44ce60:	e0606002 	rsb	r6, r0, r2
  44ce64:	e1a06146 	asr	r6, r6, #2
  44ce68:	e1530006 	cmp	r3, r6
  44ce6c:	83a03000 	movhi	r3, #0	; 0x0
  44ce70:	85c1312b 	strbhi	r3, [r1, #299]
  44ce74:	8a00000e 	bhi	44ceb4 <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0x74>
  44ce78:	e3560000 	cmp	r6, #0	; 0x0
  44ce7c:	0a00000c 	beq	44ceb4 <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0x74>
  44ce80:	e5903000 	ldr	r3, [r0]
  44ce84:	e1530001 	cmp	r3, r1
  44ce88:	03a05000 	moveq	r5, #0	; 0x0
  44ce8c:	0a00000a 	beq	44cebc <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0x7c>
  44ce90:	e3a03000 	mov	r3, #0	; 0x0
  44ce94:	ea000002 	b	44cea4 <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0x64>
  44ce98:	e790c103 	ldr	ip, [r0, r3, lsl #2]
  44ce9c:	e15c0001 	cmp	ip, r1
  44cea0:	0a000005 	beq	44cebc <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0x7c>
  44cea4:	e2833001 	add	r3, r3, #1	; 0x1
  44cea8:	e1530006 	cmp	r3, r6
  44ceac:	e1a05103 	lsl	r5, r3, #2
  44ceb0:	1afffff8 	bne	44ce98 <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0x58>
  44ceb4:	e28dd008 	add	sp, sp, #8	; 0x8
  44ceb8:	e8bd8070 	pop	{r4, r5, r6, pc}
  44cebc:	e3510000 	cmp	r1, #0	; 0x0
  44cec0:	0a000006 	beq	44cee0 <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0xa0>
  44cec4:	e1a00001 	mov	r0, r1
  44cec8:	e58d1004 	str	r1, [sp, #4]
  44cecc:	ebfff82c 	bl	44af84 <_ZN11WeaponInfosD1Ev>
  44ced0:	e59d1004 	ldr	r1, [sp, #4]
  44ced4:	e1a00001 	mov	r0, r1
  44ced8:	ebfcfde1 	bl	38c664 <_ZdlPv>
  44cedc:	e8940005 	ldm	r4, {r0, r2}
  44cee0:	e0800005 	add	r0, r0, r5
  44cee4:	e2801004 	add	r1, r0, #4	; 0x4
  44cee8:	e1520001 	cmp	r2, r1
  44ceec:	0a000003 	beq	44cf00 <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0xc0>
  44cef0:	e0612002 	rsb	r2, r1, r2
  44cef4:	e3c22003 	bic	r2, r2, #3	; 0x3
  44cef8:	ebfc8dcc 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  44cefc:	e5942004 	ldr	r2, [r4, #4]
  44cf00:	e2422004 	sub	r2, r2, #4	; 0x4
  44cf04:	e5842004 	str	r2, [r4, #4]
  44cf08:	eaffffe9 	b	44ceb4 <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0x74>
  44cf0c:	00a3b068 	.word	0x00a3b068

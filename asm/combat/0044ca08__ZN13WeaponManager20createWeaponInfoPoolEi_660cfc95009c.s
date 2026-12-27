/* _ZN13WeaponManager20createWeaponInfoPoolEi
 * WeaponManager::createWeaponInfoPool(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8973
 * Address: 0x0044ca08  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 8973
 * Status: analysis listing
 */

0044ca08 <_ZN13WeaponManager20createWeaponInfoPoolEi>:
  44ca08:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  44ca0c:	e2516000 	subs	r6, r1, #0	; 0x0
  44ca10:	e24dd00c 	sub	sp, sp, #12	; 0xc
  44ca14:	e1a04000 	mov	r4, r0
  44ca18:	da00005f 	ble	44cb9c <_ZN13WeaponManager20createWeaponInfoPoolEi+0x194>
  44ca1c:	e3a05000 	mov	r5, #0	; 0x0
  44ca20:	e3e08103 	mvn	r8, #-1073741824	; 0xc0000000
  44ca24:	ea000007 	b	44ca48 <_ZN13WeaponManager20createWeaponInfoPoolEi+0x40>
  44ca28:	e35b0000 	cmp	fp, #0	; 0x0
  44ca2c:	e2855001 	add	r5, r5, #1	; 0x1
  44ca30:	158b0000 	strne	r0, [fp]
  44ca34:	1594b004 	ldrne	fp, [r4, #4]
  44ca38:	e1550006 	cmp	r5, r6
  44ca3c:	e28bb004 	add	fp, fp, #4	; 0x4
  44ca40:	e584b004 	str	fp, [r4, #4]
  44ca44:	0a000054 	beq	44cb9c <_ZN13WeaponManager20createWeaponInfoPoolEi+0x194>
  44ca48:	e1a00004 	mov	r0, r4
  44ca4c:	eb000067 	bl	44cbf0 <_ZN13WeaponManager17createWeaponInfosEv>
  44ca50:	e594b004 	ldr	fp, [r4, #4]
  44ca54:	e594a008 	ldr	sl, [r4, #8]
  44ca58:	e15b000a 	cmp	fp, sl
  44ca5c:	e1a03000 	mov	r3, r0
  44ca60:	1afffff0 	bne	44ca28 <_ZN13WeaponManager20createWeaponInfoPoolEi+0x20>
  44ca64:	e1a00004 	mov	r0, r4
  44ca68:	e58d3000 	str	r3, [sp]
  44ca6c:	eb00196b 	bl	453020 <_ZNKSt6vectorIP11WeaponInfos13GameAllocatorIS1_EE4sizeEv>
  44ca70:	e59d3000 	ldr	r3, [sp]
  44ca74:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  44ca78:	0a000055 	beq	44cbd4 <_ZN13WeaponManager20createWeaponInfoPoolEi+0x1cc>
  44ca7c:	e1a00004 	mov	r0, r4
  44ca80:	e58d3000 	str	r3, [sp]
  44ca84:	eb001965 	bl	453020 <_ZNKSt6vectorIP11WeaponInfos13GameAllocatorIS1_EE4sizeEv>
  44ca88:	e1a07000 	mov	r7, r0
  44ca8c:	e1a00004 	mov	r0, r4
  44ca90:	eb001962 	bl	453020 <_ZNKSt6vectorIP11WeaponInfos13GameAllocatorIS1_EE4sizeEv>
  44ca94:	e3500001 	cmp	r0, #1	; 0x1
  44ca98:	20877000 	addcs	r7, r7, r0
  44ca9c:	32877001 	addcc	r7, r7, #1	; 0x1
  44caa0:	e1a00004 	mov	r0, r4
  44caa4:	eb00195d 	bl	453020 <_ZNKSt6vectorIP11WeaponInfos13GameAllocatorIS1_EE4sizeEv>
  44caa8:	e59d3000 	ldr	r3, [sp]
  44caac:	e1570000 	cmp	r7, r0
  44cab0:	33e09003 	mvncc	r9, #3	; 0x3
  44cab4:	33e07103 	mvncc	r7, #-1073741824	; 0xc0000000
  44cab8:	2a000039 	bcs	44cba4 <_ZN13WeaponManager20createWeaponInfoPoolEi+0x19c>
  44cabc:	e5942000 	ldr	r2, [r4]
  44cac0:	e3570000 	cmp	r7, #0	; 0x0
  44cac4:	e062200b 	rsb	r2, r2, fp
  44cac8:	e1a02142 	asr	r2, r2, #2
  44cacc:	1a000038 	bne	44cbb4 <_ZN13WeaponManager20createWeaponInfoPoolEi+0x1ac>
  44cad0:	e0871102 	add	r1, r7, r2, lsl #2
  44cad4:	e3510000 	cmp	r1, #0	; 0x0
  44cad8:	17873102 	strne	r3, [r7, r2, lsl #2]
  44cadc:	e5941000 	ldr	r1, [r4]
  44cae0:	e15b0001 	cmp	fp, r1
  44cae4:	01a03007 	moveq	r3, r7
  44cae8:	0a00000d 	beq	44cb24 <_ZN13WeaponManager20createWeaponInfoPoolEi+0x11c>
  44caec:	e2810004 	add	r0, r1, #4	; 0x4
  44caf0:	e3a03000 	mov	r3, #0	; 0x0
  44caf4:	e060000a 	rsb	r0, r0, sl
  44caf8:	e3c00003 	bic	r0, r0, #3	; 0x3
  44cafc:	e2800004 	add	r0, r0, #4	; 0x4
  44cb00:	e0872003 	add	r2, r7, r3
  44cb04:	e3520000 	cmp	r2, #0	; 0x0
  44cb08:	17912003 	ldrne	r2, [r1, r3]
  44cb0c:	17872003 	strne	r2, [r7, r3]
  44cb10:	e2833004 	add	r3, r3, #4	; 0x4
  44cb14:	e1530000 	cmp	r3, r0
  44cb18:	1afffff8 	bne	44cb00 <_ZN13WeaponManager20createWeaponInfoPoolEi+0xf8>
  44cb1c:	e081b003 	add	fp, r1, r3
  44cb20:	e0873003 	add	r3, r7, r3
  44cb24:	e5940004 	ldr	r0, [r4, #4]
  44cb28:	e283a004 	add	sl, r3, #4	; 0x4
  44cb2c:	e150000b 	cmp	r0, fp
  44cb30:	0a00000d 	beq	44cb6c <_ZN13WeaponManager20createWeaponInfoPoolEi+0x164>
  44cb34:	e1a0200b 	mov	r2, fp
  44cb38:	e1a0300a 	mov	r3, sl
  44cb3c:	e3530000 	cmp	r3, #0	; 0x0
  44cb40:	15921000 	ldrne	r1, [r2]
  44cb44:	e2822004 	add	r2, r2, #4	; 0x4
  44cb48:	15831000 	strne	r1, [r3]
  44cb4c:	e1500002 	cmp	r0, r2
  44cb50:	e2833004 	add	r3, r3, #4	; 0x4
  44cb54:	1afffff8 	bne	44cb3c <_ZN13WeaponManager20createWeaponInfoPoolEi+0x134>
  44cb58:	e28b3004 	add	r3, fp, #4	; 0x4
  44cb5c:	e0633000 	rsb	r3, r3, r0
  44cb60:	e3c33003 	bic	r3, r3, #3	; 0x3
  44cb64:	e2833004 	add	r3, r3, #4	; 0x4
  44cb68:	e08aa003 	add	sl, sl, r3
  44cb6c:	e5940000 	ldr	r0, [r4]
  44cb70:	e3500000 	cmp	r0, #0	; 0x0
  44cb74:	0a000001 	beq	44cb80 <_ZN13WeaponManager20createWeaponInfoPoolEi+0x178>
  44cb78:	e3a01000 	mov	r1, #0	; 0x0
  44cb7c:	ebfcfdff 	bl	38c380 <_Z10CustomFreePvi>
  44cb80:	e2855001 	add	r5, r5, #1	; 0x1
  44cb84:	e0879009 	add	r9, r7, r9
  44cb88:	e1550006 	cmp	r5, r6
  44cb8c:	e584a004 	str	sl, [r4, #4]
  44cb90:	e5849008 	str	r9, [r4, #8]
  44cb94:	e5847000 	str	r7, [r4]
  44cb98:	1affffaa 	bne	44ca48 <_ZN13WeaponManager20createWeaponInfoPoolEi+0x40>
  44cb9c:	e28dd00c 	add	sp, sp, #12	; 0xc
  44cba0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  44cba4:	e1570008 	cmp	r7, r8
  44cba8:	21a07008 	movcs	r7, r8
  44cbac:	e1a09107 	lsl	r9, r7, #2
  44cbb0:	eaffffc1 	b	44cabc <_ZN13WeaponManager20createWeaponInfoPoolEi+0xb4>
  44cbb4:	e1a00009 	mov	r0, r9
  44cbb8:	e58d2004 	str	r2, [sp, #4]
  44cbbc:	e58d3000 	str	r3, [sp]
  44cbc0:	ebfcfde8 	bl	38c368 <_Z11CustomAllocj>
  44cbc4:	e59d3000 	ldr	r3, [sp]
  44cbc8:	e59d2004 	ldr	r2, [sp, #4]
  44cbcc:	e1a07000 	mov	r7, r0
  44cbd0:	eaffffbe 	b	44cad0 <_ZN13WeaponManager20createWeaponInfoPoolEi+0xc8>
  44cbd4:	e59f0004 	ldr	r0, [pc, #4]	; 44cbe0 <_ZN13WeaponManager20createWeaponInfoPoolEi+0x1d8>
  44cbd8:	e08f0000 	add	r0, pc, r0
  44cbdc:	eb1fb253 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  44cbe0:	008dd2c4 	.word	0x008dd2c4

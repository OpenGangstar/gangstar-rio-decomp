/* _ZN13WeaponManager15grabWeaponInfosEv
 * WeaponManager::grabWeaponInfos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27113
 * Address: 0x0044cc20  Size: 0x220
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 27113
 * Status: analysis listing
 */

0044cc20 <_ZN13WeaponManager15grabWeaponInfosEv>:
  44cc20:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  44cc24:	e5903000 	ldr	r3, [r0]
  44cc28:	e5902004 	ldr	r2, [r0, #4]
  44cc2c:	e1a04000 	mov	r4, r0
  44cc30:	e1530002 	cmp	r3, r2
  44cc34:	0a00006c 	beq	44cdec <_ZN13WeaponManager15grabWeaponInfosEv+0x1cc>
  44cc38:	e0632002 	rsb	r2, r3, r2
  44cc3c:	e1b02142 	asrs	r2, r2, #2
  44cc40:	0a00000d 	beq	44cc7c <_ZN13WeaponManager15grabWeaponInfosEv+0x5c>
  44cc44:	e5930000 	ldr	r0, [r3]
  44cc48:	e5d0512b 	ldrb	r5, [r0, #299]
  44cc4c:	e3550000 	cmp	r5, #0	; 0x0
  44cc50:	13a01000 	movne	r1, #0	; 0x0
  44cc54:	1a000005 	bne	44cc70 <_ZN13WeaponManager15grabWeaponInfosEv+0x50>
  44cc58:	ea000017 	b	44ccbc <_ZN13WeaponManager15grabWeaponInfosEv+0x9c>
  44cc5c:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  44cc60:	e1a05101 	lsl	r5, r1, #2
  44cc64:	e5d0c12b 	ldrb	ip, [r0, #299]
  44cc68:	e35c0000 	cmp	ip, #0	; 0x0
  44cc6c:	0a000012 	beq	44ccbc <_ZN13WeaponManager15grabWeaponInfosEv+0x9c>
  44cc70:	e2811001 	add	r1, r1, #1	; 0x1
  44cc74:	e1510002 	cmp	r1, r2
  44cc78:	1afffff7 	bne	44cc5c <_ZN13WeaponManager15grabWeaponInfosEv+0x3c>
  44cc7c:	e1a00004 	mov	r0, r4
  44cc80:	ebffffda 	bl	44cbf0 <_ZN13WeaponManager17createWeaponInfosEv>
  44cc84:	e594a004 	ldr	sl, [r4, #4]
  44cc88:	e5947008 	ldr	r7, [r4, #8]
  44cc8c:	e15a0007 	cmp	sl, r7
  44cc90:	e1a05000 	mov	r5, r0
  44cc94:	0a00000e 	beq	44ccd4 <_ZN13WeaponManager15grabWeaponInfosEv+0xb4>
  44cc98:	e35a0000 	cmp	sl, #0	; 0x0
  44cc9c:	158a0000 	strne	r0, [sl]
  44cca0:	1594a004 	ldrne	sl, [r4, #4]
  44cca4:	e28aa004 	add	sl, sl, #4	; 0x4
  44cca8:	e584a004 	str	sl, [r4, #4]
  44ccac:	e3a03001 	mov	r3, #1	; 0x1
  44ccb0:	e1a00005 	mov	r0, r5
  44ccb4:	e5c5312b 	strb	r3, [r5, #299]
  44ccb8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  44ccbc:	e3a03001 	mov	r3, #1	; 0x1
  44ccc0:	e5c0312b 	strb	r3, [r0, #299]
  44ccc4:	e5943000 	ldr	r3, [r4]
  44ccc8:	e7935005 	ldr	r5, [r3, r5]
  44cccc:	e1a00005 	mov	r0, r5
  44ccd0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  44ccd4:	e1a00004 	mov	r0, r4
  44ccd8:	eb0018d0 	bl	453020 <_ZNKSt6vectorIP11WeaponInfos13GameAllocatorIS1_EE4sizeEv>
  44ccdc:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  44cce0:	0a000051 	beq	44ce2c <_ZN13WeaponManager15grabWeaponInfosEv+0x20c>
  44cce4:	e1a00004 	mov	r0, r4
  44cce8:	eb0018cc 	bl	453020 <_ZNKSt6vectorIP11WeaponInfos13GameAllocatorIS1_EE4sizeEv>
  44ccec:	e1a06000 	mov	r6, r0
  44ccf0:	e1a00004 	mov	r0, r4
  44ccf4:	eb0018c9 	bl	453020 <_ZNKSt6vectorIP11WeaponInfos13GameAllocatorIS1_EE4sizeEv>
  44ccf8:	e3500001 	cmp	r0, #1	; 0x1
  44ccfc:	20866000 	addcs	r6, r6, r0
  44cd00:	32866001 	addcc	r6, r6, #1	; 0x1
  44cd04:	e1a00004 	mov	r0, r4
  44cd08:	eb0018c4 	bl	453020 <_ZNKSt6vectorIP11WeaponInfos13GameAllocatorIS1_EE4sizeEv>
  44cd0c:	e1560000 	cmp	r6, r0
  44cd10:	33e06103 	mvncc	r6, #-1073741824	; 0xc0000000
  44cd14:	2a00003b 	bcs	44ce08 <_ZN13WeaponManager15grabWeaponInfosEv+0x1e8>
  44cd18:	e5949000 	ldr	r9, [r4]
  44cd1c:	e3560000 	cmp	r6, #0	; 0x0
  44cd20:	01a08006 	moveq	r8, r6
  44cd24:	e069900a 	rsb	r9, r9, sl
  44cd28:	e1a09149 	asr	r9, r9, #2
  44cd2c:	1a000039 	bne	44ce18 <_ZN13WeaponManager15grabWeaponInfosEv+0x1f8>
  44cd30:	e0863109 	add	r3, r6, r9, lsl #2
  44cd34:	e3530000 	cmp	r3, #0	; 0x0
  44cd38:	17865109 	strne	r5, [r6, r9, lsl #2]
  44cd3c:	e5941000 	ldr	r1, [r4]
  44cd40:	e15a0001 	cmp	sl, r1
  44cd44:	01a03006 	moveq	r3, r6
  44cd48:	0a00000d 	beq	44cd84 <_ZN13WeaponManager15grabWeaponInfosEv+0x164>
  44cd4c:	e2810004 	add	r0, r1, #4	; 0x4
  44cd50:	e3a03000 	mov	r3, #0	; 0x0
  44cd54:	e0600007 	rsb	r0, r0, r7
  44cd58:	e3c00003 	bic	r0, r0, #3	; 0x3
  44cd5c:	e2800004 	add	r0, r0, #4	; 0x4
  44cd60:	e0862003 	add	r2, r6, r3
  44cd64:	e3520000 	cmp	r2, #0	; 0x0
  44cd68:	17912003 	ldrne	r2, [r1, r3]
  44cd6c:	17862003 	strne	r2, [r6, r3]
  44cd70:	e2833004 	add	r3, r3, #4	; 0x4
  44cd74:	e1530000 	cmp	r3, r0
  44cd78:	1afffff8 	bne	44cd60 <_ZN13WeaponManager15grabWeaponInfosEv+0x140>
  44cd7c:	e081a003 	add	sl, r1, r3
  44cd80:	e0863003 	add	r3, r6, r3
  44cd84:	e5941004 	ldr	r1, [r4, #4]
  44cd88:	e2837004 	add	r7, r3, #4	; 0x4
  44cd8c:	e15a0001 	cmp	sl, r1
  44cd90:	0a00000d 	beq	44cdcc <_ZN13WeaponManager15grabWeaponInfosEv+0x1ac>
  44cd94:	e1a0200a 	mov	r2, sl
  44cd98:	e1a03007 	mov	r3, r7
  44cd9c:	e3530000 	cmp	r3, #0	; 0x0
  44cda0:	15920000 	ldrne	r0, [r2]
  44cda4:	e2822004 	add	r2, r2, #4	; 0x4
  44cda8:	15830000 	strne	r0, [r3]
  44cdac:	e1510002 	cmp	r1, r2
  44cdb0:	e2833004 	add	r3, r3, #4	; 0x4
  44cdb4:	1afffff8 	bne	44cd9c <_ZN13WeaponManager15grabWeaponInfosEv+0x17c>
  44cdb8:	e28a3004 	add	r3, sl, #4	; 0x4
  44cdbc:	e0633001 	rsb	r3, r3, r1
  44cdc0:	e3c33003 	bic	r3, r3, #3	; 0x3
  44cdc4:	e2833004 	add	r3, r3, #4	; 0x4
  44cdc8:	e0877003 	add	r7, r7, r3
  44cdcc:	e5940000 	ldr	r0, [r4]
  44cdd0:	e3500000 	cmp	r0, #0	; 0x0
  44cdd4:	0a000001 	beq	44cde0 <_ZN13WeaponManager15grabWeaponInfosEv+0x1c0>
  44cdd8:	e3a01000 	mov	r1, #0	; 0x0
  44cddc:	ebfcfd67 	bl	38c380 <_Z10CustomFreePvi>
  44cde0:	e0868008 	add	r8, r6, r8
  44cde4:	e88401c0 	stm	r4, {r6, r7, r8}
  44cde8:	eaffffaf 	b	44ccac <_ZN13WeaponManager15grabWeaponInfosEv+0x8c>
  44cdec:	e59f3044 	ldr	r3, [pc, #68]	; 44ce38 <_ZN13WeaponManager15grabWeaponInfosEv+0x218>
  44cdf0:	e79f3003 	ldr	r3, [pc, r3]
  44cdf4:	e5931000 	ldr	r1, [r3]
  44cdf8:	ebffff02 	bl	44ca08 <_ZN13WeaponManager20createWeaponInfoPoolEi>
  44cdfc:	e5942004 	ldr	r2, [r4, #4]
  44ce00:	e5943000 	ldr	r3, [r4]
  44ce04:	eaffff8b 	b	44cc38 <_ZN13WeaponManager15grabWeaponInfosEv+0x18>
  44ce08:	e3e03103 	mvn	r3, #-1073741824	; 0xc0000000
  44ce0c:	e1560003 	cmp	r6, r3
  44ce10:	21a06003 	movcs	r6, r3
  44ce14:	eaffffbf 	b	44cd18 <_ZN13WeaponManager15grabWeaponInfosEv+0xf8>
  44ce18:	e1a08106 	lsl	r8, r6, #2
  44ce1c:	e1a00008 	mov	r0, r8
  44ce20:	ebfcfd50 	bl	38c368 <_Z11CustomAllocj>
  44ce24:	e1a06000 	mov	r6, r0
  44ce28:	eaffffc0 	b	44cd30 <_ZN13WeaponManager15grabWeaponInfosEv+0x110>
  44ce2c:	e59f0008 	ldr	r0, [pc, #8]	; 44ce3c <_ZN13WeaponManager15grabWeaponInfosEv+0x21c>
  44ce30:	e08f0000 	add	r0, pc, r0
  44ce34:	eb1fb1bd 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  44ce38:	00a397d4 	.word	0x00a397d4
  44ce3c:	008dd06c 	.word	0x008dd06c

/* _Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE
 * FillArray(gameswf::ASArray*, std::vector<CarRentalItem*, GameAllocator<CarRentalItem*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34080
 * Address: 0x0059c9f4  Size: 0xc30
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FillArray
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34080
 * Status: analysis listing
 */

0059c9f4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE>:
  59c9f4:	e59f2be4 	ldr	r2, [pc, #3044]	; 59d5e0 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xbec>
  59c9f8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  59c9fc:	e59f3be0 	ldr	r3, [pc, #3040]	; 59d5e4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xbf0>
  59ca00:	e24ddf79 	sub	sp, sp, #484	; 0x1e4
  59ca04:	e08f2002 	add	r2, pc, r2
  59ca08:	e59fcbd8 	ldr	ip, [pc, #3032]	; 59d5e8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xbf4>
  59ca0c:	e3a05000 	mov	r5, #0	; 0x0
  59ca10:	e58d2004 	str	r2, [sp, #4]
  59ca14:	e58d1008 	str	r1, [sp, #8]
  59ca18:	e58d3024 	str	r3, [sp, #36]
  59ca1c:	e59d1004 	ldr	r1, [sp, #4]
  59ca20:	e7923003 	ldr	r3, [r2, r3]
  59ca24:	e59f2bc0 	ldr	r2, [pc, #3008]	; 59d5ec <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xbf8>
  59ca28:	e58d000c 	str	r0, [sp, #12]
  59ca2c:	e5933000 	ldr	r3, [r3]
  59ca30:	e7912002 	ldr	r2, [r1, r2]
  59ca34:	e58dc010 	str	ip, [sp, #16]
  59ca38:	e58d31dc 	str	r3, [sp, #476]
  59ca3c:	e5929000 	ldr	r9, [r2]
  59ca40:	ebfff20e 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  59ca44:	e59f3ba4 	ldr	r3, [pc, #2980]	; 59d5f0 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xbfc>
  59ca48:	e59d2008 	ldr	r2, [sp, #8]
  59ca4c:	e08f3003 	add	r3, pc, r3
  59ca50:	e58d3014 	str	r3, [sp, #20]
  59ca54:	e59f3b98 	ldr	r3, [pc, #2968]	; 59d5f4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc00>
  59ca58:	e1a00002 	mov	r0, r2
  59ca5c:	e08f3003 	add	r3, pc, r3
  59ca60:	e58d3018 	str	r3, [sp, #24]
  59ca64:	e59f3b8c 	ldr	r3, [pc, #2956]	; 59d5f8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc04>
  59ca68:	e08f3003 	add	r3, pc, r3
  59ca6c:	e58d301c 	str	r3, [sp, #28]
  59ca70:	e59f3b84 	ldr	r3, [pc, #2948]	; 59d5fc <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc08>
  59ca74:	e5926000 	ldr	r6, [r2]
  59ca78:	e08f3003 	add	r3, pc, r3
  59ca7c:	e58d3020 	str	r3, [sp, #32]
  59ca80:	ea00012b 	b	59cf34 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x540>
  59ca84:	e5943000 	ldr	r3, [r4]
  59ca88:	e28d7f4f 	add	r7, sp, #316	; 0x13c
  59ca8c:	e1a00007 	mov	r0, r7
  59ca90:	e3a01005 	mov	r1, #5	; 0x5
  59ca94:	e28d8064 	add	r8, sp, #100	; 0x64
  59ca98:	e593a01c 	ldr	sl, [r3, #28]
  59ca9c:	e3a03001 	mov	r3, #1	; 0x1
  59caa0:	e5cd313c 	strb	r3, [sp, #316]
  59caa4:	e3a03000 	mov	r3, #0	; 0x0
  59caa8:	e5cd313d 	strb	r3, [sp, #317]
  59caac:	eb0fa8dd 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59cab0:	e5ddc13c 	ldrb	ip, [sp, #316]
  59cab4:	e3a01006 	mov	r1, #6	; 0x6
  59cab8:	e59f2b40 	ldr	r2, [pc, #2880]	; 59d600 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc0c>
  59cabc:	e6af307c 	sxtb	r3, ip
  59cac0:	e08f2002 	add	r2, pc, r2
  59cac4:	e3730001 	cmn	r3, #1	; 0x1
  59cac8:	12870001 	addne	r0, r7, #1	; 0x1
  59cacc:	059d0148 	ldreq	r0, [sp, #328]
  59cad0:	eb0fb636 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59cad4:	e59d314c 	ldr	r3, [sp, #332]
  59cad8:	e3e02000 	mvn	r2, #0	; 0x0
  59cadc:	e1a01009 	mov	r1, r9
  59cae0:	e7d73012 	bfi	r3, r2, #0, #24
  59cae4:	e58d314c 	str	r3, [sp, #332]
  59cae8:	e1a03c23 	lsr	r3, r3, #24
  59caec:	e7c0301f 	bfc	r3, #0, #1
  59caf0:	e5cd314f 	strb	r3, [sp, #335]
  59caf4:	e7963005 	ldr	r3, [r6, r5]
  59caf8:	e1a00003 	mov	r0, r3
  59cafc:	e5933000 	ldr	r3, [r3]
  59cb00:	e1a0e00f 	mov	lr, pc
  59cb04:	e593f024 	ldr	pc, [r3, #36]
  59cb08:	e1a01007 	mov	r1, r7
  59cb0c:	e1a02008 	mov	r2, r8
  59cb10:	e3a03001 	mov	r3, #1	; 0x1
  59cb14:	e5cd3064 	strb	r3, [sp, #100]
  59cb18:	e3a03000 	mov	r3, #0	; 0x0
  59cb1c:	e5cd3065 	strb	r3, [sp, #101]
  59cb20:	e5cd0068 	strb	r0, [sp, #104]
  59cb24:	e1a00004 	mov	r0, r4
  59cb28:	e12fff3a 	blx	sl
  59cb2c:	e1a00008 	mov	r0, r8
  59cb30:	eb11ef64 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59cb34:	e5dd013c 	ldrb	r0, [sp, #316]
  59cb38:	e6af3070 	sxtb	r3, r0
  59cb3c:	e3730001 	cmn	r3, #1	; 0x1
  59cb40:	0a000298 	beq	59d5a8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xbb4>
  59cb44:	e5943000 	ldr	r3, [r4]
  59cb48:	e28d7f4a 	add	r7, sp, #296	; 0x128
  59cb4c:	e1a00007 	mov	r0, r7
  59cb50:	e3a01008 	mov	r1, #8	; 0x8
  59cb54:	e28d8058 	add	r8, sp, #88	; 0x58
  59cb58:	e593a01c 	ldr	sl, [r3, #28]
  59cb5c:	e3a03001 	mov	r3, #1	; 0x1
  59cb60:	e5cd3128 	strb	r3, [sp, #296]
  59cb64:	e3a03000 	mov	r3, #0	; 0x0
  59cb68:	e5cd3129 	strb	r3, [sp, #297]
  59cb6c:	eb0fa8ad 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59cb70:	e5dd1128 	ldrb	r1, [sp, #296]
  59cb74:	e59f2a88 	ldr	r2, [pc, #2696]	; 59d604 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc10>
  59cb78:	e6af3071 	sxtb	r3, r1
  59cb7c:	e08f2002 	add	r2, pc, r2
  59cb80:	e3730001 	cmn	r3, #1	; 0x1
  59cb84:	e3a01009 	mov	r1, #9	; 0x9
  59cb88:	12870001 	addne	r0, r7, #1	; 0x1
  59cb8c:	059d0134 	ldreq	r0, [sp, #308]
  59cb90:	eb0fb606 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59cb94:	e59d3138 	ldr	r3, [sp, #312]
  59cb98:	e3e02000 	mvn	r2, #0	; 0x0
  59cb9c:	e1a01009 	mov	r1, r9
  59cba0:	e7d73012 	bfi	r3, r2, #0, #24
  59cba4:	e58d3138 	str	r3, [sp, #312]
  59cba8:	e1a03c23 	lsr	r3, r3, #24
  59cbac:	e7c0301f 	bfc	r3, #0, #1
  59cbb0:	e5cd313b 	strb	r3, [sp, #315]
  59cbb4:	e7963005 	ldr	r3, [r6, r5]
  59cbb8:	e1a00003 	mov	r0, r3
  59cbbc:	e5933000 	ldr	r3, [r3]
  59cbc0:	e1a0e00f 	mov	lr, pc
  59cbc4:	e593f000 	ldr	pc, [r3]
  59cbc8:	e1a02008 	mov	r2, r8
  59cbcc:	e1a01007 	mov	r1, r7
  59cbd0:	e3a03001 	mov	r3, #1	; 0x1
  59cbd4:	e5cd3058 	strb	r3, [sp, #88]
  59cbd8:	e3a03000 	mov	r3, #0	; 0x0
  59cbdc:	e5cd3059 	strb	r3, [sp, #89]
  59cbe0:	e5cd005c 	strb	r0, [sp, #92]
  59cbe4:	e1a00004 	mov	r0, r4
  59cbe8:	e12fff3a 	blx	sl
  59cbec:	e1a00008 	mov	r0, r8
  59cbf0:	eb11ef34 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59cbf4:	e5dd2128 	ldrb	r2, [sp, #296]
  59cbf8:	e6af3072 	sxtb	r3, r2
  59cbfc:	e3730001 	cmn	r3, #1	; 0x1
  59cc00:	0a000264 	beq	59d598 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xba4>
  59cc04:	e5943000 	ldr	r3, [r4]
  59cc08:	e28d8f45 	add	r8, sp, #276	; 0x114
  59cc0c:	e1a00008 	mov	r0, r8
  59cc10:	e3a01006 	mov	r1, #6	; 0x6
  59cc14:	e28d704c 	add	r7, sp, #76	; 0x4c
  59cc18:	e593a01c 	ldr	sl, [r3, #28]
  59cc1c:	e3a03001 	mov	r3, #1	; 0x1
  59cc20:	e5cd3114 	strb	r3, [sp, #276]
  59cc24:	e3a03000 	mov	r3, #0	; 0x0
  59cc28:	e5cd3115 	strb	r3, [sp, #277]
  59cc2c:	eb0fa87d 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59cc30:	e5ddc114 	ldrb	ip, [sp, #276]
  59cc34:	e3a01007 	mov	r1, #7	; 0x7
  59cc38:	e59f29c8 	ldr	r2, [pc, #2504]	; 59d608 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc14>
  59cc3c:	e6af307c 	sxtb	r3, ip
  59cc40:	e08f2002 	add	r2, pc, r2
  59cc44:	e3730001 	cmn	r3, #1	; 0x1
  59cc48:	12880001 	addne	r0, r8, #1	; 0x1
  59cc4c:	059d0120 	ldreq	r0, [sp, #288]
  59cc50:	eb0fb5d6 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59cc54:	e59d3124 	ldr	r3, [sp, #292]
  59cc58:	e3e02000 	mvn	r2, #0	; 0x0
  59cc5c:	e30feef0 	movw	lr, #65264	; 0xfef0
  59cc60:	e7d73012 	bfi	r3, r2, #0, #24
  59cc64:	e58d3124 	str	r3, [sp, #292]
  59cc68:	e34fefff 	movt	lr, #65535	; 0xffff
  59cc6c:	e28dce1e 	add	ip, sp, #480	; 0x1e0
  59cc70:	e1a03c23 	lsr	r3, r3, #24
  59cc74:	e1a02007 	mov	r2, r7
  59cc78:	e7c0301f 	bfc	r3, #0, #1
  59cc7c:	e5cd3127 	strb	r3, [sp, #295]
  59cc80:	e7960005 	ldr	r0, [r6, r5]
  59cc84:	ed907a05 	flds	s14, [r0, #20]
  59cc88:	eeb87bc7 	fsitod	d7, s14
  59cc8c:	e3a00002 	mov	r0, #2	; 0x2
  59cc90:	e5cd004c 	strb	r0, [sp, #76]
  59cc94:	e3a00000 	mov	r0, #0	; 0x0
  59cc98:	e5cd004d 	strb	r0, [sp, #77]
  59cc9c:	e2873004 	add	r3, r7, #4	; 0x4
  59cca0:	ec510b17 	vmov	r0, r1, d7
  59cca4:	e18c00fe 	strd	r0, [ip, lr]
  59cca8:	e89b0003 	ldm	fp, {r0, r1}
  59ccac:	e8830003 	stm	r3, {r0, r1}
  59ccb0:	e1a01008 	mov	r1, r8
  59ccb4:	e1a00004 	mov	r0, r4
  59ccb8:	e12fff3a 	blx	sl
  59ccbc:	e1a00007 	mov	r0, r7
  59ccc0:	eb11ef00 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59ccc4:	e5dd0114 	ldrb	r0, [sp, #276]
  59ccc8:	e6af3070 	sxtb	r3, r0
  59cccc:	e3730001 	cmn	r3, #1	; 0x1
  59ccd0:	0a00022c 	beq	59d588 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xb94>
  59ccd4:	e5943000 	ldr	r3, [r4]
  59ccd8:	e28d8c01 	add	r8, sp, #256	; 0x100
  59ccdc:	e1a00008 	mov	r0, r8
  59cce0:	e3a01003 	mov	r1, #3	; 0x3
  59cce4:	e28d7040 	add	r7, sp, #64	; 0x40
  59cce8:	e593a01c 	ldr	sl, [r3, #28]
  59ccec:	e3a03001 	mov	r3, #1	; 0x1
  59ccf0:	e5cd3100 	strb	r3, [sp, #256]
  59ccf4:	e3a03000 	mov	r3, #0	; 0x0
  59ccf8:	e5cd3101 	strb	r3, [sp, #257]
  59ccfc:	eb0fa849 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59cd00:	e5dd1100 	ldrb	r1, [sp, #256]
  59cd04:	e59f2900 	ldr	r2, [pc, #2304]	; 59d60c <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc18>
  59cd08:	e6af3071 	sxtb	r3, r1
  59cd0c:	e08f2002 	add	r2, pc, r2
  59cd10:	e3730001 	cmn	r3, #1	; 0x1
  59cd14:	e3a01004 	mov	r1, #4	; 0x4
  59cd18:	12880001 	addne	r0, r8, #1	; 0x1
  59cd1c:	059d010c 	ldreq	r0, [sp, #268]
  59cd20:	eb0fb5a2 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59cd24:	e59d3110 	ldr	r3, [sp, #272]
  59cd28:	e3e02000 	mvn	r2, #0	; 0x0
  59cd2c:	e7d73012 	bfi	r3, r2, #0, #24
  59cd30:	e58d3110 	str	r3, [sp, #272]
  59cd34:	e1a03c23 	lsr	r3, r3, #24
  59cd38:	e7c0301f 	bfc	r3, #0, #1
  59cd3c:	e5cd3113 	strb	r3, [sp, #275]
  59cd40:	e7960005 	ldr	r0, [r6, r5]
  59cd44:	ebfc7440 	bl	4b9e4c <_ZNK8ShopItem14getDescriptionEv>
  59cd48:	e1a01000 	mov	r1, r0
  59cd4c:	e59d0000 	ldr	r0, [sp]
  59cd50:	ebfe1dfc 	bl	524548 <_ZNK13StringManager9getStringEi>
  59cd54:	e3a03000 	mov	r3, #0	; 0x0
  59cd58:	e5cd3041 	strb	r3, [sp, #65]
  59cd5c:	e5cd3040 	strb	r3, [sp, #64]
  59cd60:	e1a01000 	mov	r1, r0
  59cd64:	e1a00007 	mov	r0, r7
  59cd68:	eb11f14f 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59cd6c:	e1a02007 	mov	r2, r7
  59cd70:	e1a01008 	mov	r1, r8
  59cd74:	e1a00004 	mov	r0, r4
  59cd78:	e12fff3a 	blx	sl
  59cd7c:	e1a00007 	mov	r0, r7
  59cd80:	eb11eed0 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59cd84:	e5dd2100 	ldrb	r2, [sp, #256]
  59cd88:	e6af3072 	sxtb	r3, r2
  59cd8c:	e3730001 	cmn	r3, #1	; 0x1
  59cd90:	0a0001f8 	beq	59d578 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xb84>
  59cd94:	e5943000 	ldr	r3, [r4]
  59cd98:	e28d80ec 	add	r8, sp, #236	; 0xec
  59cd9c:	e1a00008 	mov	r0, r8
  59cda0:	e3a01007 	mov	r1, #7	; 0x7
  59cda4:	e28d7034 	add	r7, sp, #52	; 0x34
  59cda8:	e593a01c 	ldr	sl, [r3, #28]
  59cdac:	e3a03001 	mov	r3, #1	; 0x1
  59cdb0:	e5cd30ec 	strb	r3, [sp, #236]
  59cdb4:	e3a03000 	mov	r3, #0	; 0x0
  59cdb8:	e5cd30ed 	strb	r3, [sp, #237]
  59cdbc:	eb0fa819 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59cdc0:	e1dd3edc 	ldrsb	r3, [sp, #236]
  59cdc4:	e3a01008 	mov	r1, #8	; 0x8
  59cdc8:	e59f2840 	ldr	r2, [pc, #2112]	; 59d610 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc1c>
  59cdcc:	e3730001 	cmn	r3, #1	; 0x1
  59cdd0:	12880001 	addne	r0, r8, #1	; 0x1
  59cdd4:	e08f2002 	add	r2, pc, r2
  59cdd8:	059d00f8 	ldreq	r0, [sp, #248]
  59cddc:	eb0fb573 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59cde0:	e59d30fc 	ldr	r3, [sp, #252]
  59cde4:	e3e02000 	mvn	r2, #0	; 0x0
  59cde8:	e7d73012 	bfi	r3, r2, #0, #24
  59cdec:	e58d30fc 	str	r3, [sp, #252]
  59cdf0:	e1a03c23 	lsr	r3, r3, #24
  59cdf4:	e7c0301f 	bfc	r3, #0, #1
  59cdf8:	e5cd30ff 	strb	r3, [sp, #255]
  59cdfc:	ebfb1026 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  59ce00:	e7963005 	ldr	r3, [r6, r5]
  59ce04:	e5931004 	ldr	r1, [r3, #4]
  59ce08:	ebfb1b90 	bl	463c50 <_ZNK12StoryManager31GetLevelThatUnlockCarRentalItemEi>
  59ce0c:	e30feef0 	movw	lr, #65264	; 0xfef0
  59ce10:	e34fefff 	movt	lr, #65535	; 0xffff
  59ce14:	e28dce1e 	add	ip, sp, #480	; 0x1e0
  59ce18:	e3a03002 	mov	r3, #2	; 0x2
  59ce1c:	e5cd3034 	strb	r3, [sp, #52]
  59ce20:	e3a03000 	mov	r3, #0	; 0x0
  59ce24:	e5cd3035 	strb	r3, [sp, #53]
  59ce28:	e2873004 	add	r3, r7, #4	; 0x4
  59ce2c:	e1a02007 	mov	r2, r7
  59ce30:	e2800001 	add	r0, r0, #1	; 0x1
  59ce34:	ee070a10 	fmsr	s14, r0
  59ce38:	eeb87bc7 	fsitod	d7, s14
  59ce3c:	ec510b17 	vmov	r0, r1, d7
  59ce40:	e18c00fe 	strd	r0, [ip, lr]
  59ce44:	e89b0003 	ldm	fp, {r0, r1}
  59ce48:	e8830003 	stm	r3, {r0, r1}
  59ce4c:	e1a01008 	mov	r1, r8
  59ce50:	e1a00004 	mov	r0, r4
  59ce54:	e12fff3a 	blx	sl
  59ce58:	e1a00007 	mov	r0, r7
  59ce5c:	eb11ee99 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59ce60:	e1dd3edc 	ldrsb	r3, [sp, #236]
  59ce64:	e3730001 	cmn	r3, #1	; 0x1
  59ce68:	0a0001be 	beq	59d568 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xb74>
  59ce6c:	e5943000 	ldr	r3, [r4]
  59ce70:	e28d70d8 	add	r7, sp, #216	; 0xd8
  59ce74:	e1a00007 	mov	r0, r7
  59ce78:	e3a0100b 	mov	r1, #11	; 0xb
  59ce7c:	e28d8028 	add	r8, sp, #40	; 0x28
  59ce80:	e593a01c 	ldr	sl, [r3, #28]
  59ce84:	e3a03001 	mov	r3, #1	; 0x1
  59ce88:	e5cd30d8 	strb	r3, [sp, #216]
  59ce8c:	e3a03000 	mov	r3, #0	; 0x0
  59ce90:	e5cd30d9 	strb	r3, [sp, #217]
  59ce94:	eb0fa7e3 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59ce98:	e5dd30d8 	ldrb	r3, [sp, #216]
  59ce9c:	e3a0100c 	mov	r1, #12	; 0xc
  59cea0:	e59f276c 	ldr	r2, [pc, #1900]	; 59d614 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc20>
  59cea4:	e35300ff 	cmp	r3, #255	; 0xff
  59cea8:	12870001 	addne	r0, r7, #1	; 0x1
  59ceac:	e08f2002 	add	r2, pc, r2
  59ceb0:	059d00e4 	ldreq	r0, [sp, #228]
  59ceb4:	eb0fb53d 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59ceb8:	e59d30e8 	ldr	r3, [sp, #232]
  59cebc:	e3e02000 	mvn	r2, #0	; 0x0
  59cec0:	e1a01007 	mov	r1, r7
  59cec4:	e7d73012 	bfi	r3, r2, #0, #24
  59cec8:	e58d30e8 	str	r3, [sp, #232]
  59cecc:	e1a02008 	mov	r2, r8
  59ced0:	e3a0c001 	mov	ip, #1	; 0x1
  59ced4:	e1a03c23 	lsr	r3, r3, #24
  59ced8:	e1a00004 	mov	r0, r4
  59cedc:	e7c0301f 	bfc	r3, #0, #1
  59cee0:	e5cd30eb 	strb	r3, [sp, #235]
  59cee4:	e7963005 	ldr	r3, [r6, r5]
  59cee8:	e5d33028 	ldrb	r3, [r3, #40]
  59ceec:	e5cdc028 	strb	ip, [sp, #40]
  59cef0:	e3a0c000 	mov	ip, #0	; 0x0
  59cef4:	e5cdc029 	strb	ip, [sp, #41]
  59cef8:	e5cd302c 	strb	r3, [sp, #44]
  59cefc:	e12fff3a 	blx	sl
  59cf00:	e1a00008 	mov	r0, r8
  59cf04:	eb11ee6f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59cf08:	e5dd30d8 	ldrb	r3, [sp, #216]
  59cf0c:	e35300ff 	cmp	r3, #255	; 0xff
  59cf10:	0a000190 	beq	59d558 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xb64>
  59cf14:	e28d40c4 	add	r4, sp, #196	; 0xc4
  59cf18:	e59d000c 	ldr	r0, [sp, #12]
  59cf1c:	e1a01004 	mov	r1, r4
  59cf20:	e2855004 	add	r5, r5, #4	; 0x4
  59cf24:	eb0f8891 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59cf28:	e1a00004 	mov	r0, r4
  59cf2c:	eb11ee65 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59cf30:	e59d0008 	ldr	r0, [sp, #8]
  59cf34:	e5902004 	ldr	r2, [r0, #4]
  59cf38:	e0863005 	add	r3, r6, r5
  59cf3c:	e1520003 	cmp	r2, r3
  59cf40:	0a00019c 	beq	59d5b8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xbc4>
  59cf44:	e3a01000 	mov	r1, #0	; 0x0
  59cf48:	e3a0003c 	mov	r0, #60	; 0x3c
  59cf4c:	eb0fa743 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  59cf50:	e3a01000 	mov	r1, #0	; 0x0
  59cf54:	e1a04000 	mov	r4, r0
  59cf58:	eb10b6d2 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  59cf5c:	e3540000 	cmp	r4, #0	; 0x0
  59cf60:	e3a03005 	mov	r3, #5	; 0x5
  59cf64:	e58d40c8 	str	r4, [sp, #200]
  59cf68:	e5cd30c4 	strb	r3, [sp, #196]
  59cf6c:	e3a03000 	mov	r3, #0	; 0x0
  59cf70:	e5cd30c5 	strb	r3, [sp, #197]
  59cf74:	0a000001 	beq	59cf80 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x58c>
  59cf78:	e1a00004 	mov	r0, r4
  59cf7c:	eb0fb345 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  59cf80:	e59dc004 	ldr	ip, [sp, #4]
  59cf84:	e28d8f72 	add	r8, sp, #456	; 0x1c8
  59cf88:	e59d3010 	ldr	r3, [sp, #16]
  59cf8c:	e3a01002 	mov	r1, #2	; 0x2
  59cf90:	e1a00008 	mov	r0, r8
  59cf94:	e28db0d0 	add	fp, sp, #208	; 0xd0
  59cf98:	e28d70b8 	add	r7, sp, #184	; 0xb8
  59cf9c:	e79c2003 	ldr	r2, [ip, r3]
  59cfa0:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  59cfa4:	e3403001 	movt	r3, #1	; 0x1
  59cfa8:	e594c000 	ldr	ip, [r4]
  59cfac:	e5922000 	ldr	r2, [r2]
  59cfb0:	e59ca01c 	ldr	sl, [ip, #28]
  59cfb4:	e7923003 	ldr	r3, [r2, r3]
  59cfb8:	e58d3000 	str	r3, [sp]
  59cfbc:	e3a03001 	mov	r3, #1	; 0x1
  59cfc0:	e5cd31c8 	strb	r3, [sp, #456]
  59cfc4:	e3a03000 	mov	r3, #0	; 0x0
  59cfc8:	e5cd31c9 	strb	r3, [sp, #457]
  59cfcc:	eb0fa795 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59cfd0:	e5dd01c8 	ldrb	r0, [sp, #456]
  59cfd4:	e3a01003 	mov	r1, #3	; 0x3
  59cfd8:	e59d2014 	ldr	r2, [sp, #20]
  59cfdc:	e6af3070 	sxtb	r3, r0
  59cfe0:	e3730001 	cmn	r3, #1	; 0x1
  59cfe4:	12880001 	addne	r0, r8, #1	; 0x1
  59cfe8:	059d01d4 	ldreq	r0, [sp, #468]
  59cfec:	eb0fb4ef 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59cff0:	e59d31d8 	ldr	r3, [sp, #472]
  59cff4:	e3e02000 	mvn	r2, #0	; 0x0
  59cff8:	e30feef0 	movw	lr, #65264	; 0xfef0
  59cffc:	e7d73012 	bfi	r3, r2, #0, #24
  59d000:	e58d31d8 	str	r3, [sp, #472]
  59d004:	e34fefff 	movt	lr, #65535	; 0xffff
  59d008:	e28dce1e 	add	ip, sp, #480	; 0x1e0
  59d00c:	e1a03c23 	lsr	r3, r3, #24
  59d010:	e1a02007 	mov	r2, r7
  59d014:	e7c0301f 	bfc	r3, #0, #1
  59d018:	e5cd31db 	strb	r3, [sp, #475]
  59d01c:	e7960005 	ldr	r0, [r6, r5]
  59d020:	ed907a03 	flds	s14, [r0, #12]
  59d024:	eeb87bc7 	fsitod	d7, s14
  59d028:	e3a00002 	mov	r0, #2	; 0x2
  59d02c:	e5cd00b8 	strb	r0, [sp, #184]
  59d030:	e3a00000 	mov	r0, #0	; 0x0
  59d034:	e5cd00b9 	strb	r0, [sp, #185]
  59d038:	e2873004 	add	r3, r7, #4	; 0x4
  59d03c:	ec510b17 	vmov	r0, r1, d7
  59d040:	e18c00fe 	strd	r0, [ip, lr]
  59d044:	e89b0003 	ldm	fp, {r0, r1}
  59d048:	e8830003 	stm	r3, {r0, r1}
  59d04c:	e1a01008 	mov	r1, r8
  59d050:	e1a00004 	mov	r0, r4
  59d054:	e12fff3a 	blx	sl
  59d058:	e1a00007 	mov	r0, r7
  59d05c:	eb11ee19 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59d060:	e5dd01c8 	ldrb	r0, [sp, #456]
  59d064:	e6af3070 	sxtb	r3, r0
  59d068:	e3730001 	cmn	r3, #1	; 0x1
  59d06c:	0a000135 	beq	59d548 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xb54>
  59d070:	e5943000 	ldr	r3, [r4]
  59d074:	e28d8f6d 	add	r8, sp, #436	; 0x1b4
  59d078:	e1a00008 	mov	r0, r8
  59d07c:	e3a01004 	mov	r1, #4	; 0x4
  59d080:	e28d70ac 	add	r7, sp, #172	; 0xac
  59d084:	e593a01c 	ldr	sl, [r3, #28]
  59d088:	e3a03001 	mov	r3, #1	; 0x1
  59d08c:	e5cd31b4 	strb	r3, [sp, #436]
  59d090:	e3a03000 	mov	r3, #0	; 0x0
  59d094:	e5cd31b5 	strb	r3, [sp, #437]
  59d098:	eb0fa762 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59d09c:	e5dd11b4 	ldrb	r1, [sp, #436]
  59d0a0:	e59d2018 	ldr	r2, [sp, #24]
  59d0a4:	e6af3071 	sxtb	r3, r1
  59d0a8:	e3a01005 	mov	r1, #5	; 0x5
  59d0ac:	e3730001 	cmn	r3, #1	; 0x1
  59d0b0:	12880001 	addne	r0, r8, #1	; 0x1
  59d0b4:	059d01c0 	ldreq	r0, [sp, #448]
  59d0b8:	eb0fb4bc 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59d0bc:	e59d31c4 	ldr	r3, [sp, #452]
  59d0c0:	e3e02000 	mvn	r2, #0	; 0x0
  59d0c4:	e59d0000 	ldr	r0, [sp]
  59d0c8:	e7d73012 	bfi	r3, r2, #0, #24
  59d0cc:	e58d31c4 	str	r3, [sp, #452]
  59d0d0:	e1a03c23 	lsr	r3, r3, #24
  59d0d4:	e7c0301f 	bfc	r3, #0, #1
  59d0d8:	e5cd31c7 	strb	r3, [sp, #455]
  59d0dc:	e7963005 	ldr	r3, [r6, r5]
  59d0e0:	e5931004 	ldr	r1, [r3, #4]
  59d0e4:	ebfe1d17 	bl	524548 <_ZNK13StringManager9getStringEi>
  59d0e8:	e3a03000 	mov	r3, #0	; 0x0
  59d0ec:	e5cd30ad 	strb	r3, [sp, #173]
  59d0f0:	e5cd30ac 	strb	r3, [sp, #172]
  59d0f4:	e1a01000 	mov	r1, r0
  59d0f8:	e1a00007 	mov	r0, r7
  59d0fc:	eb11f06a 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59d100:	e1a02007 	mov	r2, r7
  59d104:	e1a01008 	mov	r1, r8
  59d108:	e1a00004 	mov	r0, r4
  59d10c:	e12fff3a 	blx	sl
  59d110:	e1a00007 	mov	r0, r7
  59d114:	eb11edeb 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59d118:	e5dd21b4 	ldrb	r2, [sp, #436]
  59d11c:	e6af3072 	sxtb	r3, r2
  59d120:	e3730001 	cmn	r3, #1	; 0x1
  59d124:	0a000103 	beq	59d538 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xb44>
  59d128:	e5943000 	ldr	r3, [r4]
  59d12c:	e28d8e1a 	add	r8, sp, #416	; 0x1a0
  59d130:	e1a00008 	mov	r0, r8
  59d134:	e3a0100a 	mov	r1, #10	; 0xa
  59d138:	e28d70a0 	add	r7, sp, #160	; 0xa0
  59d13c:	e593a01c 	ldr	sl, [r3, #28]
  59d140:	e3a03001 	mov	r3, #1	; 0x1
  59d144:	e5cd31a0 	strb	r3, [sp, #416]
  59d148:	e3a03000 	mov	r3, #0	; 0x0
  59d14c:	e5cd31a1 	strb	r3, [sp, #417]
  59d150:	eb0fa734 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59d154:	e5ddc1a0 	ldrb	ip, [sp, #416]
  59d158:	e3a0100b 	mov	r1, #11	; 0xb
  59d15c:	e59d201c 	ldr	r2, [sp, #28]
  59d160:	e6af307c 	sxtb	r3, ip
  59d164:	e3730001 	cmn	r3, #1	; 0x1
  59d168:	12880001 	addne	r0, r8, #1	; 0x1
  59d16c:	059d01ac 	ldreq	r0, [sp, #428]
  59d170:	eb0fb48e 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59d174:	e59d11b0 	ldr	r1, [sp, #432]
  59d178:	e3e02000 	mvn	r2, #0	; 0x0
  59d17c:	e3a03001 	mov	r3, #1	; 0x1
  59d180:	e7d71012 	bfi	r1, r2, #0, #24
  59d184:	e58d11b0 	str	r1, [sp, #432]
  59d188:	e3a02000 	mov	r2, #0	; 0x0
  59d18c:	e59d0000 	ldr	r0, [sp]
  59d190:	e1a01c21 	lsr	r1, r1, #24
  59d194:	e7c0101f 	bfc	r1, #0, #1
  59d198:	e5cd11b3 	strb	r1, [sp, #435]
  59d19c:	e7961005 	ldr	r1, [r6, r5]
  59d1a0:	e5911008 	ldr	r1, [r1, #8]
  59d1a4:	ebfe1d96 	bl	524804 <_ZNK13StringManager12formatAmountEibb>
  59d1a8:	e3a03000 	mov	r3, #0	; 0x0
  59d1ac:	e5cd30a1 	strb	r3, [sp, #161]
  59d1b0:	e5cd30a0 	strb	r3, [sp, #160]
  59d1b4:	e1a01000 	mov	r1, r0
  59d1b8:	e1a00007 	mov	r0, r7
  59d1bc:	eb11f03a 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59d1c0:	e1a01008 	mov	r1, r8
  59d1c4:	e1a02007 	mov	r2, r7
  59d1c8:	e1a00004 	mov	r0, r4
  59d1cc:	e12fff3a 	blx	sl
  59d1d0:	e1a00007 	mov	r0, r7
  59d1d4:	eb11edbb 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59d1d8:	e5dd01a0 	ldrb	r0, [sp, #416]
  59d1dc:	e6af3070 	sxtb	r3, r0
  59d1e0:	e3730001 	cmn	r3, #1	; 0x1
  59d1e4:	0a0000cf 	beq	59d528 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xb34>
  59d1e8:	e5943000 	ldr	r3, [r4]
  59d1ec:	e28d8f63 	add	r8, sp, #396	; 0x18c
  59d1f0:	e1a00008 	mov	r0, r8
  59d1f4:	e3a0100a 	mov	r1, #10	; 0xa
  59d1f8:	e28d7094 	add	r7, sp, #148	; 0x94
  59d1fc:	e593a01c 	ldr	sl, [r3, #28]
  59d200:	e3a03001 	mov	r3, #1	; 0x1
  59d204:	e5cd318c 	strb	r3, [sp, #396]
  59d208:	e3a03000 	mov	r3, #0	; 0x0
  59d20c:	e5cd318d 	strb	r3, [sp, #397]
  59d210:	eb0fa704 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59d214:	e5dd118c 	ldrb	r1, [sp, #396]
  59d218:	e59d2020 	ldr	r2, [sp, #32]
  59d21c:	e6af3071 	sxtb	r3, r1
  59d220:	e3a0100b 	mov	r1, #11	; 0xb
  59d224:	e3730001 	cmn	r3, #1	; 0x1
  59d228:	12880001 	addne	r0, r8, #1	; 0x1
  59d22c:	059d0198 	ldreq	r0, [sp, #408]
  59d230:	eb0fb45e 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59d234:	e59d319c 	ldr	r3, [sp, #412]
  59d238:	e3e02000 	mvn	r2, #0	; 0x0
  59d23c:	e30feef0 	movw	lr, #65264	; 0xfef0
  59d240:	e7d73012 	bfi	r3, r2, #0, #24
  59d244:	e58d319c 	str	r3, [sp, #412]
  59d248:	e34fefff 	movt	lr, #65535	; 0xffff
  59d24c:	e28dce1e 	add	ip, sp, #480	; 0x1e0
  59d250:	e1a03c23 	lsr	r3, r3, #24
  59d254:	e1a02007 	mov	r2, r7
  59d258:	e7c0301f 	bfc	r3, #0, #1
  59d25c:	e5cd319f 	strb	r3, [sp, #415]
  59d260:	e7960005 	ldr	r0, [r6, r5]
  59d264:	ed907a02 	flds	s14, [r0, #8]
  59d268:	eeb87bc7 	fsitod	d7, s14
  59d26c:	e3a00002 	mov	r0, #2	; 0x2
  59d270:	e5cd0094 	strb	r0, [sp, #148]
  59d274:	e3a00000 	mov	r0, #0	; 0x0
  59d278:	e5cd0095 	strb	r0, [sp, #149]
  59d27c:	e2873004 	add	r3, r7, #4	; 0x4
  59d280:	ec510b17 	vmov	r0, r1, d7
  59d284:	e18c00fe 	strd	r0, [ip, lr]
  59d288:	e89b0003 	ldm	fp, {r0, r1}
  59d28c:	e8830003 	stm	r3, {r0, r1}
  59d290:	e1a01008 	mov	r1, r8
  59d294:	e1a00004 	mov	r0, r4
  59d298:	e12fff3a 	blx	sl
  59d29c:	e1a00007 	mov	r0, r7
  59d2a0:	eb11ed88 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59d2a4:	e5dd018c 	ldrb	r0, [sp, #396]
  59d2a8:	e6af3070 	sxtb	r3, r0
  59d2ac:	e3730001 	cmn	r3, #1	; 0x1
  59d2b0:	0a000098 	beq	59d518 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xb24>
  59d2b4:	e5943000 	ldr	r3, [r4]
  59d2b8:	e28d7f5e 	add	r7, sp, #376	; 0x178
  59d2bc:	e1a00007 	mov	r0, r7
  59d2c0:	e3a01008 	mov	r1, #8	; 0x8
  59d2c4:	e28d8088 	add	r8, sp, #136	; 0x88
  59d2c8:	e593a01c 	ldr	sl, [r3, #28]
  59d2cc:	e3a03001 	mov	r3, #1	; 0x1
  59d2d0:	e5cd3178 	strb	r3, [sp, #376]
  59d2d4:	e3a03000 	mov	r3, #0	; 0x0
  59d2d8:	e5cd3179 	strb	r3, [sp, #377]
  59d2dc:	eb0fa6d1 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59d2e0:	e5dd1178 	ldrb	r1, [sp, #376]
  59d2e4:	e59f232c 	ldr	r2, [pc, #812]	; 59d618 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc24>
  59d2e8:	e6af3071 	sxtb	r3, r1
  59d2ec:	e08f2002 	add	r2, pc, r2
  59d2f0:	e3730001 	cmn	r3, #1	; 0x1
  59d2f4:	e3a01009 	mov	r1, #9	; 0x9
  59d2f8:	12870001 	addne	r0, r7, #1	; 0x1
  59d2fc:	059d0184 	ldreq	r0, [sp, #388]
  59d300:	eb0fb42a 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59d304:	e59d3188 	ldr	r3, [sp, #392]
  59d308:	e3e02000 	mvn	r2, #0	; 0x0
  59d30c:	e1a01009 	mov	r1, r9
  59d310:	e7d73012 	bfi	r3, r2, #0, #24
  59d314:	e58d3188 	str	r3, [sp, #392]
  59d318:	e1a03c23 	lsr	r3, r3, #24
  59d31c:	e7c0301f 	bfc	r3, #0, #1
  59d320:	e5cd318b 	strb	r3, [sp, #395]
  59d324:	e7963005 	ldr	r3, [r6, r5]
  59d328:	e1a00003 	mov	r0, r3
  59d32c:	e5933000 	ldr	r3, [r3]
  59d330:	e1a0e00f 	mov	lr, pc
  59d334:	e593f00c 	ldr	pc, [r3, #12]
  59d338:	e1a02008 	mov	r2, r8
  59d33c:	e1a01007 	mov	r1, r7
  59d340:	e3a03001 	mov	r3, #1	; 0x1
  59d344:	e5cd3088 	strb	r3, [sp, #136]
  59d348:	e3a03000 	mov	r3, #0	; 0x0
  59d34c:	e5cd3089 	strb	r3, [sp, #137]
  59d350:	e5cd008c 	strb	r0, [sp, #140]
  59d354:	e1a00004 	mov	r0, r4
  59d358:	e12fff3a 	blx	sl
  59d35c:	e1a00008 	mov	r0, r8
  59d360:	eb11ed58 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59d364:	e5dd2178 	ldrb	r2, [sp, #376]
  59d368:	e6af3072 	sxtb	r3, r2
  59d36c:	e3730001 	cmn	r3, #1	; 0x1
  59d370:	0a000064 	beq	59d508 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xb14>
  59d374:	e5943000 	ldr	r3, [r4]
  59d378:	e28d7f59 	add	r7, sp, #356	; 0x164
  59d37c:	e1a00007 	mov	r0, r7
  59d380:	e3a0100a 	mov	r1, #10	; 0xa
  59d384:	e28d807c 	add	r8, sp, #124	; 0x7c
  59d388:	e593a01c 	ldr	sl, [r3, #28]
  59d38c:	e3a03001 	mov	r3, #1	; 0x1
  59d390:	e5cd3164 	strb	r3, [sp, #356]
  59d394:	e3a03000 	mov	r3, #0	; 0x0
  59d398:	e5cd3165 	strb	r3, [sp, #357]
  59d39c:	eb0fa6a1 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59d3a0:	e5ddc164 	ldrb	ip, [sp, #356]
  59d3a4:	e3a0100b 	mov	r1, #11	; 0xb
  59d3a8:	e59f226c 	ldr	r2, [pc, #620]	; 59d61c <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc28>
  59d3ac:	e6af307c 	sxtb	r3, ip
  59d3b0:	e08f2002 	add	r2, pc, r2
  59d3b4:	e3730001 	cmn	r3, #1	; 0x1
  59d3b8:	12870001 	addne	r0, r7, #1	; 0x1
  59d3bc:	059d0170 	ldreq	r0, [sp, #368]
  59d3c0:	eb0fb3fa 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59d3c4:	e59d3174 	ldr	r3, [sp, #372]
  59d3c8:	e3e02000 	mvn	r2, #0	; 0x0
  59d3cc:	e1a01009 	mov	r1, r9
  59d3d0:	e7d73012 	bfi	r3, r2, #0, #24
  59d3d4:	e58d3174 	str	r3, [sp, #372]
  59d3d8:	e1a03c23 	lsr	r3, r3, #24
  59d3dc:	e7c0301f 	bfc	r3, #0, #1
  59d3e0:	e5cd3177 	strb	r3, [sp, #375]
  59d3e4:	e7963005 	ldr	r3, [r6, r5]
  59d3e8:	e1a00003 	mov	r0, r3
  59d3ec:	e5933000 	ldr	r3, [r3]
  59d3f0:	e1a0e00f 	mov	lr, pc
  59d3f4:	e593f018 	ldr	pc, [r3, #24]
  59d3f8:	e1a01007 	mov	r1, r7
  59d3fc:	e1a02008 	mov	r2, r8
  59d400:	e3a03001 	mov	r3, #1	; 0x1
  59d404:	e5cd307c 	strb	r3, [sp, #124]
  59d408:	e3a03000 	mov	r3, #0	; 0x0
  59d40c:	e5cd307d 	strb	r3, [sp, #125]
  59d410:	e5cd0080 	strb	r0, [sp, #128]
  59d414:	e1a00004 	mov	r0, r4
  59d418:	e12fff3a 	blx	sl
  59d41c:	e1a00008 	mov	r0, r8
  59d420:	eb11ed28 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59d424:	e5dd0164 	ldrb	r0, [sp, #356]
  59d428:	e6af3070 	sxtb	r3, r0
  59d42c:	e3730001 	cmn	r3, #1	; 0x1
  59d430:	0a000030 	beq	59d4f8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xb04>
  59d434:	e599367c 	ldr	r3, [r9, #1660]
  59d438:	e3530000 	cmp	r3, #0	; 0x0
  59d43c:	aafffd90 	bge	59ca84 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x90>
  59d440:	e5943000 	ldr	r3, [r4]
  59d444:	e28d7e15 	add	r7, sp, #336	; 0x150
  59d448:	e1a00007 	mov	r0, r7
  59d44c:	e3a01005 	mov	r1, #5	; 0x5
  59d450:	e28d8070 	add	r8, sp, #112	; 0x70
  59d454:	e593a01c 	ldr	sl, [r3, #28]
  59d458:	e3a03001 	mov	r3, #1	; 0x1
  59d45c:	e5cd3150 	strb	r3, [sp, #336]
  59d460:	e3a03000 	mov	r3, #0	; 0x0
  59d464:	e5cd3151 	strb	r3, [sp, #337]
  59d468:	eb0fa66e 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59d46c:	e5dd1150 	ldrb	r1, [sp, #336]
  59d470:	e59f21a8 	ldr	r2, [pc, #424]	; 59d620 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xc2c>
  59d474:	e6af3071 	sxtb	r3, r1
  59d478:	e08f2002 	add	r2, pc, r2
  59d47c:	e3730001 	cmn	r3, #1	; 0x1
  59d480:	e3a01006 	mov	r1, #6	; 0x6
  59d484:	12870001 	addne	r0, r7, #1	; 0x1
  59d488:	059d015c 	ldreq	r0, [sp, #348]
  59d48c:	eb0fb3c7 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59d490:	e59d3160 	ldr	r3, [sp, #352]
  59d494:	e3e02000 	mvn	r2, #0	; 0x0
  59d498:	e1a01007 	mov	r1, r7
  59d49c:	e7d73012 	bfi	r3, r2, #0, #24
  59d4a0:	e58d3160 	str	r3, [sp, #352]
  59d4a4:	e3a02000 	mov	r2, #0	; 0x0
  59d4a8:	e1a00004 	mov	r0, r4
  59d4ac:	e1a03c23 	lsr	r3, r3, #24
  59d4b0:	e5cd2074 	strb	r2, [sp, #116]
  59d4b4:	e5cd2071 	strb	r2, [sp, #113]
  59d4b8:	e7c0301f 	bfc	r3, #0, #1
  59d4bc:	e1a02008 	mov	r2, r8
  59d4c0:	e5cd3163 	strb	r3, [sp, #355]
  59d4c4:	e3a03001 	mov	r3, #1	; 0x1
  59d4c8:	e5cd3070 	strb	r3, [sp, #112]
  59d4cc:	e12fff3a 	blx	sl
  59d4d0:	e1a00008 	mov	r0, r8
  59d4d4:	eb11ecfb 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59d4d8:	e5dd2150 	ldrb	r2, [sp, #336]
  59d4dc:	e6af3072 	sxtb	r3, r2
  59d4e0:	e3730001 	cmn	r3, #1	; 0x1
  59d4e4:	1afffd96 	bne	59cb44 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x150>
  59d4e8:	e59d015c 	ldr	r0, [sp, #348]
  59d4ec:	e59d1158 	ldr	r1, [sp, #344]
  59d4f0:	eb0fa5b3 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d4f4:	eafffd92 	b	59cb44 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x150>
  59d4f8:	e59d0170 	ldr	r0, [sp, #368]
  59d4fc:	e59d116c 	ldr	r1, [sp, #364]
  59d500:	eb0fa5af 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d504:	eaffffca 	b	59d434 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xa40>
  59d508:	e59d0184 	ldr	r0, [sp, #388]
  59d50c:	e59d1180 	ldr	r1, [sp, #384]
  59d510:	eb0fa5ab 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d514:	eaffff96 	b	59d374 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x980>
  59d518:	e59d0198 	ldr	r0, [sp, #408]
  59d51c:	e59d1194 	ldr	r1, [sp, #404]
  59d520:	eb0fa5a7 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d524:	eaffff62 	b	59d2b4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x8c0>
  59d528:	e59d01ac 	ldr	r0, [sp, #428]
  59d52c:	e59d11a8 	ldr	r1, [sp, #424]
  59d530:	eb0fa5a3 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d534:	eaffff2b 	b	59d1e8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x7f4>
  59d538:	e59d01c0 	ldr	r0, [sp, #448]
  59d53c:	e59d11bc 	ldr	r1, [sp, #444]
  59d540:	eb0fa59f 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d544:	eafffef7 	b	59d128 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x734>
  59d548:	e59d01d4 	ldr	r0, [sp, #468]
  59d54c:	e59d11d0 	ldr	r1, [sp, #464]
  59d550:	eb0fa59b 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d554:	eafffec5 	b	59d070 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x67c>
  59d558:	e59d00e4 	ldr	r0, [sp, #228]
  59d55c:	e59d10e0 	ldr	r1, [sp, #224]
  59d560:	eb0fa597 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d564:	eafffe6a 	b	59cf14 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x520>
  59d568:	e59d00f8 	ldr	r0, [sp, #248]
  59d56c:	e59d10f4 	ldr	r1, [sp, #244]
  59d570:	eb0fa593 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d574:	eafffe3c 	b	59ce6c <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x478>
  59d578:	e59d010c 	ldr	r0, [sp, #268]
  59d57c:	e59d1108 	ldr	r1, [sp, #264]
  59d580:	eb0fa58f 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d584:	eafffe02 	b	59cd94 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x3a0>
  59d588:	e59d0120 	ldr	r0, [sp, #288]
  59d58c:	e59d111c 	ldr	r1, [sp, #284]
  59d590:	eb0fa58b 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d594:	eafffdce 	b	59ccd4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x2e0>
  59d598:	e59d0134 	ldr	r0, [sp, #308]
  59d59c:	e59d1130 	ldr	r1, [sp, #304]
  59d5a0:	eb0fa587 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d5a4:	eafffd96 	b	59cc04 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x210>
  59d5a8:	e59d0148 	ldr	r0, [sp, #328]
  59d5ac:	e59d1144 	ldr	r1, [sp, #324]
  59d5b0:	eb0fa583 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59d5b4:	eafffd62 	b	59cb44 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0x150>
  59d5b8:	e59d2004 	ldr	r2, [sp, #4]
  59d5bc:	e59d1024 	ldr	r1, [sp, #36]
  59d5c0:	e7923001 	ldr	r3, [r2, r1]
  59d5c4:	e59d21dc 	ldr	r2, [sp, #476]
  59d5c8:	e5933000 	ldr	r3, [r3]
  59d5cc:	e1520003 	cmp	r2, r3
  59d5d0:	1a000001 	bne	59d5dc <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE+0xbe8>
  59d5d4:	e28ddf79 	add	sp, sp, #484	; 0x1e4
  59d5d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  59d5dc:	ebf74d12 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  59d5e0:	008e8aa0 	.word	0x008e8aa0
  59d5e4:	00004038 	.word	0x00004038
  59d5e8:	000047e0 	.word	0x000047e0
  59d5ec:	00003748 	.word	0x00003748
  59d5f0:	0081027c 	.word	0x0081027c
  59d5f4:	0080fba4 	.word	0x0080fba4
  59d5f8:	007b31b0 	.word	0x007b31b0
  59d5fc:	007b3188 	.word	0x007b3188
  59d600:	007b3170 	.word	0x007b3170
  59d604:	007b30bc 	.word	0x007b30bc
  59d608:	007b3004 	.word	0x007b3004
  59d60c:	007c5050 	.word	0x007c5050
  59d610:	007b2e80 	.word	0x007b2e80
  59d614:	007b2db0 	.word	0x007b2db0
  59d618:	007b2920 	.word	0x007b2920
  59d61c:	007b2874 	.word	0x007b2874
  59d620:	007b27b8 	.word	0x007b27b8

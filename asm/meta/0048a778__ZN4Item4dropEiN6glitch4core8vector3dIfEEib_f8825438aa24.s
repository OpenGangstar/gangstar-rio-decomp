/* _ZN4Item4dropEiN6glitch4core8vector3dIfEEib
 * Item::drop(int, glitch::core::vector3d<float>, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15111
 * Address: 0x0048a778  Size: 0x388
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15111
 * Status: analysis listing
 */

0048a778 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>:
  48a778:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  48a77c:	ed2d8b02 	vstmdb	sp!, {d8}
  48a780:	e59f4370 	ldr	r4, [pc, #880]	; 48aaf8 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x380>
  48a784:	e35000cb 	cmp	r0, #203	; 0xcb
  48a788:	e24dd010 	sub	sp, sp, #16	; 0x10
  48a78c:	e08f4004 	add	r4, pc, r4
  48a790:	e1a05001 	mov	r5, r1
  48a794:	e1a07002 	mov	r7, r2
  48a798:	e1a0a003 	mov	sl, r3
  48a79c:	03a000cc 	moveq	r0, #204	; 0xcc
  48a7a0:	0a000012 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a7a4:	da000061 	ble	48a930 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1b8>
  48a7a8:	e3003146 	movw	r3, #326	; 0x146
  48a7ac:	e1500003 	cmp	r0, r3
  48a7b0:	03000147 	movweq	r0, #327	; 0x147
  48a7b4:	0a00000d 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a7b8:	da00007c 	ble	48a9b0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x238>
  48a7bc:	e3003191 	movw	r3, #401	; 0x191
  48a7c0:	e1500003 	cmp	r0, r3
  48a7c4:	03000192 	movweq	r0, #402	; 0x192
  48a7c8:	0a000008 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a7cc:	da0000a6 	ble	48aa6c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x2f4>
  48a7d0:	e3500e1a 	cmp	r0, #416	; 0x1a0
  48a7d4:	030001a2 	movweq	r0, #418	; 0x1a2
  48a7d8:	0a000004 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a7dc:	ca0000ba 	bgt	48aacc <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x354>
  48a7e0:	e300219a 	movw	r2, #410	; 0x19a
  48a7e4:	e300319b 	movw	r3, #411	; 0x19b
  48a7e8:	e1500002 	cmp	r0, r2
  48a7ec:	01a00003 	moveq	r0, r3
  48a7f0:	e59f8304 	ldr	r8, [pc, #772]	; 48aafc <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x384>
  48a7f4:	e1a01000 	mov	r1, r0
  48a7f8:	e7940008 	ldr	r0, [r4, r8]
  48a7fc:	eb054b2e 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  48a800:	e35a0000 	cmp	sl, #0	; 0x0
  48a804:	e1a06000 	mov	r6, r0
  48a808:	0a000063 	beq	48a99c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x224>
  48a80c:	eddf7ab6 	flds	s15, [pc, #728]
  48a810:	edcd7a03 	fsts	s15, [sp, #12]
  48a814:	edcd7a01 	fsts	s15, [sp, #4]
  48a818:	edcd7a02 	fsts	s15, [sp, #8]
  48a81c:	ebfb9b31 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  48a820:	e301a979 	movw	sl, #6521	; 0x1979
  48a824:	e340a28c 	movt	sl, #652	; 0x28c
  48a828:	e3a090c9 	mov	r9, #201	; 0xc9
  48a82c:	ed9f8aaf 	flds	s16, [pc, #700]
  48a830:	e0c2309a 	smull	r3, r2, sl, r0
  48a834:	e1a03fc0 	asr	r3, r0, #31
  48a838:	e06330c2 	rsb	r3, r3, r2, asr #1
  48a83c:	e0600399 	mls	r0, r9, r3, r0
  48a840:	e2400064 	sub	r0, r0, #100	; 0x64
  48a844:	ee070a90 	fmsr	s15, r0
  48a848:	eef87ae7 	fsitos	s15, s15
  48a84c:	ee677a88 	fmuls	s15, s15, s16
  48a850:	edcd7a01 	fsts	s15, [sp, #4]
  48a854:	ebfb9b23 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  48a858:	ed9d6a01 	flds	s12, [sp, #4]
  48a85c:	ed9d7a03 	flds	s14, [sp, #12]
  48a860:	e0ca309a 	smull	r3, sl, sl, r0
  48a864:	e1a03fc0 	asr	r3, r0, #31
  48a868:	e063a0ca 	rsb	sl, r3, sl, asr #1
  48a86c:	e0690a99 	mls	r9, r9, sl, r0
  48a870:	e2499064 	sub	r9, r9, #100	; 0x64
  48a874:	ee079a90 	fmsr	s15, r9
  48a878:	eef87ae7 	fsitos	s15, s15
  48a87c:	ee676a88 	fmuls	s13, s15, s16
  48a880:	ee667aa6 	fmuls	s15, s13, s13
  48a884:	edcd6a02 	fsts	s13, [sp, #8]
  48a888:	ee467a06 	fmacs	s15, s12, s12
  48a88c:	ee477a07 	fmacs	s15, s14, s14
  48a890:	eef57a40 	fcmpzs	s15
  48a894:	eef1fa10 	fmstat
  48a898:	1a000035 	bne	48a974 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1fc>
  48a89c:	eef34a0e 	fconsts	s9, #62
  48a8a0:	edd55a02 	flds	s11, [r5, #8]
  48a8a4:	ed955a00 	flds	s10, [r5]
  48a8a8:	edd57a01 	flds	s15, [r5, #4]
  48a8ac:	e1a00006 	mov	r0, r6
  48a8b0:	e28d1004 	add	r1, sp, #4	; 0x4
  48a8b4:	ee475a24 	fmacs	s11, s14, s9
  48a8b8:	ed9f7a8d 	flds	s14, [pc, #564]
  48a8bc:	ee065a24 	fmacs	s10, s12, s9
  48a8c0:	ee467aa4 	fmacs	s15, s13, s9
  48a8c4:	ed8d5a01 	fsts	s10, [sp, #4]
  48a8c8:	ee755a87 	fadds	s11, s11, s14
  48a8cc:	edcd7a02 	fsts	s15, [sp, #8]
  48a8d0:	edcd5a03 	fsts	s11, [sp, #12]
  48a8d4:	e5963000 	ldr	r3, [r6]
  48a8d8:	e1a0e00f 	mov	lr, pc
  48a8dc:	e593f07c 	ldr	pc, [r3, #124]
  48a8e0:	e5963008 	ldr	r3, [r6, #8]
  48a8e4:	e3a02001 	mov	r2, #1	; 0x1
  48a8e8:	e3770001 	cmn	r7, #1	; 0x1
  48a8ec:	e1a01006 	mov	r1, r6
  48a8f0:	e3833c02 	orr	r3, r3, #512	; 0x200
  48a8f4:	11c679b8 	strhne	r7, [r6, #152]
  48a8f8:	e1833002 	orr	r3, r3, r2
  48a8fc:	e7940008 	ldr	r0, [r4, r8]
  48a900:	e5863008 	str	r3, [r6, #8]
  48a904:	eb054cd3 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  48a908:	e1a00006 	mov	r0, r6
  48a90c:	eb0003a2 	bl	48b79c <_ZN4Item6unlockEv>
  48a910:	e1a00006 	mov	r0, r6
  48a914:	e5963000 	ldr	r3, [r6]
  48a918:	e1a0e00f 	mov	lr, pc
  48a91c:	e593f040 	ldr	pc, [r3, #64]
  48a920:	e1a00006 	mov	r0, r6
  48a924:	e28dd010 	add	sp, sp, #16	; 0x10
  48a928:	ecbd8b02 	vldmia	sp!, {d8}
  48a92c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  48a930:	e3500050 	cmp	r0, #80	; 0x50
  48a934:	03a00051 	moveq	r0, #81	; 0x51
  48a938:	0affffac 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a93c:	da00002d 	ble	48a9f8 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x280>
  48a940:	e35000c4 	cmp	r0, #196	; 0xc4
  48a944:	03a000c7 	moveq	r0, #199	; 0xc7
  48a948:	0affffa8 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a94c:	da000034 	ble	48aa24 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x2ac>
  48a950:	e35000c8 	cmp	r0, #200	; 0xc8
  48a954:	03a000c9 	moveq	r0, #201	; 0xc9
  48a958:	0affffa4 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a95c:	e35000ca 	cmp	r0, #202	; 0xca
  48a960:	03a000cd 	moveq	r0, #205	; 0xcd
  48a964:	0affffa1 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a968:	e35000c5 	cmp	r0, #197	; 0xc5
  48a96c:	03a000c6 	moveq	r0, #198	; 0xc6
  48a970:	eaffff9e 	b	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a974:	ee170a90 	fmrs	r0, s15
  48a978:	ebfbf9f9 	bl	389164 <_ZN6glitch4core21reciprocal_squarerootEf>
  48a97c:	eddd6a02 	flds	s13, [sp, #8]
  48a980:	ed9d7a03 	flds	s14, [sp, #12]
  48a984:	ed9d6a01 	flds	s12, [sp, #4]
  48a988:	ee070a90 	fmsr	s15, r0
  48a98c:	ee276a86 	fmuls	s12, s15, s12
  48a990:	ee277a27 	fmuls	s14, s14, s15
  48a994:	ee666aa7 	fmuls	s13, s13, s15
  48a998:	eaffffbf 	b	48a89c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x124>
  48a99c:	e1a01005 	mov	r1, r5
  48a9a0:	e5903000 	ldr	r3, [r0]
  48a9a4:	e1a0e00f 	mov	lr, pc
  48a9a8:	e593f07c 	ldr	pc, [r3, #124]
  48a9ac:	eaffffcb 	b	48a8e0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x168>
  48a9b0:	e3003126 	movw	r3, #294	; 0x126
  48a9b4:	e1500003 	cmp	r0, r3
  48a9b8:	03000127 	movweq	r0, #295	; 0x127
  48a9bc:	0affff8b 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a9c0:	da000035 	ble	48aa9c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x324>
  48a9c4:	e3003135 	movw	r3, #309	; 0x135
  48a9c8:	e1500003 	cmp	r0, r3
  48a9cc:	03000136 	movweq	r0, #310	; 0x136
  48a9d0:	0affff86 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a9d4:	e3003141 	movw	r3, #321	; 0x141
  48a9d8:	e1500003 	cmp	r0, r3
  48a9dc:	03000142 	movweq	r0, #322	; 0x142
  48a9e0:	0affff82 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a9e4:	e300212d 	movw	r2, #301	; 0x12d
  48a9e8:	e300312e 	movw	r3, #302	; 0x12e
  48a9ec:	e1500002 	cmp	r0, r2
  48a9f0:	01a00003 	moveq	r0, r3
  48a9f4:	eaffff7d 	b	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48a9f8:	e350000f 	cmp	r0, #15	; 0xf
  48a9fc:	03a00010 	moveq	r0, #16	; 0x10
  48aa00:	0affff7a 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa04:	da00000f 	ble	48aa48 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x2d0>
  48aa08:	e350004e 	cmp	r0, #78	; 0x4e
  48aa0c:	0a00002b 	beq	48aac0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x348>
  48aa10:	c3a0004e 	movgt	r0, #78	; 0x4e
  48aa14:	caffff75 	bgt	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa18:	e3500033 	cmp	r0, #51	; 0x33
  48aa1c:	03a00034 	moveq	r0, #52	; 0x34
  48aa20:	eaffff72 	b	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa24:	e35000b1 	cmp	r0, #177	; 0xb1
  48aa28:	03a000b2 	moveq	r0, #178	; 0xb2
  48aa2c:	0affff6f 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa30:	e35000c2 	cmp	r0, #194	; 0xc2
  48aa34:	03a000c3 	moveq	r0, #195	; 0xc3
  48aa38:	0affff6c 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa3c:	e35000b0 	cmp	r0, #176	; 0xb0
  48aa40:	03a000b3 	moveq	r0, #179	; 0xb3
  48aa44:	eaffff69 	b	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa48:	e3500002 	cmp	r0, #2	; 0x2
  48aa4c:	03a00003 	moveq	r0, #3	; 0x3
  48aa50:	0affff66 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa54:	e3500008 	cmp	r0, #8	; 0x8
  48aa58:	03a00009 	moveq	r0, #9	; 0x9
  48aa5c:	0affff63 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa60:	e3500001 	cmp	r0, #1	; 0x1
  48aa64:	03a00004 	moveq	r0, #4	; 0x4
  48aa68:	eaffff60 	b	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa6c:	e300317b 	movw	r3, #379	; 0x17b
  48aa70:	e1500003 	cmp	r0, r3
  48aa74:	0300017e 	movweq	r0, #382	; 0x17e
  48aa78:	0affff5c 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa7c:	e3500f5f 	cmp	r0, #380	; 0x17c
  48aa80:	0300017d 	movweq	r0, #381	; 0x17d
  48aa84:	0affff59 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa88:	e300214d 	movw	r2, #333	; 0x14d
  48aa8c:	e300314e 	movw	r3, #334	; 0x14e
  48aa90:	e1500002 	cmp	r0, r2
  48aa94:	01a00003 	moveq	r0, r3
  48aa98:	eaffff54 	b	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aa9c:	e35000f8 	cmp	r0, #248	; 0xf8
  48aaa0:	03a000f9 	moveq	r0, #249	; 0xf9
  48aaa4:	0affff51 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aaa8:	e3500f43 	cmp	r0, #268	; 0x10c
  48aaac:	0300010d 	movweq	r0, #269	; 0x10d
  48aab0:	0affff4e 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aab4:	e35000f5 	cmp	r0, #245	; 0xf5
  48aab8:	03a000f6 	moveq	r0, #246	; 0xf6
  48aabc:	eaffff4b 	b	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aac0:	e3520000 	cmp	r2, #0	; 0x0
  48aac4:	13a0004f 	movne	r0, #79	; 0x4f
  48aac8:	eaffff48 	b	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aacc:	e30031fa 	movw	r3, #506	; 0x1fa
  48aad0:	e1500003 	cmp	r0, r3
  48aad4:	030001fd 	movweq	r0, #509	; 0x1fd
  48aad8:	0affff44 	beq	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aadc:	e30031fb 	movw	r3, #507	; 0x1fb
  48aae0:	e1500003 	cmp	r0, r3
  48aae4:	03a00f7f 	moveq	r0, #508	; 0x1fc
  48aae8:	eaffff40 	b	48a7f0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x78>
  48aaec:	00000000 	.word	0x00000000
  48aaf0:	3c23d70a 	.word	0x3c23d70a
  48aaf4:	42960000 	.word	0x42960000
  48aaf8:	009fad18 	.word	0x009fad18
  48aafc:	00003600 	.word	0x00003600

/* _ZN9CarSoundsD2Ev
 * CarSounds::~CarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7307
 * Address: 0x00537884  Size: 0x380
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7307
 * Status: analysis listing
 */

00537884 <_ZN9CarSoundsD2Ev>:
  537884:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  537888:	e5d03008 	ldrb	r3, [r0, #8]
  53788c:	e59f8368 	ldr	r8, [pc, #872]	; 537bfc <_ZN9CarSoundsD2Ev+0x378>
  537890:	e24dd0d4 	sub	sp, sp, #212	; 0xd4
  537894:	e3530000 	cmp	r3, #0	; 0x0
  537898:	e1a04000 	mov	r4, r0
  53789c:	e08f8008 	add	r8, pc, r8
  5378a0:	1a00004e 	bne	5379e0 <_ZN9CarSoundsD2Ev+0x15c>
  5378a4:	e2806e72 	add	r6, r0, #1824	; 0x720
  5378a8:	e2807e79 	add	r7, r0, #1936	; 0x790
  5378ac:	e2808e7f 	add	r8, r0, #2032	; 0x7f0
  5378b0:	e2866008 	add	r6, r6, #8	; 0x8
  5378b4:	e2877008 	add	r7, r7, #8	; 0x8
  5378b8:	e2888008 	add	r8, r8, #8	; 0x8
  5378bc:	e2845e92 	add	r5, r4, #2336	; 0x920
  5378c0:	e2840e9a 	add	r0, r4, #2464	; 0x9a0
  5378c4:	eb0f83cb 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5378c8:	e5943978 	ldr	r3, [r4, #2424]
  5378cc:	e2850058 	add	r0, r5, #88	; 0x58
  5378d0:	e285a008 	add	sl, r5, #8	; 0x8
  5378d4:	e1a0e00f 	mov	lr, pc
  5378d8:	e593f000 	ldr	pc, [r3]
  5378dc:	e5953030 	ldr	r3, [r5, #48]
  5378e0:	e2840e95 	add	r0, r4, #2384	; 0x950
  5378e4:	e1a0e00f 	mov	lr, pc
  5378e8:	e593f000 	ldr	pc, [r3]
  5378ec:	e5943928 	ldr	r3, [r4, #2344]
  5378f0:	e1a0000a 	mov	r0, sl
  5378f4:	e1a0e00f 	mov	lr, pc
  5378f8:	e593f000 	ldr	pc, [r3]
  5378fc:	e2840e8f 	add	r0, r4, #2288	; 0x8f0
  537900:	eb0f83bc 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  537904:	e2840d23 	add	r0, r4, #2240	; 0x8c0
  537908:	e2800008 	add	r0, r0, #8	; 0x8
  53790c:	eb0f82d6 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537910:	e2840d22 	add	r0, r4, #2176	; 0x880
  537914:	e2800008 	add	r0, r0, #8	; 0x8
  537918:	eb0f83b6 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53791c:	e2840e86 	add	r0, r4, #2144	; 0x860
  537920:	eb0f82d1 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537924:	e2840e82 	add	r0, r4, #2080	; 0x820
  537928:	eb0f83b2 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53792c:	e1a00008 	mov	r0, r8
  537930:	eb0f82cd 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537934:	e2840d1f 	add	r0, r4, #1984	; 0x7c0
  537938:	eb0f83ae 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53793c:	e1a00007 	mov	r0, r7
  537940:	eb0f82c9 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537944:	e2840e75 	add	r0, r4, #1872	; 0x750
  537948:	eb0f83aa 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53794c:	e1a00006 	mov	r0, r6
  537950:	eb0f82c5 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537954:	e2846e57 	add	r6, r4, #1392	; 0x570
  537958:	e2865f66 	add	r5, r6, #408	; 0x198
  53795c:	e2866008 	add	r6, r6, #8	; 0x8
  537960:	e5353028 	ldr	r3, [r5, #-40]!
  537964:	e1a00005 	mov	r0, r5
  537968:	e1a0e00f 	mov	lr, pc
  53796c:	e593f000 	ldr	pc, [r3]
  537970:	e1550006 	cmp	r5, r6
  537974:	1afffff9 	bne	537960 <_ZN9CarSoundsD2Ev+0xdc>
  537978:	e2846ffa 	add	r6, r4, #1000	; 0x3e8
  53797c:	e2865e19 	add	r5, r6, #400	; 0x190
  537980:	e5353028 	ldr	r3, [r5, #-40]!
  537984:	e1a00005 	mov	r0, r5
  537988:	e1a0e00f 	mov	lr, pc
  53798c:	e593f000 	ldr	pc, [r3]
  537990:	e1550006 	cmp	r5, r6
  537994:	1afffff9 	bne	537980 <_ZN9CarSoundsD2Ev+0xfc>
  537998:	e2846f8e 	add	r6, r4, #568	; 0x238
  53799c:	e2845ff2 	add	r5, r4, #968	; 0x3c8
  5379a0:	e5353028 	ldr	r3, [r5, #-40]!
  5379a4:	e1a00005 	mov	r0, r5
  5379a8:	e1a0e00f 	mov	lr, pc
  5379ac:	e593f000 	ldr	pc, [r3]
  5379b0:	e1550006 	cmp	r5, r6
  5379b4:	1afffff9 	bne	5379a0 <_ZN9CarSoundsD2Ev+0x11c>
  5379b8:	e28460a8 	add	r6, r4, #168	; 0xa8
  5379bc:	e5353028 	ldr	r3, [r5, #-40]!
  5379c0:	e1a00005 	mov	r0, r5
  5379c4:	e1a0e00f 	mov	lr, pc
  5379c8:	e593f000 	ldr	pc, [r3]
  5379cc:	e1550006 	cmp	r5, r6
  5379d0:	1afffff9 	bne	5379bc <_ZN9CarSoundsD2Ev+0x138>
  5379d4:	e1a00004 	mov	r0, r4
  5379d8:	e28dd0d4 	add	sp, sp, #212	; 0xd4
  5379dc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5379e0:	e3a05000 	mov	r5, #0	; 0x0
  5379e4:	e3a01001 	mov	r1, #1	; 0x1
  5379e8:	e5805000 	str	r5, [r0]
  5379ec:	eb0005ed 	bl	5391a8 <_ZN9CarSounds13StopAllSoundsEb>
  5379f0:	e59430a4 	ldr	r3, [r4, #164]
  5379f4:	e1530005 	cmp	r3, r5
  5379f8:	da00007d 	ble	537bf4 <_ZN9CarSoundsD2Ev+0x370>
  5379fc:	e59f91fc 	ldr	r9, [pc, #508]	; 537c00 <_ZN9CarSoundsD2Ev+0x37c>
  537a00:	e28d70a8 	add	r7, sp, #168	; 0xa8
  537a04:	e1a06005 	mov	r6, r5
  537a08:	e798a009 	ldr	sl, [r8, r9]
  537a0c:	e28aa008 	add	sl, sl, #8	; 0x8
  537a10:	e0850105 	add	r0, r5, r5, lsl #2
  537a14:	e1a01007 	mov	r1, r7
  537a18:	e3e03000 	mvn	r3, #0	; 0x0
  537a1c:	e3e02000 	mvn	r2, #0	; 0x0
  537a20:	e0840180 	add	r0, r4, r0, lsl #3
  537a24:	e1cd2bf0 	strd	r2, [sp, #176]
  537a28:	e28000a8 	add	r0, r0, #168	; 0xa8
  537a2c:	e58d60b8 	str	r6, [sp, #184]
  537a30:	e58d60bc 	str	r6, [sp, #188]
  537a34:	e2855001 	add	r5, r5, #1	; 0x1
  537a38:	e58d60c0 	str	r6, [sp, #192]
  537a3c:	e58d60c4 	str	r6, [sp, #196]
  537a40:	e58d60c8 	str	r6, [sp, #200]
  537a44:	e58da0a8 	str	sl, [sp, #168]
  537a48:	eb0f82ea 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  537a4c:	e1a00007 	mov	r0, r7
  537a50:	eb0f8285 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537a54:	e59430a4 	ldr	r3, [r4, #164]
  537a58:	e1530005 	cmp	r3, r5
  537a5c:	caffffeb 	bgt	537a10 <_ZN9CarSoundsD2Ev+0x18c>
  537a60:	e59403cc 	ldr	r0, [r4, #972]
  537a64:	ebf952df 	bl	38c5e8 <_Z7VoxFreePv>
  537a68:	e59403d0 	ldr	r0, [r4, #976]
  537a6c:	ebf952dd 	bl	38c5e8 <_Z7VoxFreePv>
  537a70:	e59403d4 	ldr	r0, [r4, #980]
  537a74:	ebf952db 	bl	38c5e8 <_Z7VoxFreePv>
  537a78:	e59433e4 	ldr	r3, [r4, #996]
  537a7c:	e3530000 	cmp	r3, #0	; 0x0
  537a80:	da000018 	ble	537ae8 <_ZN9CarSoundsD2Ev+0x264>
  537a84:	e798a009 	ldr	sl, [r8, r9]
  537a88:	e3a05000 	mov	r5, #0	; 0x0
  537a8c:	e28d7080 	add	r7, sp, #128	; 0x80
  537a90:	e1a06005 	mov	r6, r5
  537a94:	e28aa008 	add	sl, sl, #8	; 0x8
  537a98:	e0850105 	add	r0, r5, r5, lsl #2
  537a9c:	e1a01007 	mov	r1, r7
  537aa0:	e3e03000 	mvn	r3, #0	; 0x0
  537aa4:	e3e02000 	mvn	r2, #0	; 0x0
  537aa8:	e0840180 	add	r0, r4, r0, lsl #3
  537aac:	e1cd28f8 	strd	r2, [sp, #136]
  537ab0:	e2800ffa 	add	r0, r0, #1000	; 0x3e8
  537ab4:	e58d6090 	str	r6, [sp, #144]
  537ab8:	e58d6094 	str	r6, [sp, #148]
  537abc:	e2855001 	add	r5, r5, #1	; 0x1
  537ac0:	e58d6098 	str	r6, [sp, #152]
  537ac4:	e58d609c 	str	r6, [sp, #156]
  537ac8:	e58d60a0 	str	r6, [sp, #160]
  537acc:	e58da080 	str	sl, [sp, #128]
  537ad0:	eb0f82c8 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  537ad4:	e1a00007 	mov	r0, r7
  537ad8:	eb0f8263 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537adc:	e59433e4 	ldr	r3, [r4, #996]
  537ae0:	e1530005 	cmp	r3, r5
  537ae4:	caffffeb 	bgt	537a98 <_ZN9CarSoundsD2Ev+0x214>
  537ae8:	e594070c 	ldr	r0, [r4, #1804]
  537aec:	e28db0d0 	add	fp, sp, #208	; 0xd0
  537af0:	ebf952bc 	bl	38c5e8 <_Z7VoxFreePv>
  537af4:	e5940710 	ldr	r0, [r4, #1808]
  537af8:	ebf952ba 	bl	38c5e8 <_Z7VoxFreePv>
  537afc:	e5940714 	ldr	r0, [r4, #1812]
  537b00:	ebf952b8 	bl	38c5e8 <_Z7VoxFreePv>
  537b04:	e2846e72 	add	r6, r4, #1824	; 0x720
  537b08:	e7983009 	ldr	r3, [r8, r9]
  537b0c:	e2866008 	add	r6, r6, #8	; 0x8
  537b10:	e1a00006 	mov	r0, r6
  537b14:	e3a05000 	mov	r5, #0	; 0x0
  537b18:	e283c008 	add	ip, r3, #8	; 0x8
  537b1c:	e52bc078 	str	ip, [fp, #-120]!
  537b20:	e1a0100b 	mov	r1, fp
  537b24:	e3e02000 	mvn	r2, #0	; 0x0
  537b28:	e3e03000 	mvn	r3, #0	; 0x0
  537b2c:	e58dc004 	str	ip, [sp, #4]
  537b30:	e1cd26f0 	strd	r2, [sp, #96]
  537b34:	e28d90d0 	add	r9, sp, #208	; 0xd0
  537b38:	e58d5068 	str	r5, [sp, #104]
  537b3c:	e2847e79 	add	r7, r4, #1936	; 0x790
  537b40:	e58d506c 	str	r5, [sp, #108]
  537b44:	e2877008 	add	r7, r7, #8	; 0x8
  537b48:	e58d5070 	str	r5, [sp, #112]
  537b4c:	e1a0a009 	mov	sl, r9
  537b50:	e58d5074 	str	r5, [sp, #116]
  537b54:	e2848e7f 	add	r8, r4, #2032	; 0x7f0
  537b58:	e58d5078 	str	r5, [sp, #120]
  537b5c:	eb0f82a5 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  537b60:	e1a0000b 	mov	r0, fp
  537b64:	e2888008 	add	r8, r8, #8	; 0x8
  537b68:	eb0f823f 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537b6c:	e59dc004 	ldr	ip, [sp, #4]
  537b70:	e1a00007 	mov	r0, r7
  537b74:	e3e02000 	mvn	r2, #0	; 0x0
  537b78:	e3e03000 	mvn	r3, #0	; 0x0
  537b7c:	e58d5040 	str	r5, [sp, #64]
  537b80:	e529c0a0 	str	ip, [r9, #-160]!
  537b84:	e1a01009 	mov	r1, r9
  537b88:	e1cd23f8 	strd	r2, [sp, #56]
  537b8c:	e58dc004 	str	ip, [sp, #4]
  537b90:	e58d5044 	str	r5, [sp, #68]
  537b94:	e58d5048 	str	r5, [sp, #72]
  537b98:	e58d504c 	str	r5, [sp, #76]
  537b9c:	e58d5050 	str	r5, [sp, #80]
  537ba0:	eb0f8294 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  537ba4:	e1a00009 	mov	r0, r9
  537ba8:	eb0f822f 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537bac:	e59dc004 	ldr	ip, [sp, #4]
  537bb0:	e1a00008 	mov	r0, r8
  537bb4:	e3e02000 	mvn	r2, #0	; 0x0
  537bb8:	e3e03000 	mvn	r3, #0	; 0x0
  537bbc:	e58d5028 	str	r5, [sp, #40]
  537bc0:	e52ac0c8 	str	ip, [sl, #-200]!
  537bc4:	e1a0100a 	mov	r1, sl
  537bc8:	e1cd21f0 	strd	r2, [sp, #16]
  537bcc:	e58d5018 	str	r5, [sp, #24]
  537bd0:	e58d501c 	str	r5, [sp, #28]
  537bd4:	e58d5020 	str	r5, [sp, #32]
  537bd8:	e58d5024 	str	r5, [sp, #36]
  537bdc:	eb0f8285 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  537be0:	e1a0000a 	mov	r0, sl
  537be4:	eb0f8220 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537be8:	e1a00004 	mov	r0, r4
  537bec:	eb000376 	bl	5389cc <_ZN9CarSounds17RemoveTurboSoundsEv>
  537bf0:	eaffff31 	b	5378bc <_ZN9CarSoundsD2Ev+0x38>
  537bf4:	e59f9004 	ldr	r9, [pc, #4]	; 537c00 <_ZN9CarSoundsD2Ev+0x37c>
  537bf8:	eaffff98 	b	537a60 <_ZN9CarSoundsD2Ev+0x1dc>
  537bfc:	0094dc08 	.word	0x0094dc08
  537c00:	00001950 	.word	0x00001950

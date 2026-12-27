/* _Z12grabAllInOnePKcbb
 * grabAllInOne(char const*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26526
 * Address: 0x00562860  Size: 0x98c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:grabAllInOne
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26526
 * Status: analysis listing
 */

00562860 <_Z12grabAllInOnePKcbb>:
  562860:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  562864:	e24dd024 	sub	sp, sp, #36	; 0x24
  562868:	e1a0a001 	mov	sl, r1
  56286c:	e59f58f8 	ldr	r5, [pc, #2296]	; 56316c <_Z12grabAllInOnePKcbb+0x90c>
  562870:	e58d000c 	str	r0, [sp, #12]
  562874:	e1a00001 	mov	r0, r1
  562878:	e59f18f0 	ldr	r1, [pc, #2288]	; 563170 <_Z12grabAllInOnePKcbb+0x910>
  56287c:	e08f5005 	add	r5, pc, r5
  562880:	e58d2008 	str	r2, [sp, #8]
  562884:	e08f1001 	add	r1, pc, r1
  562888:	ebf83a9b 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  56288c:	e3500000 	cmp	r0, #0	; 0x0
  562890:	0a000231 	beq	56315c <_Z12grabAllInOnePKcbb+0x8fc>
  562894:	e59f98d8 	ldr	r9, [pc, #2264]	; 563174 <_Z12grabAllInOnePKcbb+0x914>
  562898:	e3a07000 	mov	r7, #0	; 0x0
  56289c:	e7958009 	ldr	r8, [r5, r9]
  5628a0:	e5986010 	ldr	r6, [r8, #16]
  5628a4:	e1a00006 	mov	r0, r6
  5628a8:	eb0e6265 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  5628ac:	e5982028 	ldr	r2, [r8, #40]
  5628b0:	e598302c 	ldr	r3, [r8, #44]
  5628b4:	e0623003 	rsb	r3, r2, r3
  5628b8:	e1a031c3 	asr	r3, r3, #3
  5628bc:	e0831103 	add	r1, r3, r3, lsl #2
  5628c0:	e0811201 	add	r1, r1, r1, lsl #4
  5628c4:	e0811401 	add	r1, r1, r1, lsl #8
  5628c8:	e0811801 	add	r1, r1, r1, lsl #16
  5628cc:	e0833081 	add	r3, r3, r1, lsl #1
  5628d0:	e3530000 	cmp	r3, #0	; 0x0
  5628d4:	0a000069 	beq	562a80 <_Z12grabAllInOnePKcbb+0x220>
  5628d8:	e3a0b000 	mov	fp, #0	; 0x0
  5628dc:	e1a0400b 	mov	r4, fp
  5628e0:	ea00000b 	b	562914 <_Z12grabAllInOnePKcbb+0xb4>
  5628e4:	e5982028 	ldr	r2, [r8, #40]
  5628e8:	e2844001 	add	r4, r4, #1	; 0x1
  5628ec:	e598302c 	ldr	r3, [r8, #44]
  5628f0:	e0623003 	rsb	r3, r2, r3
  5628f4:	e1a031c3 	asr	r3, r3, #3
  5628f8:	e0831103 	add	r1, r3, r3, lsl #2
  5628fc:	e0811201 	add	r1, r1, r1, lsl #4
  562900:	e0811401 	add	r1, r1, r1, lsl #8
  562904:	e0811801 	add	r1, r1, r1, lsl #16
  562908:	e0833081 	add	r3, r3, r1, lsl #1
  56290c:	e1540003 	cmp	r4, r3
  562910:	2a00005a 	bcs	562a80 <_Z12grabAllInOnePKcbb+0x220>
  562914:	e792100b 	ldr	r1, [r2, fp]
  562918:	e1a0000a 	mov	r0, sl
  56291c:	ebff1b2f 	bl	5295e0 <_Z7stristrPKcS0_>
  562920:	e28bb018 	add	fp, fp, #24	; 0x18
  562924:	e3500000 	cmp	r0, #0	; 0x0
  562928:	0affffed 	beq	5628e4 <_Z12grabAllInOnePKcbb+0x84>
  56292c:	e3540000 	cmp	r4, #0	; 0x0
  562930:	ba000052 	blt	562a80 <_Z12grabAllInOnePKcbb+0x220>
  562934:	e5980034 	ldr	r0, [r8, #52]
  562938:	e598c038 	ldr	ip, [r8, #56]
  56293c:	e060c00c 	rsb	ip, r0, ip
  562940:	e1b0c14c 	asrs	ip, ip, #2
  562944:	0a00000c 	beq	56297c <_Z12grabAllInOnePKcbb+0x11c>
  562948:	e5903000 	ldr	r3, [r0]
  56294c:	e5d32004 	ldrb	r2, [r3, #4]
  562950:	e3520000 	cmp	r2, #0	; 0x0
  562954:	0a0001fe 	beq	563154 <_Z12grabAllInOnePKcbb+0x8f4>
  562958:	e3a03000 	mov	r3, #0	; 0x0
  56295c:	ea000003 	b	562970 <_Z12grabAllInOnePKcbb+0x110>
  562960:	e7902103 	ldr	r2, [r0, r3, lsl #2]
  562964:	e5d21004 	ldrb	r1, [r2, #4]
  562968:	e3510000 	cmp	r1, #0	; 0x0
  56296c:	0a00004d 	beq	562aa8 <_Z12grabAllInOnePKcbb+0x248>
  562970:	e2833001 	add	r3, r3, #1	; 0x1
  562974:	e153000c 	cmp	r3, ip
  562978:	1afffff8 	bne	562960 <_Z12grabAllInOnePKcbb+0x100>
  56297c:	e59dc008 	ldr	ip, [sp, #8]
  562980:	e1a0b307 	lsl	fp, r7, #6
  562984:	e7953009 	ldr	r3, [r5, r9]
  562988:	e35c0000 	cmp	ip, #0	; 0x0
  56298c:	e083200b 	add	r2, r3, fp
  562990:	e1a03002 	mov	r3, r2
  562994:	e2822034 	add	r2, r2, #52	; 0x34
  562998:	0a000038 	beq	562a80 <_Z12grabAllInOnePKcbb+0x220>
  56299c:	e58d3010 	str	r3, [sp, #16]
  5629a0:	e59f37d0 	ldr	r3, [pc, #2000]	; 563178 <_Z12grabAllInOnePKcbb+0x918>
  5629a4:	e58d2014 	str	r2, [sp, #20]
  5629a8:	e08f3003 	add	r3, pc, r3
  5629ac:	e5932000 	ldr	r2, [r3]
  5629b0:	e3120001 	tst	r2, #1	; 0x1
  5629b4:	0a0001d2 	beq	563104 <_Z12grabAllInOnePKcbb+0x8a4>
  5629b8:	e59f87bc 	ldr	r8, [pc, #1980]	; 56317c <_Z12grabAllInOnePKcbb+0x91c>
  5629bc:	e59f07bc 	ldr	r0, [pc, #1980]	; 563180 <_Z12grabAllInOnePKcbb+0x920>
  5629c0:	e08f8008 	add	r8, pc, r8
  5629c4:	e08f0000 	add	r0, pc, r0
  5629c8:	eb0e621d 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  5629cc:	e5d8c000 	ldrb	ip, [r8]
  5629d0:	e35c0000 	cmp	ip, #0	; 0x0
  5629d4:	1a000189 	bne	563000 <_Z12grabAllInOnePKcbb+0x7a0>
  5629d8:	e28d201c 	add	r2, sp, #28	; 0x1c
  5629dc:	e58dc004 	str	ip, [sp, #4]
  5629e0:	e58d2008 	str	r2, [sp, #8]
  5629e4:	ebfa0b7f 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  5629e8:	e3a01001 	mov	r1, #1	; 0x1
  5629ec:	ebfa1011 	bl	3e6a38 <_ZN16SceneNodeManager14reclaimGarbageEb>
  5629f0:	e3a03001 	mov	r3, #1	; 0x1
  5629f4:	e5c83000 	strb	r3, [r8]
  5629f8:	e1a0100a 	mov	r1, sl
  5629fc:	e59dc004 	ldr	ip, [sp, #4]
  562a00:	e3a02001 	mov	r2, #1	; 0x1
  562a04:	e59d0008 	ldr	r0, [sp, #8]
  562a08:	e1a0300c 	mov	r3, ip
  562a0c:	ebffff93 	bl	562860 <_Z12grabAllInOnePKcbb>
  562a10:	e59d301c 	ldr	r3, [sp, #28]
  562a14:	e59dc004 	ldr	ip, [sp, #4]
  562a18:	e3530000 	cmp	r3, #0	; 0x0
  562a1c:	e5c8c000 	strb	ip, [r8]
  562a20:	0a000174 	beq	562ff8 <_Z12grabAllInOnePKcbb+0x798>
  562a24:	e59dc00c 	ldr	ip, [sp, #12]
  562a28:	e3a01001 	mov	r1, #1	; 0x1
  562a2c:	e58c3000 	str	r3, [ip]
  562a30:	e5932000 	ldr	r2, [r3]
  562a34:	e512000c 	ldr	r0, [r2, #-12]
  562a38:	e2800004 	add	r0, r0, #4	; 0x4
  562a3c:	e0830000 	add	r0, r3, r0
  562a40:	ebf8907e 	bl	386c40 <__aeabi_uwrite8+0x610>
  562a44:	e59d301c 	ldr	r3, [sp, #28]
  562a48:	e3530000 	cmp	r3, #0	; 0x0
  562a4c:	0a000003 	beq	562a60 <_Z12grabAllInOnePKcbb+0x200>
  562a50:	e5932000 	ldr	r2, [r3]
  562a54:	e512000c 	ldr	r0, [r2, #-12]
  562a58:	e0830000 	add	r0, r3, r0
  562a5c:	ebf89ade 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  562a60:	e59f071c 	ldr	r0, [pc, #1820]	; 563184 <_Z12grabAllInOnePKcbb+0x924>
  562a64:	e08f0000 	add	r0, pc, r0
  562a68:	eb0e61fd 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  562a6c:	e1a00006 	mov	r0, r6
  562a70:	eb0e61fb 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  562a74:	e59d000c 	ldr	r0, [sp, #12]
  562a78:	e28dd024 	add	sp, sp, #36	; 0x24
  562a7c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  562a80:	e1a00006 	mov	r0, r6
  562a84:	e2877001 	add	r7, r7, #1	; 0x1
  562a88:	eb0e61f5 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  562a8c:	e3570010 	cmp	r7, #16	; 0x10
  562a90:	e2888040 	add	r8, r8, #64	; 0x40
  562a94:	1affff81 	bne	5628a0 <_Z12grabAllInOnePKcbb+0x40>
  562a98:	e59d000c 	ldr	r0, [sp, #12]
  562a9c:	e3a01000 	mov	r1, #0	; 0x0
  562aa0:	eb00d938 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  562aa4:	eafffff2 	b	562a74 <_Z12grabAllInOnePKcbb+0x214>
  562aa8:	e1a05002 	mov	r5, r2
  562aac:	e5957064 	ldr	r7, [r5, #100]
  562ab0:	e5953068 	ldr	r3, [r5, #104]
  562ab4:	e0673003 	rsb	r3, r7, r3
  562ab8:	e1a03243 	asr	r3, r3, #4
  562abc:	e0832103 	add	r2, r3, r3, lsl #2
  562ac0:	e0822202 	add	r2, r2, r2, lsl #4
  562ac4:	e0822402 	add	r2, r2, r2, lsl #8
  562ac8:	e0822802 	add	r2, r2, r2, lsl #16
  562acc:	e0833082 	add	r3, r3, r2, lsl #1
  562ad0:	e3530000 	cmp	r3, #0	; 0x0
  562ad4:	0a00007f 	beq	562cd8 <_Z12grabAllInOnePKcbb+0x478>
  562ad8:	e3a09000 	mov	r9, #0	; 0x0
  562adc:	e1a08009 	mov	r8, r9
  562ae0:	ea00006d 	b	562c9c <_Z12grabAllInOnePKcbb+0x43c>
  562ae4:	e1a0000b 	mov	r0, fp
  562ae8:	e59b3000 	ldr	r3, [fp]
  562aec:	e1a0e00f 	mov	lr, pc
  562af0:	e593f07c 	ldr	pc, [r3, #124]
  562af4:	e59b3000 	ldr	r3, [fp]
  562af8:	e1a0000b 	mov	r0, fp
  562afc:	e3a01000 	mov	r1, #0	; 0x0
  562b00:	e1a0e00f 	mov	lr, pc
  562b04:	e593f054 	ldr	pc, [r3, #84]
  562b08:	e59b30f8 	ldr	r3, [fp, #248]
  562b0c:	e3c33a02 	bic	r3, r3, #8192	; 0x2000
  562b10:	e58b30f8 	str	r3, [fp, #248]
  562b14:	e59a7008 	ldr	r7, [sl, #8]
  562b18:	e3570000 	cmp	r7, #0	; 0x0
  562b1c:	0a00000d 	beq	562b58 <_Z12grabAllInOnePKcbb+0x2f8>
  562b20:	e1540008 	cmp	r4, r8
  562b24:	0a000106 	beq	562f44 <_Z12grabAllInOnePKcbb+0x6e4>
  562b28:	e1a00007 	mov	r0, r7
  562b2c:	e5973000 	ldr	r3, [r7]
  562b30:	e1a0e00f 	mov	lr, pc
  562b34:	e593f07c 	ldr	pc, [r3, #124]
  562b38:	e5973000 	ldr	r3, [r7]
  562b3c:	e1a00007 	mov	r0, r7
  562b40:	e3a01000 	mov	r1, #0	; 0x0
  562b44:	e1a0e00f 	mov	lr, pc
  562b48:	e593f054 	ldr	pc, [r3, #84]
  562b4c:	e59730f8 	ldr	r3, [r7, #248]
  562b50:	e3c33a02 	bic	r3, r3, #8192	; 0x2000
  562b54:	e58730f8 	str	r3, [r7, #248]
  562b58:	e59a7010 	ldr	r7, [sl, #16]
  562b5c:	e3570000 	cmp	r7, #0	; 0x0
  562b60:	0a00000d 	beq	562b9c <_Z12grabAllInOnePKcbb+0x33c>
  562b64:	e1540008 	cmp	r4, r8
  562b68:	0a0000fe 	beq	562f68 <_Z12grabAllInOnePKcbb+0x708>
  562b6c:	e1a00007 	mov	r0, r7
  562b70:	e5973000 	ldr	r3, [r7]
  562b74:	e1a0e00f 	mov	lr, pc
  562b78:	e593f07c 	ldr	pc, [r3, #124]
  562b7c:	e5973000 	ldr	r3, [r7]
  562b80:	e1a00007 	mov	r0, r7
  562b84:	e3a01000 	mov	r1, #0	; 0x0
  562b88:	e1a0e00f 	mov	lr, pc
  562b8c:	e593f054 	ldr	pc, [r3, #84]
  562b90:	e59730f8 	ldr	r3, [r7, #248]
  562b94:	e3c33a02 	bic	r3, r3, #8192	; 0x2000
  562b98:	e58730f8 	str	r3, [r7, #248]
  562b9c:	e59a7018 	ldr	r7, [sl, #24]
  562ba0:	e3570000 	cmp	r7, #0	; 0x0
  562ba4:	0a00000d 	beq	562be0 <_Z12grabAllInOnePKcbb+0x380>
  562ba8:	e1540008 	cmp	r4, r8
  562bac:	0a0000f6 	beq	562f8c <_Z12grabAllInOnePKcbb+0x72c>
  562bb0:	e1a00007 	mov	r0, r7
  562bb4:	e5973000 	ldr	r3, [r7]
  562bb8:	e1a0e00f 	mov	lr, pc
  562bbc:	e593f07c 	ldr	pc, [r3, #124]
  562bc0:	e5973000 	ldr	r3, [r7]
  562bc4:	e1a00007 	mov	r0, r7
  562bc8:	e3a01000 	mov	r1, #0	; 0x0
  562bcc:	e1a0e00f 	mov	lr, pc
  562bd0:	e593f054 	ldr	pc, [r3, #84]
  562bd4:	e59730f8 	ldr	r3, [r7, #248]
  562bd8:	e3c33a02 	bic	r3, r3, #8192	; 0x2000
  562bdc:	e58730f8 	str	r3, [r7, #248]
  562be0:	e59a7020 	ldr	r7, [sl, #32]
  562be4:	e3570000 	cmp	r7, #0	; 0x0
  562be8:	0a00000d 	beq	562c24 <_Z12grabAllInOnePKcbb+0x3c4>
  562bec:	e1540008 	cmp	r4, r8
  562bf0:	0a0000ee 	beq	562fb0 <_Z12grabAllInOnePKcbb+0x750>
  562bf4:	e1a00007 	mov	r0, r7
  562bf8:	e5973000 	ldr	r3, [r7]
  562bfc:	e1a0e00f 	mov	lr, pc
  562c00:	e593f07c 	ldr	pc, [r3, #124]
  562c04:	e5973000 	ldr	r3, [r7]
  562c08:	e1a00007 	mov	r0, r7
  562c0c:	e3a01000 	mov	r1, #0	; 0x0
  562c10:	e1a0e00f 	mov	lr, pc
  562c14:	e593f054 	ldr	pc, [r3, #84]
  562c18:	e59730f8 	ldr	r3, [r7, #248]
  562c1c:	e3c33a02 	bic	r3, r3, #8192	; 0x2000
  562c20:	e58730f8 	str	r3, [r7, #248]
  562c24:	e59a7028 	ldr	r7, [sl, #40]
  562c28:	e3570000 	cmp	r7, #0	; 0x0
  562c2c:	0a00000d 	beq	562c68 <_Z12grabAllInOnePKcbb+0x408>
  562c30:	e1540008 	cmp	r4, r8
  562c34:	0a0000e6 	beq	562fd4 <_Z12grabAllInOnePKcbb+0x774>
  562c38:	e1a00007 	mov	r0, r7
  562c3c:	e5973000 	ldr	r3, [r7]
  562c40:	e1a0e00f 	mov	lr, pc
  562c44:	e593f07c 	ldr	pc, [r3, #124]
  562c48:	e5973000 	ldr	r3, [r7]
  562c4c:	e1a00007 	mov	r0, r7
  562c50:	e3a01000 	mov	r1, #0	; 0x0
  562c54:	e1a0e00f 	mov	lr, pc
  562c58:	e593f054 	ldr	pc, [r3, #84]
  562c5c:	e59730f8 	ldr	r3, [r7, #248]
  562c60:	e3c33a02 	bic	r3, r3, #8192	; 0x2000
  562c64:	e58730f8 	str	r3, [r7, #248]
  562c68:	e5957064 	ldr	r7, [r5, #100]
  562c6c:	e2888001 	add	r8, r8, #1	; 0x1
  562c70:	e5953068 	ldr	r3, [r5, #104]
  562c74:	e2899030 	add	r9, r9, #48	; 0x30
  562c78:	e0673003 	rsb	r3, r7, r3
  562c7c:	e1a03243 	asr	r3, r3, #4
  562c80:	e0832103 	add	r2, r3, r3, lsl #2
  562c84:	e0822202 	add	r2, r2, r2, lsl #4
  562c88:	e0822402 	add	r2, r2, r2, lsl #8
  562c8c:	e0822802 	add	r2, r2, r2, lsl #16
  562c90:	e0833082 	add	r3, r3, r2, lsl #1
  562c94:	e1580003 	cmp	r8, r3
  562c98:	2a00000e 	bcs	562cd8 <_Z12grabAllInOnePKcbb+0x478>
  562c9c:	e797b009 	ldr	fp, [r7, r9]
  562ca0:	e087a009 	add	sl, r7, r9
  562ca4:	e35b0000 	cmp	fp, #0	; 0x0
  562ca8:	0affff99 	beq	562b14 <_Z12grabAllInOnePKcbb+0x2b4>
  562cac:	e1540008 	cmp	r4, r8
  562cb0:	1affff8b 	bne	562ae4 <_Z12grabAllInOnePKcbb+0x284>
  562cb4:	e59b3000 	ldr	r3, [fp]
  562cb8:	e1a0000b 	mov	r0, fp
  562cbc:	e3a01001 	mov	r1, #1	; 0x1
  562cc0:	e1a0e00f 	mov	lr, pc
  562cc4:	e593f054 	ldr	pc, [r3, #84]
  562cc8:	e59b30f8 	ldr	r3, [fp, #248]
  562ccc:	e3833a02 	orr	r3, r3, #8192	; 0x2000
  562cd0:	e58b30f8 	str	r3, [fp, #248]
  562cd4:	eaffff8e 	b	562b14 <_Z12grabAllInOnePKcbb+0x2b4>
  562cd8:	e0844084 	add	r4, r4, r4, lsl #1
  562cdc:	e7973204 	ldr	r3, [r7, r4, lsl #4]
  562ce0:	e1a04204 	lsl	r4, r4, #4
  562ce4:	e0877004 	add	r7, r7, r4
  562ce8:	e3530000 	cmp	r3, #0	; 0x0
  562cec:	0a000010 	beq	562d34 <_Z12grabAllInOnePKcbb+0x4d4>
  562cf0:	e595300c 	ldr	r3, [r5, #12]
  562cf4:	e3530000 	cmp	r3, #0	; 0x0
  562cf8:	1a000008 	bne	562d20 <_Z12grabAllInOnePKcbb+0x4c0>
  562cfc:	e59f0484 	ldr	r0, [pc, #1156]	; 563188 <_Z12grabAllInOnePKcbb+0x928>
  562d00:	e3a010a6 	mov	r1, #166	; 0xa6
  562d04:	e59f2480 	ldr	r2, [pc, #1152]	; 56318c <_Z12grabAllInOnePKcbb+0x92c>
  562d08:	e59f3480 	ldr	r3, [pc, #1152]	; 563190 <_Z12grabAllInOnePKcbb+0x930>
  562d0c:	e08f0000 	add	r0, pc, r0
  562d10:	e08f2002 	add	r2, pc, r2
  562d14:	e08f3003 	add	r3, pc, r3
  562d18:	ebf83998 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  562d1c:	e595300c 	ldr	r3, [r5, #12]
  562d20:	e1a00003 	mov	r0, r3
  562d24:	e1a01007 	mov	r1, r7
  562d28:	e5933000 	ldr	r3, [r3]
  562d2c:	e1a0e00f 	mov	lr, pc
  562d30:	e593f070 	ldr	pc, [r3, #112]
  562d34:	e5973008 	ldr	r3, [r7, #8]
  562d38:	e3530000 	cmp	r3, #0	; 0x0
  562d3c:	0a000010 	beq	562d84 <_Z12grabAllInOnePKcbb+0x524>
  562d40:	e595300c 	ldr	r3, [r5, #12]
  562d44:	e3530000 	cmp	r3, #0	; 0x0
  562d48:	1a000008 	bne	562d70 <_Z12grabAllInOnePKcbb+0x510>
  562d4c:	e59f0440 	ldr	r0, [pc, #1088]	; 563194 <_Z12grabAllInOnePKcbb+0x934>
  562d50:	e3a010a6 	mov	r1, #166	; 0xa6
  562d54:	e59f243c 	ldr	r2, [pc, #1084]	; 563198 <_Z12grabAllInOnePKcbb+0x938>
  562d58:	e59f343c 	ldr	r3, [pc, #1084]	; 56319c <_Z12grabAllInOnePKcbb+0x93c>
  562d5c:	e08f0000 	add	r0, pc, r0
  562d60:	e08f2002 	add	r2, pc, r2
  562d64:	e08f3003 	add	r3, pc, r3
  562d68:	ebf83984 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  562d6c:	e595300c 	ldr	r3, [r5, #12]
  562d70:	e1a00003 	mov	r0, r3
  562d74:	e2871008 	add	r1, r7, #8	; 0x8
  562d78:	e5933000 	ldr	r3, [r3]
  562d7c:	e1a0e00f 	mov	lr, pc
  562d80:	e593f070 	ldr	pc, [r3, #112]
  562d84:	e5973010 	ldr	r3, [r7, #16]
  562d88:	e3530000 	cmp	r3, #0	; 0x0
  562d8c:	0a000010 	beq	562dd4 <_Z12grabAllInOnePKcbb+0x574>
  562d90:	e595300c 	ldr	r3, [r5, #12]
  562d94:	e3530000 	cmp	r3, #0	; 0x0
  562d98:	1a000008 	bne	562dc0 <_Z12grabAllInOnePKcbb+0x560>
  562d9c:	e59f03fc 	ldr	r0, [pc, #1020]	; 5631a0 <_Z12grabAllInOnePKcbb+0x940>
  562da0:	e3a010a6 	mov	r1, #166	; 0xa6
  562da4:	e59f23f8 	ldr	r2, [pc, #1016]	; 5631a4 <_Z12grabAllInOnePKcbb+0x944>
  562da8:	e59f33f8 	ldr	r3, [pc, #1016]	; 5631a8 <_Z12grabAllInOnePKcbb+0x948>
  562dac:	e08f0000 	add	r0, pc, r0
  562db0:	e08f2002 	add	r2, pc, r2
  562db4:	e08f3003 	add	r3, pc, r3
  562db8:	ebf83970 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  562dbc:	e595300c 	ldr	r3, [r5, #12]
  562dc0:	e1a00003 	mov	r0, r3
  562dc4:	e2871010 	add	r1, r7, #16	; 0x10
  562dc8:	e5933000 	ldr	r3, [r3]
  562dcc:	e1a0e00f 	mov	lr, pc
  562dd0:	e593f070 	ldr	pc, [r3, #112]
  562dd4:	e5973018 	ldr	r3, [r7, #24]
  562dd8:	e3530000 	cmp	r3, #0	; 0x0
  562ddc:	0a000010 	beq	562e24 <_Z12grabAllInOnePKcbb+0x5c4>
  562de0:	e595300c 	ldr	r3, [r5, #12]
  562de4:	e3530000 	cmp	r3, #0	; 0x0
  562de8:	1a000008 	bne	562e10 <_Z12grabAllInOnePKcbb+0x5b0>
  562dec:	e59f03b8 	ldr	r0, [pc, #952]	; 5631ac <_Z12grabAllInOnePKcbb+0x94c>
  562df0:	e3a010a6 	mov	r1, #166	; 0xa6
  562df4:	e59f23b4 	ldr	r2, [pc, #948]	; 5631b0 <_Z12grabAllInOnePKcbb+0x950>
  562df8:	e59f33b4 	ldr	r3, [pc, #948]	; 5631b4 <_Z12grabAllInOnePKcbb+0x954>
  562dfc:	e08f0000 	add	r0, pc, r0
  562e00:	e08f2002 	add	r2, pc, r2
  562e04:	e08f3003 	add	r3, pc, r3
  562e08:	ebf8395c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  562e0c:	e595300c 	ldr	r3, [r5, #12]
  562e10:	e1a00003 	mov	r0, r3
  562e14:	e2871018 	add	r1, r7, #24	; 0x18
  562e18:	e5933000 	ldr	r3, [r3]
  562e1c:	e1a0e00f 	mov	lr, pc
  562e20:	e593f070 	ldr	pc, [r3, #112]
  562e24:	e5973020 	ldr	r3, [r7, #32]
  562e28:	e3530000 	cmp	r3, #0	; 0x0
  562e2c:	0a000010 	beq	562e74 <_Z12grabAllInOnePKcbb+0x614>
  562e30:	e595300c 	ldr	r3, [r5, #12]
  562e34:	e3530000 	cmp	r3, #0	; 0x0
  562e38:	1a000008 	bne	562e60 <_Z12grabAllInOnePKcbb+0x600>
  562e3c:	e59f0374 	ldr	r0, [pc, #884]	; 5631b8 <_Z12grabAllInOnePKcbb+0x958>
  562e40:	e3a010a6 	mov	r1, #166	; 0xa6
  562e44:	e59f2370 	ldr	r2, [pc, #880]	; 5631bc <_Z12grabAllInOnePKcbb+0x95c>
  562e48:	e59f3370 	ldr	r3, [pc, #880]	; 5631c0 <_Z12grabAllInOnePKcbb+0x960>
  562e4c:	e08f0000 	add	r0, pc, r0
  562e50:	e08f2002 	add	r2, pc, r2
  562e54:	e08f3003 	add	r3, pc, r3
  562e58:	ebf83948 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  562e5c:	e595300c 	ldr	r3, [r5, #12]
  562e60:	e1a00003 	mov	r0, r3
  562e64:	e2871020 	add	r1, r7, #32	; 0x20
  562e68:	e5933000 	ldr	r3, [r3]
  562e6c:	e1a0e00f 	mov	lr, pc
  562e70:	e593f070 	ldr	pc, [r3, #112]
  562e74:	e5973028 	ldr	r3, [r7, #40]
  562e78:	e3530000 	cmp	r3, #0	; 0x0
  562e7c:	0a000010 	beq	562ec4 <_Z12grabAllInOnePKcbb+0x664>
  562e80:	e595300c 	ldr	r3, [r5, #12]
  562e84:	e3530000 	cmp	r3, #0	; 0x0
  562e88:	1a000008 	bne	562eb0 <_Z12grabAllInOnePKcbb+0x650>
  562e8c:	e59f0330 	ldr	r0, [pc, #816]	; 5631c4 <_Z12grabAllInOnePKcbb+0x964>
  562e90:	e3a010a6 	mov	r1, #166	; 0xa6
  562e94:	e59f232c 	ldr	r2, [pc, #812]	; 5631c8 <_Z12grabAllInOnePKcbb+0x968>
  562e98:	e59f332c 	ldr	r3, [pc, #812]	; 5631cc <_Z12grabAllInOnePKcbb+0x96c>
  562e9c:	e08f0000 	add	r0, pc, r0
  562ea0:	e08f2002 	add	r2, pc, r2
  562ea4:	e08f3003 	add	r3, pc, r3
  562ea8:	ebf83934 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  562eac:	e595300c 	ldr	r3, [r5, #12]
  562eb0:	e1a00003 	mov	r0, r3
  562eb4:	e2871028 	add	r1, r7, #40	; 0x28
  562eb8:	e5933000 	ldr	r3, [r3]
  562ebc:	e1a0e00f 	mov	lr, pc
  562ec0:	e593f070 	ldr	pc, [r3, #112]
  562ec4:	e5977000 	ldr	r7, [r7]
  562ec8:	e1a00005 	mov	r0, r5
  562ecc:	e5953000 	ldr	r3, [r5]
  562ed0:	e1a0e00f 	mov	lr, pc
  562ed4:	e593f008 	ldr	pc, [r3, #8]
  562ed8:	e59730fc 	ldr	r3, [r7, #252]
  562edc:	e58750fc 	str	r5, [r7, #252]
  562ee0:	e3530000 	cmp	r3, #0	; 0x0
  562ee4:	0a000003 	beq	562ef8 <_Z12grabAllInOnePKcbb+0x698>
  562ee8:	e1a00003 	mov	r0, r3
  562eec:	e5933000 	ldr	r3, [r3]
  562ef0:	e1a0e00f 	mov	lr, pc
  562ef4:	e593f00c 	ldr	pc, [r3, #12]
  562ef8:	e3a07001 	mov	r7, #1	; 0x1
  562efc:	e2850054 	add	r0, r5, #84	; 0x54
  562f00:	e5c57004 	strb	r7, [r5, #4]
  562f04:	ebfda11b 	bl	4cb378 <_ZN12AnimatorTree5resetEv>
  562f08:	e5952064 	ldr	r2, [r5, #100]
  562f0c:	e595300c 	ldr	r3, [r5, #12]
  562f10:	e0824004 	add	r4, r2, r4
  562f14:	e5854078 	str	r4, [r5, #120]
  562f18:	e59d200c 	ldr	r2, [sp, #12]
  562f1c:	e3530000 	cmp	r3, #0	; 0x0
  562f20:	e5823000 	str	r3, [r2]
  562f24:	0afffed0 	beq	562a6c <_Z12grabAllInOnePKcbb+0x20c>
  562f28:	e5932000 	ldr	r2, [r3]
  562f2c:	e1a01007 	mov	r1, r7
  562f30:	e512000c 	ldr	r0, [r2, #-12]
  562f34:	e2800004 	add	r0, r0, #4	; 0x4
  562f38:	e0830000 	add	r0, r3, r0
  562f3c:	ebf88f3f 	bl	386c40 <__aeabi_uwrite8+0x610>
  562f40:	eafffec9 	b	562a6c <_Z12grabAllInOnePKcbb+0x20c>
  562f44:	e5973000 	ldr	r3, [r7]
  562f48:	e1a00007 	mov	r0, r7
  562f4c:	e3a01001 	mov	r1, #1	; 0x1
  562f50:	e1a0e00f 	mov	lr, pc
  562f54:	e593f054 	ldr	pc, [r3, #84]
  562f58:	e59730f8 	ldr	r3, [r7, #248]
  562f5c:	e3833a02 	orr	r3, r3, #8192	; 0x2000
  562f60:	e58730f8 	str	r3, [r7, #248]
  562f64:	eafffefb 	b	562b58 <_Z12grabAllInOnePKcbb+0x2f8>
  562f68:	e5973000 	ldr	r3, [r7]
  562f6c:	e1a00007 	mov	r0, r7
  562f70:	e3a01001 	mov	r1, #1	; 0x1
  562f74:	e1a0e00f 	mov	lr, pc
  562f78:	e593f054 	ldr	pc, [r3, #84]
  562f7c:	e59730f8 	ldr	r3, [r7, #248]
  562f80:	e3833a02 	orr	r3, r3, #8192	; 0x2000
  562f84:	e58730f8 	str	r3, [r7, #248]
  562f88:	eaffff03 	b	562b9c <_Z12grabAllInOnePKcbb+0x33c>
  562f8c:	e5973000 	ldr	r3, [r7]
  562f90:	e1a00007 	mov	r0, r7
  562f94:	e3a01001 	mov	r1, #1	; 0x1
  562f98:	e1a0e00f 	mov	lr, pc
  562f9c:	e593f054 	ldr	pc, [r3, #84]
  562fa0:	e59730f8 	ldr	r3, [r7, #248]
  562fa4:	e3833a02 	orr	r3, r3, #8192	; 0x2000
  562fa8:	e58730f8 	str	r3, [r7, #248]
  562fac:	eaffff0b 	b	562be0 <_Z12grabAllInOnePKcbb+0x380>
  562fb0:	e5973000 	ldr	r3, [r7]
  562fb4:	e1a00007 	mov	r0, r7
  562fb8:	e3a01001 	mov	r1, #1	; 0x1
  562fbc:	e1a0e00f 	mov	lr, pc
  562fc0:	e593f054 	ldr	pc, [r3, #84]
  562fc4:	e59730f8 	ldr	r3, [r7, #248]
  562fc8:	e3833a02 	orr	r3, r3, #8192	; 0x2000
  562fcc:	e58730f8 	str	r3, [r7, #248]
  562fd0:	eaffff13 	b	562c24 <_Z12grabAllInOnePKcbb+0x3c4>
  562fd4:	e5973000 	ldr	r3, [r7]
  562fd8:	e1a00007 	mov	r0, r7
  562fdc:	e3a01001 	mov	r1, #1	; 0x1
  562fe0:	e1a0e00f 	mov	lr, pc
  562fe4:	e593f054 	ldr	pc, [r3, #84]
  562fe8:	e59730f8 	ldr	r3, [r7, #248]
  562fec:	e3833a02 	orr	r3, r3, #8192	; 0x2000
  562ff0:	e58730f8 	str	r3, [r7, #248]
  562ff4:	eaffff1b 	b	562c68 <_Z12grabAllInOnePKcbb+0x408>
  562ff8:	e59d0008 	ldr	r0, [sp, #8]
  562ffc:	ebfa472f 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  563000:	e59f01c8 	ldr	r0, [pc, #456]	; 5631d0 <_Z12grabAllInOnePKcbb+0x970>
  563004:	e08f0000 	add	r0, pc, r0
  563008:	eb0e6095 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  56300c:	e7953009 	ldr	r3, [r5, r9]
  563010:	e3a00000 	mov	r0, #0	; 0x0
  563014:	e083300b 	add	r3, r3, fp
  563018:	e5932034 	ldr	r2, [r3, #52]
  56301c:	e5931038 	ldr	r1, [r3, #56]
  563020:	e58d0018 	str	r0, [sp, #24]
  563024:	e0620001 	rsb	r0, r2, r1
  563028:	e1a00140 	asr	r0, r0, #2
  56302c:	e58d0008 	str	r0, [sp, #8]
  563030:	e2900001 	adds	r0, r0, #1	; 0x1
  563034:	20822100 	addcs	r2, r2, r0, lsl #2
  563038:	25832038 	strcs	r2, [r3, #56]
  56303c:	2a000003 	bcs	563050 <_Z12grabAllInOnePKcbb+0x7f0>
  563040:	e59d0014 	ldr	r0, [sp, #20]
  563044:	e3a02001 	mov	r2, #1	; 0x1
  563048:	e28d3018 	add	r3, sp, #24	; 0x18
  56304c:	eb00d174 	bl	597624 <_ZNSt6vectorIP12AllInOneInfo13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  563050:	e59f117c 	ldr	r1, [pc, #380]	; 5631d4 <_Z12grabAllInOnePKcbb+0x974>
  563054:	e30022c5 	movw	r2, #709	; 0x2c5
  563058:	e3a03001 	mov	r3, #1	; 0x1
  56305c:	e3a00098 	mov	r0, #152	; 0x98
  563060:	e08f1001 	add	r1, pc, r1
  563064:	e3a08000 	mov	r8, #0	; 0x0
  563068:	ebf8a48f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  56306c:	e59f3164 	ldr	r3, [pc, #356]	; 5631d8 <_Z12grabAllInOnePKcbb+0x978>
  563070:	e7953003 	ldr	r3, [r5, r3]
  563074:	e2833008 	add	r3, r3, #8	; 0x8
  563078:	e1a0a000 	mov	sl, r0
  56307c:	e2800010 	add	r0, r0, #16	; 0x10
  563080:	e58a3000 	str	r3, [sl]
  563084:	e58a800c 	str	r8, [sl, #12]
  563088:	ebfdafd1 	bl	4cefd4 <_ZN17SceneAnimationSetC1Ev>
  56308c:	e28a0054 	add	r0, sl, #84	; 0x54
  563090:	ebfd9c99 	bl	4ca2fc <_ZN12AnimatorTreeC1Ev>
  563094:	e59f3140 	ldr	r3, [pc, #320]	; 5631dc <_Z12grabAllInOnePKcbb+0x97c>
  563098:	e7959009 	ldr	r9, [r5, r9]
  56309c:	e3e02000 	mvn	r2, #0	; 0x0
  5630a0:	e58a8008 	str	r8, [sl, #8]
  5630a4:	e1a0000a 	mov	r0, sl
  5630a8:	e7953003 	ldr	r3, [r5, r3]
  5630ac:	e089b00b 	add	fp, r9, fp
  5630b0:	e58a2094 	str	r2, [sl, #148]
  5630b4:	e0897307 	add	r7, r9, r7, lsl #6
  5630b8:	e59d1010 	ldr	r1, [sp, #16]
  5630bc:	e2833008 	add	r3, r3, #8	; 0x8
  5630c0:	e58a8064 	str	r8, [sl, #100]
  5630c4:	e58a3070 	str	r3, [sl, #112]
  5630c8:	e58a8068 	str	r8, [sl, #104]
  5630cc:	e58a806c 	str	r8, [sl, #108]
  5630d0:	e58a8074 	str	r8, [sl, #116]
  5630d4:	e58a807c 	str	r8, [sl, #124]
  5630d8:	e58a808c 	str	r8, [sl, #140]
  5630dc:	e58a8090 	str	r8, [sl, #144]
  5630e0:	e5ca8004 	strb	r8, [sl, #4]
  5630e4:	e59b3034 	ldr	r3, [fp, #52]
  5630e8:	e59d2008 	ldr	r2, [sp, #8]
  5630ec:	e783a102 	str	sl, [r3, r2, lsl #2]
  5630f0:	ebfff650 	bl	560a38 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition>
  5630f4:	e5973034 	ldr	r3, [r7, #52]
  5630f8:	e59dc008 	ldr	ip, [sp, #8]
  5630fc:	e793510c 	ldr	r5, [r3, ip, lsl #2]
  563100:	eafffe69 	b	562aac <_Z12grabAllInOnePKcbb+0x24c>
  563104:	e1a00003 	mov	r0, r3
  563108:	e58d3004 	str	r3, [sp, #4]
  56310c:	ebf83769 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  563110:	e3500000 	cmp	r0, #0	; 0x0
  563114:	0afffe27 	beq	5629b8 <_Z12grabAllInOnePKcbb+0x158>
  563118:	e59f80c0 	ldr	r8, [pc, #192]	; 5631e0 <_Z12grabAllInOnePKcbb+0x980>
  56311c:	e3a01001 	mov	r1, #1	; 0x1
  563120:	e08f8008 	add	r8, pc, r8
  563124:	e1a00008 	mov	r0, r8
  563128:	eb0e6020 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  56312c:	e59d3004 	ldr	r3, [sp, #4]
  563130:	e1a00003 	mov	r0, r3
  563134:	ebf8380d 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  563138:	e59f30a4 	ldr	r3, [pc, #164]	; 5631e4 <_Z12grabAllInOnePKcbb+0x984>
  56313c:	e1a00008 	mov	r0, r8
  563140:	e7951003 	ldr	r1, [r5, r3]
  563144:	e59f309c 	ldr	r3, [pc, #156]	; 5631e8 <_Z12grabAllInOnePKcbb+0x988>
  563148:	e7952003 	ldr	r2, [r5, r3]
  56314c:	ebf83633 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  563150:	eafffe18 	b	5629b8 <_Z12grabAllInOnePKcbb+0x158>
  563154:	e1a05003 	mov	r5, r3
  563158:	eafffe53 	b	562aac <_Z12grabAllInOnePKcbb+0x24c>
  56315c:	e1a01000 	mov	r1, r0
  563160:	e59d000c 	ldr	r0, [sp, #12]
  563164:	eb00d787 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  563168:	eafffe41 	b	562a74 <_Z12grabAllInOnePKcbb+0x214>
  56316c:	00922c28 	.word	0x00922c28
  563170:	007d6980 	.word	0x007d6980
  563174:	00003170 	.word	0x00003170
  563178:	00acdb8c 	.word	0x00acdb8c
  56317c:	00acdbbc 	.word	0x00acdbbc
  563180:	00acdb88 	.word	0x00acdb88
  563184:	00acdae8 	.word	0x00acdae8
  563188:	007c7088 	.word	0x007c7088
  56318c:	007ecc70 	.word	0x007ecc70
  563190:	007c70bc 	.word	0x007c70bc
  563194:	007c7038 	.word	0x007c7038
  563198:	007ecc20 	.word	0x007ecc20
  56319c:	007c706c 	.word	0x007c706c
  5631a0:	007c6fe8 	.word	0x007c6fe8
  5631a4:	007ecbd0 	.word	0x007ecbd0
  5631a8:	007c701c 	.word	0x007c701c
  5631ac:	007c6f98 	.word	0x007c6f98
  5631b0:	007ecb80 	.word	0x007ecb80
  5631b4:	007c6fcc 	.word	0x007c6fcc
  5631b8:	007c6f48 	.word	0x007c6f48
  5631bc:	007ecb30 	.word	0x007ecb30
  5631c0:	007c6f7c 	.word	0x007c6f7c
  5631c4:	007c6ef8 	.word	0x007c6ef8
  5631c8:	007ecae0 	.word	0x007ecae0
  5631cc:	007c6f2c 	.word	0x007c6f2c
  5631d0:	00acd548 	.word	0x00acd548
  5631d4:	007eb590 	.word	0x007eb590
  5631d8:	00004488 	.word	0x00004488
  5631dc:	00000d8c 	.word	0x00000d8c
  5631e0:	00acd42c 	.word	0x00acd42c
  5631e4:	00002d60 	.word	0x00002d60
  5631e8:	00001838 	.word	0x00001838

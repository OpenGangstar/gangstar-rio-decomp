/* _ZN11DebugCamera17updateTouchInputsEv
 * DebugCamera::updateTouchInputs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18020
 * Address: 0x00504b6c  Size: 0x220
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18020
 * Status: analysis listing
 */

00504b6c <_ZN11DebugCamera17updateTouchInputsEv>:
  504b6c:	e59f3214 	ldr	r3, [pc, #532]	; 504d88 <_ZN11DebugCamera17updateTouchInputsEv+0x21c>
  504b70:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  504b74:	e79f3003 	ldr	r3, [pc, r3]
  504b78:	e24dd014 	sub	sp, sp, #20	; 0x14
  504b7c:	e1a0a000 	mov	sl, r0
  504b80:	e5935000 	ldr	r5, [r3]
  504b84:	e28d7008 	add	r7, sp, #8	; 0x8
  504b88:	e1a00007 	mov	r0, r7
  504b8c:	e1a0600d 	mov	r6, sp
  504b90:	e1a01005 	mov	r1, r5
  504b94:	e5953000 	ldr	r3, [r5]
  504b98:	e1a0e00f 	mov	lr, pc
  504b9c:	e593f054 	ldr	pc, [r3, #84]
  504ba0:	e58dd000 	str	sp, [sp]
  504ba4:	e58dd004 	str	sp, [sp, #4]
  504ba8:	e59d4008 	ldr	r4, [sp, #8]
  504bac:	ea000011 	b	504bf8 <_ZN11DebugCamera17updateTouchInputsEv+0x8c>
  504bb0:	e5941008 	ldr	r1, [r4, #8]
  504bb4:	e5953000 	ldr	r3, [r5]
  504bb8:	e1a0e00f 	mov	lr, pc
  504bbc:	e593f044 	ldr	pc, [r3, #68]
  504bc0:	e5941008 	ldr	r1, [r4, #8]
  504bc4:	e5953000 	ldr	r3, [r5]
  504bc8:	e1a00005 	mov	r0, r5
  504bcc:	e1a0e00f 	mov	lr, pc
  504bd0:	e593f03c 	ldr	pc, [r3, #60]
  504bd4:	e1a08000 	mov	r8, r0
  504bd8:	e3a0000c 	mov	r0, #12	; 0xc
  504bdc:	ebfa1de1 	bl	38c368 <_Z11CustomAllocj>
  504be0:	e1a0100d 	mov	r1, sp
  504be4:	e1a03000 	mov	r3, r0
  504be8:	e3730008 	cmn	r3, #8	; 0x8
  504bec:	15838008 	strne	r8, [r3, #8]
  504bf0:	eb1cda0a 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  504bf4:	e5944000 	ldr	r4, [r4]
  504bf8:	e1540007 	cmp	r4, r7
  504bfc:	e1a00005 	mov	r0, r5
  504c00:	1affffea 	bne	504bb0 <_ZN11DebugCamera17updateTouchInputsEv+0x44>
  504c04:	e59d1000 	ldr	r1, [sp]
  504c08:	e1510006 	cmp	r1, r6
  504c0c:	e1a00001 	mov	r0, r1
  504c10:	03a02000 	moveq	r2, #0	; 0x0
  504c14:	0a000005 	beq	504c30 <_ZN11DebugCamera17updateTouchInputsEv+0xc4>
  504c18:	e1a03001 	mov	r3, r1
  504c1c:	e3a02000 	mov	r2, #0	; 0x0
  504c20:	e5933000 	ldr	r3, [r3]
  504c24:	e2822001 	add	r2, r2, #1	; 0x1
  504c28:	e1530006 	cmp	r3, r6
  504c2c:	1afffffb 	bne	504c20 <_ZN11DebugCamera17updateTouchInputsEv+0xb4>
  504c30:	e59a305c 	ldr	r3, [sl, #92]
  504c34:	e1530002 	cmp	r3, r2
  504c38:	0a000026 	beq	504cd8 <_ZN11DebugCamera17updateTouchInputsEv+0x16c>
  504c3c:	e1510006 	cmp	r1, r6
  504c40:	0a000048 	beq	504d68 <_ZN11DebugCamera17updateTouchInputsEv+0x1fc>
  504c44:	e3a03000 	mov	r3, #0	; 0x0
  504c48:	e5900000 	ldr	r0, [r0]
  504c4c:	e2833001 	add	r3, r3, #1	; 0x1
  504c50:	e1500006 	cmp	r0, r6
  504c54:	1afffffb 	bne	504c48 <_ZN11DebugCamera17updateTouchInputsEv+0xdc>
  504c58:	e3530001 	cmp	r3, #1	; 0x1
  504c5c:	e58a305c 	str	r3, [sl, #92]
  504c60:	0a000015 	beq	504cbc <_ZN11DebugCamera17updateTouchInputsEv+0x150>
  504c64:	e3530002 	cmp	r3, #2	; 0x2
  504c68:	0a000023 	beq	504cfc <_ZN11DebugCamera17updateTouchInputsEv+0x190>
  504c6c:	e1a00001 	mov	r0, r1
  504c70:	e1500006 	cmp	r0, r6
  504c74:	0a000005 	beq	504c90 <_ZN11DebugCamera17updateTouchInputsEv+0x124>
  504c78:	e5904000 	ldr	r4, [r0]
  504c7c:	e3a01000 	mov	r1, #0	; 0x0
  504c80:	ebfa1dbe 	bl	38c380 <_Z10CustomFreePvi>
  504c84:	e1540006 	cmp	r4, r6
  504c88:	e1a00004 	mov	r0, r4
  504c8c:	1afffff9 	bne	504c78 <_ZN11DebugCamera17updateTouchInputsEv+0x10c>
  504c90:	e59d0008 	ldr	r0, [sp, #8]
  504c94:	e1500007 	cmp	r0, r7
  504c98:	0a000005 	beq	504cb4 <_ZN11DebugCamera17updateTouchInputsEv+0x148>
  504c9c:	e5904000 	ldr	r4, [r0]
  504ca0:	e3a01000 	mov	r1, #0	; 0x0
  504ca4:	ebfa1db5 	bl	38c380 <_Z10CustomFreePvi>
  504ca8:	e1540007 	cmp	r4, r7
  504cac:	e1a00004 	mov	r0, r4
  504cb0:	1afffff9 	bne	504c9c <_ZN11DebugCamera17updateTouchInputsEv+0x130>
  504cb4:	e28dd014 	add	sp, sp, #20	; 0x14
  504cb8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  504cbc:	e5913008 	ldr	r3, [r1, #8]
  504cc0:	e1a00001 	mov	r0, r1
  504cc4:	e1d320f0 	ldrsh	r2, [r3]
  504cc8:	e1d330f2 	ldrsh	r3, [r3, #2]
  504ccc:	e58a2064 	str	r2, [sl, #100]
  504cd0:	e58a3068 	str	r3, [sl, #104]
  504cd4:	eaffffe5 	b	504c70 <_ZN11DebugCamera17updateTouchInputsEv+0x104>
  504cd8:	e3520001 	cmp	r2, #1	; 0x1
  504cdc:	0a000024 	beq	504d74 <_ZN11DebugCamera17updateTouchInputsEv+0x208>
  504ce0:	e3520002 	cmp	r2, #2	; 0x2
  504ce4:	1affffe1 	bne	504c70 <_ZN11DebugCamera17updateTouchInputsEv+0x104>
  504ce8:	e1a0000a 	mov	r0, sl
  504cec:	e1a0100d 	mov	r1, sp
  504cf0:	eb000057 	bl	504e54 <_ZN11DebugCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>
  504cf4:	e59d0000 	ldr	r0, [sp]
  504cf8:	eaffffdc 	b	504c70 <_ZN11DebugCamera17updateTouchInputsEv+0x104>
  504cfc:	e59d3004 	ldr	r3, [sp, #4]
  504d00:	e5912008 	ldr	r2, [r1, #8]
  504d04:	e5933008 	ldr	r3, [r3, #8]
  504d08:	e1d2c0f2 	ldrsh	ip, [r2, #2]
  504d0c:	e1d220f0 	ldrsh	r2, [r2]
  504d10:	e1d300f2 	ldrsh	r0, [r3, #2]
  504d14:	e1d330f0 	ldrsh	r3, [r3]
  504d18:	e060000c 	rsb	r0, r0, ip
  504d1c:	ee060a10 	fmsr	s12, r0
  504d20:	eeb86bc6 	fsitod	d6, s12
  504d24:	e0633002 	rsb	r3, r3, r2
  504d28:	ee073a10 	fmsr	s14, r3
  504d2c:	ee266b06 	fmuld	d6, d6, d6
  504d30:	eeb87bc7 	fsitod	d7, s14
  504d34:	ee076b07 	fmacd	d6, d7, d7
  504d38:	eeb17bc6 	fsqrtd	d7, d6
  504d3c:	eeb47b47 	fcmpd	d7, d7
  504d40:	eef1fa10 	fmstat
  504d44:	0a000003 	beq	504d58 <_ZN11DebugCamera17updateTouchInputsEv+0x1ec>
  504d48:	ec510b16 	vmov	r0, r1, d6
  504d4c:	ebf9aee5 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  504d50:	ec410b17 	vmov	d7, r0, r1
  504d54:	e59d1000 	ldr	r1, [sp]
  504d58:	eebd7bc7 	ftosizd	s14, d7
  504d5c:	e1a00001 	mov	r0, r1
  504d60:	ed8a7a18 	fsts	s14, [sl, #96]
  504d64:	eaffffc1 	b	504c70 <_ZN11DebugCamera17updateTouchInputsEv+0x104>
  504d68:	e3a03000 	mov	r3, #0	; 0x0
  504d6c:	e58a305c 	str	r3, [sl, #92]
  504d70:	eaffffbd 	b	504c6c <_ZN11DebugCamera17updateTouchInputsEv+0x100>
  504d74:	e1a0000a 	mov	r0, sl
  504d78:	e1a0100d 	mov	r1, sp
  504d7c:	eb000002 	bl	504d8c <_ZN11DebugCamera6scrollERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>
  504d80:	e59d0000 	ldr	r0, [sp]
  504d84:	eaffffb9 	b	504c70 <_ZN11DebugCamera17updateTouchInputsEv+0x104>
  504d88:	00980f84 	.word	0x00980f84

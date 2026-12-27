/* _ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE
 * SlideControl::SlideControl(ASprite*, int, int, SlideControl::SlideControlMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27657
 * Address: 0x00439ad8  Size: 0x2cc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27657
 * Status: analysis listing
 */

00439ad8 <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE>:
  439ad8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  439adc:	ed2d8b02 	vstmdb	sp!, {d8}
  439ae0:	e1a04000 	mov	r4, r0
  439ae4:	ed9f8aab 	flds	s16, [pc, #684]
  439ae8:	e1a06003 	mov	r6, r3
  439aec:	e59f52a8 	ldr	r5, [pc, #680]	; 439d9c <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE+0x2c4>
  439af0:	e3a03001 	mov	r3, #1	; 0x1
  439af4:	e3a08000 	mov	r8, #0	; 0x0
  439af8:	ebffe1c3 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  439afc:	e59f329c 	ldr	r3, [pc, #668]	; 439da0 <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE+0x2c8>
  439b00:	e08f5005 	add	r5, pc, r5
  439b04:	e5846094 	str	r6, [r4, #148]
  439b08:	e59d2028 	ldr	r2, [sp, #40]
  439b0c:	ed848a1f 	fsts	s16, [r4, #124]
  439b10:	e7953003 	ldr	r3, [r5, r3]
  439b14:	ed848a20 	fsts	s16, [r4, #128]
  439b18:	e5941030 	ldr	r1, [r4, #48]
  439b1c:	ed848a21 	fsts	s16, [r4, #132]
  439b20:	e5842078 	str	r2, [r4, #120]
  439b24:	ed848a22 	fsts	s16, [r4, #136]
  439b28:	e2832080 	add	r2, r3, #128	; 0x80
  439b2c:	ed848a23 	fsts	s16, [r4, #140]
  439b30:	e584200c 	str	r2, [r4, #12]
  439b34:	e2832008 	add	r2, r3, #8	; 0x8
  439b38:	e5c48090 	strb	r8, [r4, #144]
  439b3c:	e2833060 	add	r3, r3, #96	; 0x60
  439b40:	e884000c 	stm	r4, {r2, r3}
  439b44:	e5c48091 	strb	r8, [r4, #145]
  439b48:	e594002c 	ldr	r0, [r4, #44]
  439b4c:	eb06c5aa 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  439b50:	e1a03000 	mov	r3, r0
  439b54:	e594002c 	ldr	r0, [r4, #44]
  439b58:	e5d31015 	ldrb	r1, [r3, #21]
  439b5c:	e5d33014 	ldrb	r3, [r3, #20]
  439b60:	e1831401 	orr	r1, r3, r1, lsl #8
  439b64:	e6bf1071 	sxth	r1, r1
  439b68:	eb06c5aa 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  439b6c:	e1a06000 	mov	r6, r0
  439b70:	e594002c 	ldr	r0, [r4, #44]
  439b74:	e5d61001 	ldrb	r1, [r6, #1]
  439b78:	e5d63000 	ldrb	r3, [r6]
  439b7c:	e1831401 	orr	r1, r3, r1, lsl #8
  439b80:	eb06c5a9 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  439b84:	e5941094 	ldr	r1, [r4, #148]
  439b88:	e1a07000 	mov	r7, r0
  439b8c:	e594002c 	ldr	r0, [r4, #44]
  439b90:	eb06c599 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  439b94:	e1a03000 	mov	r3, r0
  439b98:	e594002c 	ldr	r0, [r4, #44]
  439b9c:	e5d31015 	ldrb	r1, [r3, #21]
  439ba0:	e5d33014 	ldrb	r3, [r3, #20]
  439ba4:	e1831401 	orr	r1, r3, r1, lsl #8
  439ba8:	e6bf1071 	sxth	r1, r1
  439bac:	eb06c599 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  439bb0:	ed848a21 	fsts	s16, [r4, #132]
  439bb4:	ed848a20 	fsts	s16, [r4, #128]
  439bb8:	e5d01001 	ldrb	r1, [r0, #1]
  439bbc:	e1a05000 	mov	r5, r0
  439bc0:	e5d03000 	ldrb	r3, [r0]
  439bc4:	e594002c 	ldr	r0, [r4, #44]
  439bc8:	e1831401 	orr	r1, r3, r1, lsl #8
  439bcc:	eb06c596 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  439bd0:	e5d59005 	ldrb	r9, [r5, #5]
  439bd4:	e5d5a003 	ldrb	sl, [r5, #3]
  439bd8:	e5d0c009 	ldrb	ip, [r0, #9]
  439bdc:	e5d02007 	ldrb	r2, [r0, #7]
  439be0:	e5d01008 	ldrb	r1, [r0, #8]
  439be4:	e5d03006 	ldrb	r3, [r0, #6]
  439be8:	e181140c 	orr	r1, r1, ip, lsl #8
  439bec:	e5d5c004 	ldrb	ip, [r5, #4]
  439bf0:	e1833402 	orr	r3, r3, r2, lsl #8
  439bf4:	e5d52002 	ldrb	r2, [r5, #2]
  439bf8:	e7ae30d3 	sbfx	r3, r3, #1, #15
  439bfc:	e7ae10d1 	sbfx	r1, r1, #1, #15
  439c00:	e18cc409 	orr	ip, ip, r9, lsl #8
  439c04:	e182240a 	orr	r2, r2, sl, lsl #8
  439c08:	e6b32072 	sxtah	r2, r3, r2
  439c0c:	e6b1c07c 	sxtah	ip, r1, ip
  439c10:	ee072a90 	fmsr	s15, r2
  439c14:	ee07ca10 	fmsr	s14, ip
  439c18:	eef87ae7 	fsitos	s15, s15
  439c1c:	e5943078 	ldr	r3, [r4, #120]
  439c20:	e1530008 	cmp	r3, r8
  439c24:	eeb87ac7 	fsitos	s14, s14
  439c28:	edc47a22 	fsts	s15, [r4, #136]
  439c2c:	ed847a23 	fsts	s14, [r4, #140]
  439c30:	0a00002c 	beq	439ce8 <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE+0x210>
  439c34:	e5c48092 	strb	r8, [r4, #146]
  439c38:	e5d78007 	ldrb	r8, [r7, #7]
  439c3c:	e5d72006 	ldrb	r2, [r7, #6]
  439c40:	e5d03007 	ldrb	r3, [r0, #7]
  439c44:	e5d01006 	ldrb	r1, [r0, #6]
  439c48:	e1828408 	orr	r8, r2, r8, lsl #8
  439c4c:	e5d5a005 	ldrb	sl, [r5, #5]
  439c50:	e5d62005 	ldrb	r2, [r6, #5]
  439c54:	e1813403 	orr	r3, r1, r3, lsl #8
  439c58:	e5d6c004 	ldrb	ip, [r6, #4]
  439c5c:	e6bf8078 	sxth	r8, r8
  439c60:	e5d51004 	ldrb	r1, [r5, #4]
  439c64:	e6bf3073 	sxth	r3, r3
  439c68:	e18c2402 	orr	r2, ip, r2, lsl #8
  439c6c:	e0633008 	rsb	r3, r3, r8
  439c70:	e181140a 	orr	r1, r1, sl, lsl #8
  439c74:	e6bf2072 	sxth	r2, r2
  439c78:	e1a030c3 	asr	r3, r3, #1
  439c7c:	e6bf1071 	sxth	r1, r1
  439c80:	e0622001 	rsb	r2, r2, r1
  439c84:	e0632002 	rsb	r2, r3, r2
  439c88:	e5842070 	str	r2, [r4, #112]
  439c8c:	e5d6c005 	ldrb	ip, [r6, #5]
  439c90:	e5d61004 	ldrb	r1, [r6, #4]
  439c94:	e5d08009 	ldrb	r8, [r0, #9]
  439c98:	e5d72009 	ldrb	r2, [r7, #9]
  439c9c:	e181c40c 	orr	ip, r1, ip, lsl #8
  439ca0:	e5d56005 	ldrb	r6, [r5, #5]
  439ca4:	e5d00008 	ldrb	r0, [r0, #8]
  439ca8:	e6bfc07c 	sxth	ip, ip
  439cac:	e5d77008 	ldrb	r7, [r7, #8]
  439cb0:	e5d51004 	ldrb	r1, [r5, #4]
  439cb4:	e1800408 	orr	r0, r0, r8, lsl #8
  439cb8:	e1872402 	orr	r2, r7, r2, lsl #8
  439cbc:	e1811406 	orr	r1, r1, r6, lsl #8
  439cc0:	e6bc2072 	sxtah	r2, ip, r2
  439cc4:	e6bf0070 	sxth	r0, r0
  439cc8:	e0602002 	rsb	r2, r0, r2
  439ccc:	e6bf1071 	sxth	r1, r1
  439cd0:	e0612002 	rsb	r2, r1, r2
  439cd4:	e0633002 	rsb	r3, r3, r2
  439cd8:	e5843074 	str	r3, [r4, #116]
  439cdc:	e1a00004 	mov	r0, r4
  439ce0:	ecbd8b02 	vldmia	sp!, {d8}
  439ce4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  439ce8:	e3a03001 	mov	r3, #1	; 0x1
  439cec:	e5c43092 	strb	r3, [r4, #146]
  439cf0:	e5d78009 	ldrb	r8, [r7, #9]
  439cf4:	e5d03009 	ldrb	r3, [r0, #9]
  439cf8:	e5d72008 	ldrb	r2, [r7, #8]
  439cfc:	e5d01008 	ldrb	r1, [r0, #8]
  439d00:	e5d5a003 	ldrb	sl, [r5, #3]
  439d04:	e1828408 	orr	r8, r2, r8, lsl #8
  439d08:	e5d62003 	ldrb	r2, [r6, #3]
  439d0c:	e1813403 	orr	r3, r1, r3, lsl #8
  439d10:	e5d6c002 	ldrb	ip, [r6, #2]
  439d14:	e6bf8078 	sxth	r8, r8
  439d18:	e5d51002 	ldrb	r1, [r5, #2]
  439d1c:	e6bf3073 	sxth	r3, r3
  439d20:	e18c2402 	orr	r2, ip, r2, lsl #8
  439d24:	e0633008 	rsb	r3, r3, r8
  439d28:	e181140a 	orr	r1, r1, sl, lsl #8
  439d2c:	e6bf2072 	sxth	r2, r2
  439d30:	e1a030c3 	asr	r3, r3, #1
  439d34:	e6bf1071 	sxth	r1, r1
  439d38:	e0622001 	rsb	r2, r2, r1
  439d3c:	e0632002 	rsb	r2, r3, r2
  439d40:	e5842068 	str	r2, [r4, #104]
  439d44:	e5d6c003 	ldrb	ip, [r6, #3]
  439d48:	e5d61002 	ldrb	r1, [r6, #2]
  439d4c:	e5d58003 	ldrb	r8, [r5, #3]
  439d50:	e5d06007 	ldrb	r6, [r0, #7]
  439d54:	e181c40c 	orr	ip, r1, ip, lsl #8
  439d58:	e5d5a002 	ldrb	sl, [r5, #2]
  439d5c:	e5d72007 	ldrb	r2, [r7, #7]
  439d60:	e6bfc07c 	sxth	ip, ip
  439d64:	e5d01006 	ldrb	r1, [r0, #6]
  439d68:	e18a0408 	orr	r0, sl, r8, lsl #8
  439d6c:	e5d75006 	ldrb	r5, [r7, #6]
  439d70:	e1811406 	orr	r1, r1, r6, lsl #8
  439d74:	e6bf0070 	sxth	r0, r0
  439d78:	e1852402 	orr	r2, r5, r2, lsl #8
  439d7c:	e6bc2072 	sxtah	r2, ip, r2
  439d80:	e6bf1071 	sxth	r1, r1
  439d84:	e0602002 	rsb	r2, r0, r2
  439d88:	e0612002 	rsb	r2, r1, r2
  439d8c:	e0633002 	rsb	r3, r3, r2
  439d90:	e584306c 	str	r3, [r4, #108]
  439d94:	eaffffd0 	b	439cdc <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE+0x204>
  439d98:	00000000 	.word	0x00000000
  439d9c:	00a4b9a4 	.word	0x00a4b9a4
  439da0:	00000dc0 	.word	0x00000dc0

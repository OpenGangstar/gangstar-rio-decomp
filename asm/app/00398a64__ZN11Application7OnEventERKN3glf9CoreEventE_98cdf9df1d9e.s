/* _ZN11Application7OnEventERKN3glf9CoreEventE
 * Application::OnEvent(glf::CoreEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21652
 * Address: 0x00398a64  Size: 0x404
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 21652
 * Status: analysis listing
 */

00398a64 <_ZN11Application7OnEventERKN3glf9CoreEventE>:
  398a64:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  398a68:	e1d130b0 	ldrh	r3, [r1]
  398a6c:	e59f53d8 	ldr	r5, [pc, #984]	; 398e4c <_ZN11Application7OnEventERKN3glf9CoreEventE+0x3e8>
  398a70:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  398a74:	e3530066 	cmp	r3, #102	; 0x66
  398a78:	e1a04001 	mov	r4, r1
  398a7c:	e08f5005 	add	r5, pc, r5
  398a80:	e1a06000 	mov	r6, r0
  398a84:	0a000047 	beq	398ba8 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x144>
  398a88:	e3073abc 	movw	r3, #31420	; 0x7abc
  398a8c:	e3403001 	movt	r3, #1	; 0x1
  398a90:	e7968003 	ldr	r8, [r6, r3]
  398a94:	e3580000 	cmp	r8, #0	; 0x0
  398a98:	0a000021 	beq	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398a9c:	e3073ab4 	movw	r3, #31412	; 0x7ab4
  398aa0:	e286ab5e 	add	sl, r6, #96256	; 0x17800
  398aa4:	e3403001 	movt	r3, #1	; 0x1
  398aa8:	e28aafad 	add	sl, sl, #692	; 0x2b4
  398aac:	e3a08000 	mov	r8, #0	; 0x0
  398ab0:	e7967003 	ldr	r7, [r6, r3]
  398ab4:	ea000007 	b	398ad8 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x74>
  398ab8:	e5973008 	ldr	r3, [r7, #8]
  398abc:	e1a00003 	mov	r0, r3
  398ac0:	e5933000 	ldr	r3, [r3]
  398ac4:	e1a0e00f 	mov	lr, pc
  398ac8:	e593f008 	ldr	pc, [r3, #8]
  398acc:	e5977000 	ldr	r7, [r7]
  398ad0:	e1808008 	orr	r8, r0, r8
  398ad4:	e6ef8078 	uxtb	r8, r8
  398ad8:	e15a0007 	cmp	sl, r7
  398adc:	e1a01004 	mov	r1, r4
  398ae0:	1afffff4 	bne	398ab8 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x54>
  398ae4:	e1d430b0 	ldrh	r3, [r4]
  398ae8:	e24320cc 	sub	r2, r3, #204	; 0xcc
  398aec:	e6ff2072 	uxth	r2, r2
  398af0:	e3520001 	cmp	r2, #1	; 0x1
  398af4:	9a000033 	bls	398bc8 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x164>
  398af8:	e24320c8 	sub	r2, r3, #200	; 0xc8
  398afc:	e6ff2072 	uxth	r2, r2
  398b00:	e3520003 	cmp	r2, #3	; 0x3
  398b04:	8a000009 	bhi	398b30 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xcc>
  398b08:	e35300c9 	cmp	r3, #201	; 0xc9
  398b0c:	0a000081 	beq	398d18 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x2b4>
  398b10:	e35300cb 	cmp	r3, #203	; 0xcb
  398b14:	0a000057 	beq	398c78 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x214>
  398b18:	e35300c8 	cmp	r3, #200	; 0xc8
  398b1c:	0a000080 	beq	398d24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x2c0>
  398b20:	e3a08001 	mov	r8, #1	; 0x1
  398b24:	e1a00008 	mov	r0, r8
  398b28:	e28dd03c 	add	sp, sp, #60	; 0x3c
  398b2c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  398b30:	e3530064 	cmp	r3, #100	; 0x64
  398b34:	0a000098 	beq	398d9c <_ZN11Application7OnEventERKN3glf9CoreEventE+0x338>
  398b38:	e3530065 	cmp	r3, #101	; 0x65
  398b3c:	0a00006a 	beq	398cec <_ZN11Application7OnEventERKN3glf9CoreEventE+0x288>
  398b40:	e35300d6 	cmp	r3, #214	; 0xd6
  398b44:	135300d8 	cmpne	r3, #216	; 0xd8
  398b48:	0a00008a 	beq	398d78 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x314>
  398b4c:	e35300d7 	cmp	r3, #215	; 0xd7
  398b50:	0a000088 	beq	398d78 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x314>
  398b54:	e35300dc 	cmp	r3, #220	; 0xdc
  398b58:	0a000086 	beq	398d78 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x314>
  398b5c:	e35300de 	cmp	r3, #222	; 0xde
  398b60:	0a000084 	beq	398d78 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x314>
  398b64:	e35300dd 	cmp	r3, #221	; 0xdd
  398b68:	0a000082 	beq	398d78 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x314>
  398b6c:	e35300d9 	cmp	r3, #217	; 0xd9
  398b70:	0a000080 	beq	398d78 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x314>
  398b74:	e35300db 	cmp	r3, #219	; 0xdb
  398b78:	0a00007e 	beq	398d78 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x314>
  398b7c:	e35300da 	cmp	r3, #218	; 0xda
  398b80:	0a00007c 	beq	398d78 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x314>
  398b84:	e35300d4 	cmp	r3, #212	; 0xd4
  398b88:	1affffe5 	bne	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398b8c:	e3073ad8 	movw	r3, #31448	; 0x7ad8
  398b90:	e1a01004 	mov	r1, r4
  398b94:	e3403001 	movt	r3, #1	; 0x1
  398b98:	e3a08001 	mov	r8, #1	; 0x1
  398b9c:	e7960003 	ldr	r0, [r6, r3]
  398ba0:	eb065795 	bl	52e9fc <_ZN17AccelerometerBase7OnEventERKN3glf9CoreEventE>
  398ba4:	eaffffde 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398ba8:	e59f32a0 	ldr	r3, [pc, #672]	; 398e50 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x3ec>
  398bac:	e7953003 	ldr	r3, [r5, r3]
  398bb0:	e5d33000 	ldrb	r3, [r3]
  398bb4:	e3530000 	cmp	r3, #0	; 0x0
  398bb8:	0affffb2 	beq	398a88 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x24>
  398bbc:	eb001723 	bl	39e850 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE>
  398bc0:	e1a08000 	mov	r8, r0
  398bc4:	eaffffd6 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398bc8:	e5942010 	ldr	r2, [r4, #16]
  398bcc:	e3520062 	cmp	r2, #98	; 0x62
  398bd0:	0a000036 	beq	398cb0 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x24c>
  398bd4:	ebffdfb4 	bl	390aac <_ZN12EventManager11getInstanceEv>
  398bd8:	e59f3274 	ldr	r3, [pc, #628]	; 398e54 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x3f0>
  398bdc:	e594e010 	ldr	lr, [r4, #16]
  398be0:	e28d1018 	add	r1, sp, #24	; 0x18
  398be4:	e5948014 	ldr	r8, [r4, #20]
  398be8:	e3a02000 	mov	r2, #0	; 0x0
  398bec:	e594c018 	ldr	ip, [r4, #24]
  398bf0:	e1d470b0 	ldrh	r7, [r4]
  398bf4:	e7953003 	ldr	r3, [r5, r3]
  398bf8:	e58de020 	str	lr, [sp, #32]
  398bfc:	e35700cc 	cmp	r7, #204	; 0xcc
  398c00:	13a07000 	movne	r7, #0	; 0x0
  398c04:	03a07001 	moveq	r7, #1	; 0x1
  398c08:	e2833008 	add	r3, r3, #8	; 0x8
  398c0c:	e20ce001 	and	lr, ip, #1	; 0x1
  398c10:	e58d3018 	str	r3, [sp, #24]
  398c14:	e7e0c15c 	ubfx	ip, ip, #2, #1
  398c18:	e5cd202b 	strb	r2, [sp, #43]
  398c1c:	e58d201c 	str	r2, [sp, #28]
  398c20:	e58d8024 	str	r8, [sp, #36]
  398c24:	e5cd7028 	strb	r7, [sp, #40]
  398c28:	e5cdc029 	strb	ip, [sp, #41]
  398c2c:	e5cde02a 	strb	lr, [sp, #42]
  398c30:	eb08c0a0 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  398c34:	e59f321c 	ldr	r3, [pc, #540]	; 398e58 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x3f4>
  398c38:	e1d420b0 	ldrh	r2, [r4]
  398c3c:	e7953003 	ldr	r3, [r5, r3]
  398c40:	e35200cc 	cmp	r2, #204	; 0xcc
  398c44:	e2833008 	add	r3, r3, #8	; 0x8
  398c48:	e58d3018 	str	r3, [sp, #24]
  398c4c:	0a000071 	beq	398e18 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x3b4>
  398c50:	e35200cd 	cmp	r2, #205	; 0xcd
  398c54:	1affffb1 	bne	398b20 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xbc>
  398c58:	e5941014 	ldr	r1, [r4, #20]
  398c5c:	e1a00006 	mov	r0, r6
  398c60:	ebffe28b 	bl	391694 <_ZN11Application22cleanPressedGamePadBtnEi>
  398c64:	e1a00006 	mov	r0, r6
  398c68:	e5941014 	ldr	r1, [r4, #20]
  398c6c:	e3a08001 	mov	r8, #1	; 0x1
  398c70:	ebffe2a3 	bl	391704 <_ZN11Application17releaseGamePadBtnEi>
  398c74:	eaffffaa 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398c78:	ebffdf8b 	bl	390aac <_ZN12EventManager11getInstanceEv>
  398c7c:	edd47a06 	flds	s15, [r4, #24]
  398c80:	eefd7ae7 	ftosizs	s15, s15
  398c84:	e59f31d0 	ldr	r3, [pc, #464]	; 398e5c <_ZN11Application7OnEventERKN3glf9CoreEventE+0x3f8>
  398c88:	e28d102c 	add	r1, sp, #44	; 0x2c
  398c8c:	e3a02003 	mov	r2, #3	; 0x3
  398c90:	e3a08001 	mov	r8, #1	; 0x1
  398c94:	e58d2030 	str	r2, [sp, #48]
  398c98:	e7953003 	ldr	r3, [r5, r3]
  398c9c:	e2833008 	add	r3, r3, #8	; 0x8
  398ca0:	e58d302c 	str	r3, [sp, #44]
  398ca4:	edcd7a0d 	fsts	s15, [sp, #52]
  398ca8:	eb08c082 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  398cac:	eaffff9c 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398cb0:	e35300cc 	cmp	r3, #204	; 0xcc
  398cb4:	1affffc6 	bne	398bd4 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x170>
  398cb8:	e3073abc 	movw	r3, #31420	; 0x7abc
  398cbc:	e3a01002 	mov	r1, #2	; 0x2
  398cc0:	e3403001 	movt	r3, #1	; 0x1
  398cc4:	e7963003 	ldr	r3, [r6, r3]
  398cc8:	e5933008 	ldr	r3, [r3, #8]
  398ccc:	e1a00003 	mov	r0, r3
  398cd0:	e5932078 	ldr	r2, [r3, #120]
  398cd4:	e5933000 	ldr	r3, [r3]
  398cd8:	e0222001 	eor	r2, r2, r1
  398cdc:	e7e020d2 	ubfx	r2, r2, #1, #1
  398ce0:	e1a0e00f 	mov	lr, pc
  398ce4:	e593f084 	ldr	pc, [r3, #132]
  398ce8:	eaffffb9 	b	398bd4 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x170>
  398cec:	e5943004 	ldr	r3, [r4, #4]
  398cf0:	e2433001 	sub	r3, r3, #1	; 0x1
  398cf4:	e3530005 	cmp	r3, #5	; 0x5
  398cf8:	908ff103 	addls	pc, pc, r3, lsl #2
  398cfc:	eaffff87 	b	398b20 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xbc>
  398d00:	ea000040 	b	398e08 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x3a4>
  398d04:	ea00003b 	b	398df8 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x394>
  398d08:	eaffff84 	b	398b20 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xbc>
  398d0c:	ea000035 	b	398de8 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x384>
  398d10:	ea00002f 	b	398dd4 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x370>
  398d14:	ea00002a 	b	398dc4 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x360>
  398d18:	e5943010 	ldr	r3, [r4, #16]
  398d1c:	e3530001 	cmp	r3, #1	; 0x1
  398d20:	0affff7e 	beq	398b20 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xbc>
  398d24:	ebffdf60 	bl	390aac <_ZN12EventManager11getInstanceEv>
  398d28:	e59f3130 	ldr	r3, [pc, #304]	; 398e60 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x3fc>
  398d2c:	e1d4c1b6 	ldrh	ip, [r4, #22]
  398d30:	e3a02001 	mov	r2, #1	; 0x1
  398d34:	e1d461b4 	ldrh	r6, [r4, #20]
  398d38:	e28d1004 	add	r1, sp, #4	; 0x4
  398d3c:	e1d4e0b0 	ldrh	lr, [r4]
  398d40:	e1a08002 	mov	r8, r2
  398d44:	e7953003 	ldr	r3, [r5, r3]
  398d48:	e3a04002 	mov	r4, #2	; 0x2
  398d4c:	e35e00c8 	cmp	lr, #200	; 0xc8
  398d50:	13a0e000 	movne	lr, #0	; 0x0
  398d54:	03a0e001 	moveq	lr, #1	; 0x1
  398d58:	e1cd61b2 	strh	r6, [sp, #18]
  398d5c:	e2833008 	add	r3, r3, #8	; 0x8
  398d60:	e98d0018 	stmib	sp, {r3, r4}
  398d64:	e5cde010 	strb	lr, [sp, #16]
  398d68:	e1cdc1b4 	strh	ip, [sp, #20]
  398d6c:	e58d200c 	str	r2, [sp, #12]
  398d70:	eb08c050 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  398d74:	eaffff6a 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398d78:	e3073ad4 	movw	r3, #31444	; 0x7ad4
  398d7c:	e3403001 	movt	r3, #1	; 0x1
  398d80:	e7960003 	ldr	r0, [r6, r3]
  398d84:	e3500000 	cmp	r0, #0	; 0x0
  398d88:	0affff65 	beq	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398d8c:	e1a01004 	mov	r1, r4
  398d90:	e3a08001 	mov	r8, #1	; 0x1
  398d94:	eb0662b7 	bl	531878 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE>
  398d98:	eaffff61 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398d9c:	e5943004 	ldr	r3, [r4, #4]
  398da0:	e3530002 	cmp	r3, #2	; 0x2
  398da4:	0a000023 	beq	398e38 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x3d4>
  398da8:	e3530003 	cmp	r3, #3	; 0x3
  398dac:	1affff5b 	bne	398b20 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xbc>
  398db0:	e1a00006 	mov	r0, r6
  398db4:	e3a01008 	mov	r1, #8	; 0x8
  398db8:	eb001462 	bl	39df48 <_ZN11Application18SetGameOrientationEi>
  398dbc:	e3a08001 	mov	r8, #1	; 0x1
  398dc0:	eaffff57 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398dc4:	e1a00006 	mov	r0, r6
  398dc8:	e3a08001 	mov	r8, #1	; 0x1
  398dcc:	eb001af9 	bl	39f9b8 <_ZN11Application15HandleLowMemoryEv>
  398dd0:	eaffff53 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398dd4:	e59f3088 	ldr	r3, [pc, #136]	; 398e64 <_ZN11Application7OnEventERKN3glf9CoreEventE+0x400>
  398dd8:	e3a08001 	mov	r8, #1	; 0x1
  398ddc:	e7950003 	ldr	r0, [r5, r3]
  398de0:	eb15891f 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  398de4:	eaffff4e 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398de8:	e1a00006 	mov	r0, r6
  398dec:	e3a08001 	mov	r8, #1	; 0x1
  398df0:	eb000bd6 	bl	39bd50 <_ZN11Application22onAppEnteredBackgroundEv>
  398df4:	eaffff4a 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398df8:	e1a00006 	mov	r0, r6
  398dfc:	e3a08001 	mov	r8, #1	; 0x1
  398e00:	eb00081b 	bl	39ae74 <_ZN11Application11suspendGameEv>
  398e04:	eaffff46 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398e08:	e1a00006 	mov	r0, r6
  398e0c:	e3a08001 	mov	r8, #1	; 0x1
  398e10:	eb000bf8 	bl	39bdf8 <_ZN11Application10resumeGameEv>
  398e14:	eaffff42 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398e18:	e5941014 	ldr	r1, [r4, #20]
  398e1c:	e1a00006 	mov	r0, r6
  398e20:	ebffe222 	bl	3916b0 <_ZN11Application23cleanReleasedGamePadBtnEi>
  398e24:	e1a00006 	mov	r0, r6
  398e28:	e5941014 	ldr	r1, [r4, #20]
  398e2c:	e3a08001 	mov	r8, #1	; 0x1
  398e30:	ebffe22c 	bl	3916e8 <_ZN11Application15pressGamePadBtnEi>
  398e34:	eaffff3a 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398e38:	e1a00006 	mov	r0, r6
  398e3c:	e3a01004 	mov	r1, #4	; 0x4
  398e40:	eb001440 	bl	39df48 <_ZN11Application18SetGameOrientationEi>
  398e44:	e3a08001 	mov	r8, #1	; 0x1
  398e48:	eaffff35 	b	398b24 <_ZN11Application7OnEventERKN3glf9CoreEventE+0xc0>
  398e4c:	00aeca28 	.word	0x00aeca28
  398e50:	00001a4c 	.word	0x00001a4c
  398e54:	00004944 	.word	0x00004944
  398e58:	00000b74 	.word	0x00000b74
  398e5c:	000014ec 	.word	0x000014ec
  398e60:	00000afc 	.word	0x00000afc
  398e64:	00002258 	.word	0x00002258

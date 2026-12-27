/* _ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE
 * TouchScreenBase::OnEvent(glf::CoreEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26275
 * Address: 0x00531878  Size: 0x570
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26275
 * Status: analysis listing
 */

00531878 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE>:
  531878:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  53187c:	e5d031d0 	ldrb	r3, [r0, #464]
  531880:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  531884:	e1a08000 	mov	r8, r0
  531888:	e3530000 	cmp	r3, #0	; 0x0
  53188c:	0a00005c 	beq	531a04 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x18c>
  531890:	e59f4528 	ldr	r4, [pc, #1320]	; 531dc0 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x548>
  531894:	e1d1b1b8 	ldrh	fp, [r1, #24]
  531898:	e08f4004 	add	r4, pc, r4
  53189c:	e1d1a0b0 	ldrh	sl, [r1]
  5318a0:	e5916010 	ldr	r6, [r1, #16]
  5318a4:	e5945000 	ldr	r5, [r4]
  5318a8:	e5919014 	ldr	r9, [r1, #20]
  5318ac:	e2155001 	ands	r5, r5, #1	; 0x1
  5318b0:	e1d171ba 	ldrh	r7, [r1, #26]
  5318b4:	0a0000f4 	beq	531c8c <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x414>
  5318b8:	e59f4504 	ldr	r4, [pc, #1284]	; 531dc4 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x54c>
  5318bc:	e08f4004 	add	r4, pc, r4
  5318c0:	e5943004 	ldr	r3, [r4, #4]
  5318c4:	e5942008 	ldr	r2, [r4, #8]
  5318c8:	e1530002 	cmp	r3, r2
  5318cc:	0a000102 	beq	531cdc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x464>
  5318d0:	e3530000 	cmp	r3, #0	; 0x0
  5318d4:	0a000004 	beq	5318ec <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x74>
  5318d8:	e1c370be 	strh	r7, [r3, #14]
  5318dc:	e583a000 	str	sl, [r3]
  5318e0:	e9830240 	stmib	r3, {r6, r9}
  5318e4:	e1c3b0bc 	strh	fp, [r3, #12]
  5318e8:	e5943004 	ldr	r3, [r4, #4]
  5318ec:	e59f24d4 	ldr	r2, [pc, #1236]	; 531dc8 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x550>
  5318f0:	e2837010 	add	r7, r3, #16	; 0x10
  5318f4:	e08f2002 	add	r2, pc, r2
  5318f8:	e5924000 	ldr	r4, [r2]
  5318fc:	e5827004 	str	r7, [r2, #4]
  531900:	e1a05004 	mov	r5, r4
  531904:	e0655007 	rsb	r5, r5, r7
  531908:	e1b05225 	lsrs	r5, r5, #4
  53190c:	0a00003c 	beq	531a04 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x18c>
  531910:	e59f74b4 	ldr	r7, [pc, #1204]	; 531dcc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x554>
  531914:	e3a03000 	mov	r3, #0	; 0x0
  531918:	e1a05003 	mov	r5, r3
  53191c:	e1a06003 	mov	r6, r3
  531920:	e08f7007 	add	r7, pc, r7
  531924:	e28da020 	add	sl, sp, #32	; 0x20
  531928:	e7942203 	ldr	r2, [r4, r3, lsl #4]
  53192c:	e3a01000 	mov	r1, #0	; 0x0
  531930:	e0844203 	add	r4, r4, r3, lsl #4
  531934:	e1cd10ba 	strh	r1, [sp, #10]
  531938:	e58d600c 	str	r6, [sp, #12]
  53193c:	e1cd20b8 	strh	r2, [sp, #8]
  531940:	eb0f4bfc 	bl	904938 <_ZN3glf15GetMillisecondsEv>
  531944:	e58d6018 	str	r6, [sp, #24]
  531948:	e58d601c 	str	r6, [sp, #28]
  53194c:	e1dd30b8 	ldrh	r3, [sp, #8]
  531950:	e24330d6 	sub	r3, r3, #214	; 0xd6
  531954:	e1cd01f0 	strd	r0, [sp, #16]
  531958:	e5942004 	ldr	r2, [r4, #4]
  53195c:	e58d2018 	str	r2, [sp, #24]
  531960:	e5942008 	ldr	r2, [r4, #8]
  531964:	e58d201c 	str	r2, [sp, #28]
  531968:	e594200c 	ldr	r2, [r4, #12]
  53196c:	e58d2020 	str	r2, [sp, #32]
  531970:	e3530008 	cmp	r3, #8	; 0x8
  531974:	908ff103 	addls	pc, pc, r3, lsl #2
  531978:	ea000013 	b	5319cc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x154>
  53197c:	ea000007 	b	5319a0 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x128>
  531980:	ea0000ad 	b	531c3c <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x3c4>
  531984:	ea000098 	b	531bec <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x374>
  531988:	ea000083 	b	531b9c <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x324>
  53198c:	ea00006e 	b	531b4c <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x2d4>
  531990:	ea000059 	b	531afc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x284>
  531994:	ea000044 	b	531aac <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x234>
  531998:	ea00002f 	b	531a5c <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x1e4>
  53199c:	ea00001a 	b	531a0c <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x194>
  5319a0:	e1a00008 	mov	r0, r8
  5319a4:	e59d101c 	ldr	r1, [sp, #28]
  5319a8:	ebffff38 	bl	531690 <_ZN15TouchScreenBase5getIDEl>
  5319ac:	e2502000 	subs	r2, r0, #0	; 0x0
  5319b0:	ba000005 	blt	5319cc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x154>
  5319b4:	e598c000 	ldr	ip, [r8]
  5319b8:	e1a00008 	mov	r0, r8
  5319bc:	e1a0100a 	mov	r1, sl
  5319c0:	e3a03000 	mov	r3, #0	; 0x0
  5319c4:	e1a0e00f 	mov	lr, pc
  5319c8:	e59cf020 	ldr	pc, [ip, #32]
  5319cc:	e5972004 	ldr	r2, [r7, #4]
  5319d0:	e2855001 	add	r5, r5, #1	; 0x1
  5319d4:	e5974000 	ldr	r4, [r7]
  5319d8:	e1a03005 	mov	r3, r5
  5319dc:	e0642002 	rsb	r2, r4, r2
  5319e0:	e1a02242 	asr	r2, r2, #4
  5319e4:	e1520005 	cmp	r2, r5
  5319e8:	8affffce 	bhi	531928 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0xb0>
  5319ec:	e28d3038 	add	r3, sp, #56	; 0x38
  5319f0:	e3520000 	cmp	r2, #0	; 0x0
  5319f4:	e28dc028 	add	ip, sp, #40	; 0x28
  5319f8:	15874004 	strne	r4, [r7, #4]
  5319fc:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  531a00:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  531a04:	e28dd05c 	add	sp, sp, #92	; 0x5c
  531a08:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  531a0c:	e1a00008 	mov	r0, r8
  531a10:	e59d101c 	ldr	r1, [sp, #28]
  531a14:	ebffff1d 	bl	531690 <_ZN15TouchScreenBase5getIDEl>
  531a18:	e2502000 	subs	r2, r0, #0	; 0x0
  531a1c:	baffffea 	blt	5319cc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x154>
  531a20:	e3a03001 	mov	r3, #1	; 0x1
  531a24:	e598c000 	ldr	ip, [r8]
  531a28:	e1a00008 	mov	r0, r8
  531a2c:	e1a0100a 	mov	r1, sl
  531a30:	e1a0e00f 	mov	lr, pc
  531a34:	e59cf028 	ldr	pc, [ip, #40]
  531a38:	e5972004 	ldr	r2, [r7, #4]
  531a3c:	e5974000 	ldr	r4, [r7]
  531a40:	e2855001 	add	r5, r5, #1	; 0x1
  531a44:	e1a03005 	mov	r3, r5
  531a48:	e0642002 	rsb	r2, r4, r2
  531a4c:	e1a02242 	asr	r2, r2, #4
  531a50:	e1520005 	cmp	r2, r5
  531a54:	8affffb3 	bhi	531928 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0xb0>
  531a58:	eaffffe3 	b	5319ec <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x174>
  531a5c:	e1a00008 	mov	r0, r8
  531a60:	e59d101c 	ldr	r1, [sp, #28]
  531a64:	ebffff09 	bl	531690 <_ZN15TouchScreenBase5getIDEl>
  531a68:	e2502000 	subs	r2, r0, #0	; 0x0
  531a6c:	baffffd6 	blt	5319cc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x154>
  531a70:	e3a03001 	mov	r3, #1	; 0x1
  531a74:	e598c000 	ldr	ip, [r8]
  531a78:	e1a00008 	mov	r0, r8
  531a7c:	e1a0100a 	mov	r1, sl
  531a80:	e1a0e00f 	mov	lr, pc
  531a84:	e59cf024 	ldr	pc, [ip, #36]
  531a88:	e5972004 	ldr	r2, [r7, #4]
  531a8c:	e5974000 	ldr	r4, [r7]
  531a90:	e2855001 	add	r5, r5, #1	; 0x1
  531a94:	e1a03005 	mov	r3, r5
  531a98:	e0642002 	rsb	r2, r4, r2
  531a9c:	e1a02242 	asr	r2, r2, #4
  531aa0:	e1520005 	cmp	r2, r5
  531aa4:	8affff9f 	bhi	531928 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0xb0>
  531aa8:	eaffffcf 	b	5319ec <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x174>
  531aac:	e1a00008 	mov	r0, r8
  531ab0:	e59d101c 	ldr	r1, [sp, #28]
  531ab4:	ebfffef5 	bl	531690 <_ZN15TouchScreenBase5getIDEl>
  531ab8:	e2502000 	subs	r2, r0, #0	; 0x0
  531abc:	baffffc2 	blt	5319cc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x154>
  531ac0:	e3a03001 	mov	r3, #1	; 0x1
  531ac4:	e598c000 	ldr	ip, [r8]
  531ac8:	e1a00008 	mov	r0, r8
  531acc:	e1a0100a 	mov	r1, sl
  531ad0:	e1a0e00f 	mov	lr, pc
  531ad4:	e59cf020 	ldr	pc, [ip, #32]
  531ad8:	e5972004 	ldr	r2, [r7, #4]
  531adc:	e5974000 	ldr	r4, [r7]
  531ae0:	e2855001 	add	r5, r5, #1	; 0x1
  531ae4:	e1a03005 	mov	r3, r5
  531ae8:	e0642002 	rsb	r2, r4, r2
  531aec:	e1a02242 	asr	r2, r2, #4
  531af0:	e1520005 	cmp	r2, r5
  531af4:	8affff8b 	bhi	531928 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0xb0>
  531af8:	eaffffbb 	b	5319ec <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x174>
  531afc:	e1a00008 	mov	r0, r8
  531b00:	e59d101c 	ldr	r1, [sp, #28]
  531b04:	ebfffee1 	bl	531690 <_ZN15TouchScreenBase5getIDEl>
  531b08:	e2502000 	subs	r2, r0, #0	; 0x0
  531b0c:	baffffae 	blt	5319cc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x154>
  531b10:	e3a03002 	mov	r3, #2	; 0x2
  531b14:	e598c000 	ldr	ip, [r8]
  531b18:	e1a00008 	mov	r0, r8
  531b1c:	e1a0100a 	mov	r1, sl
  531b20:	e1a0e00f 	mov	lr, pc
  531b24:	e59cf028 	ldr	pc, [ip, #40]
  531b28:	e5972004 	ldr	r2, [r7, #4]
  531b2c:	e5974000 	ldr	r4, [r7]
  531b30:	e2855001 	add	r5, r5, #1	; 0x1
  531b34:	e1a03005 	mov	r3, r5
  531b38:	e0642002 	rsb	r2, r4, r2
  531b3c:	e1a02242 	asr	r2, r2, #4
  531b40:	e1520005 	cmp	r2, r5
  531b44:	8affff77 	bhi	531928 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0xb0>
  531b48:	eaffffa7 	b	5319ec <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x174>
  531b4c:	e1a00008 	mov	r0, r8
  531b50:	e59d101c 	ldr	r1, [sp, #28]
  531b54:	ebfffecd 	bl	531690 <_ZN15TouchScreenBase5getIDEl>
  531b58:	e2502000 	subs	r2, r0, #0	; 0x0
  531b5c:	baffff9a 	blt	5319cc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x154>
  531b60:	e3a03002 	mov	r3, #2	; 0x2
  531b64:	e598c000 	ldr	ip, [r8]
  531b68:	e1a00008 	mov	r0, r8
  531b6c:	e1a0100a 	mov	r1, sl
  531b70:	e1a0e00f 	mov	lr, pc
  531b74:	e59cf024 	ldr	pc, [ip, #36]
  531b78:	e5972004 	ldr	r2, [r7, #4]
  531b7c:	e5974000 	ldr	r4, [r7]
  531b80:	e2855001 	add	r5, r5, #1	; 0x1
  531b84:	e1a03005 	mov	r3, r5
  531b88:	e0642002 	rsb	r2, r4, r2
  531b8c:	e1a02242 	asr	r2, r2, #4
  531b90:	e1520005 	cmp	r2, r5
  531b94:	8affff63 	bhi	531928 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0xb0>
  531b98:	eaffff93 	b	5319ec <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x174>
  531b9c:	e1a00008 	mov	r0, r8
  531ba0:	e59d101c 	ldr	r1, [sp, #28]
  531ba4:	ebfffeb9 	bl	531690 <_ZN15TouchScreenBase5getIDEl>
  531ba8:	e2502000 	subs	r2, r0, #0	; 0x0
  531bac:	baffff86 	blt	5319cc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x154>
  531bb0:	e3a03002 	mov	r3, #2	; 0x2
  531bb4:	e598c000 	ldr	ip, [r8]
  531bb8:	e1a00008 	mov	r0, r8
  531bbc:	e1a0100a 	mov	r1, sl
  531bc0:	e1a0e00f 	mov	lr, pc
  531bc4:	e59cf020 	ldr	pc, [ip, #32]
  531bc8:	e5972004 	ldr	r2, [r7, #4]
  531bcc:	e5974000 	ldr	r4, [r7]
  531bd0:	e2855001 	add	r5, r5, #1	; 0x1
  531bd4:	e1a03005 	mov	r3, r5
  531bd8:	e0642002 	rsb	r2, r4, r2
  531bdc:	e1a02242 	asr	r2, r2, #4
  531be0:	e1520005 	cmp	r2, r5
  531be4:	8affff4f 	bhi	531928 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0xb0>
  531be8:	eaffff7f 	b	5319ec <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x174>
  531bec:	e1a00008 	mov	r0, r8
  531bf0:	e59d101c 	ldr	r1, [sp, #28]
  531bf4:	ebfffea5 	bl	531690 <_ZN15TouchScreenBase5getIDEl>
  531bf8:	e2502000 	subs	r2, r0, #0	; 0x0
  531bfc:	baffff72 	blt	5319cc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x154>
  531c00:	e3a03000 	mov	r3, #0	; 0x0
  531c04:	e598c000 	ldr	ip, [r8]
  531c08:	e1a00008 	mov	r0, r8
  531c0c:	e1a0100a 	mov	r1, sl
  531c10:	e1a0e00f 	mov	lr, pc
  531c14:	e59cf028 	ldr	pc, [ip, #40]
  531c18:	e5972004 	ldr	r2, [r7, #4]
  531c1c:	e5974000 	ldr	r4, [r7]
  531c20:	e2855001 	add	r5, r5, #1	; 0x1
  531c24:	e1a03005 	mov	r3, r5
  531c28:	e0642002 	rsb	r2, r4, r2
  531c2c:	e1a02242 	asr	r2, r2, #4
  531c30:	e1520005 	cmp	r2, r5
  531c34:	8affff3b 	bhi	531928 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0xb0>
  531c38:	eaffff6b 	b	5319ec <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x174>
  531c3c:	e1a00008 	mov	r0, r8
  531c40:	e59d101c 	ldr	r1, [sp, #28]
  531c44:	ebfffe91 	bl	531690 <_ZN15TouchScreenBase5getIDEl>
  531c48:	e2502000 	subs	r2, r0, #0	; 0x0
  531c4c:	baffff5e 	blt	5319cc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x154>
  531c50:	e3a03000 	mov	r3, #0	; 0x0
  531c54:	e598c000 	ldr	ip, [r8]
  531c58:	e1a00008 	mov	r0, r8
  531c5c:	e1a0100a 	mov	r1, sl
  531c60:	e1a0e00f 	mov	lr, pc
  531c64:	e59cf024 	ldr	pc, [ip, #36]
  531c68:	e5972004 	ldr	r2, [r7, #4]
  531c6c:	e5974000 	ldr	r4, [r7]
  531c70:	e2855001 	add	r5, r5, #1	; 0x1
  531c74:	e1a03005 	mov	r3, r5
  531c78:	e0642002 	rsb	r2, r4, r2
  531c7c:	e1a02242 	asr	r2, r2, #4
  531c80:	e1520005 	cmp	r2, r5
  531c84:	8affff27 	bhi	531928 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0xb0>
  531c88:	eaffff57 	b	5319ec <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x174>
  531c8c:	e1a00004 	mov	r0, r4
  531c90:	ebf8fc88 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  531c94:	e3500000 	cmp	r0, #0	; 0x0
  531c98:	0affff06 	beq	5318b8 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x40>
  531c9c:	e59f312c 	ldr	r3, [pc, #300]	; 531dd0 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x558>
  531ca0:	e1a00004 	mov	r0, r4
  531ca4:	e08f3003 	add	r3, pc, r3
  531ca8:	e5835008 	str	r5, [r3, #8]
  531cac:	e5835000 	str	r5, [r3]
  531cb0:	e5835004 	str	r5, [r3, #4]
  531cb4:	e58d3000 	str	r3, [sp]
  531cb8:	ebf8fd2c 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  531cbc:	e59d3000 	ldr	r3, [sp]
  531cc0:	e1a00003 	mov	r0, r3
  531cc4:	e59f3108 	ldr	r3, [pc, #264]	; 531dd4 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x55c>
  531cc8:	e79f1003 	ldr	r1, [pc, r3]
  531ccc:	e59f3104 	ldr	r3, [pc, #260]	; 531dd8 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x560>
  531cd0:	e79f2003 	ldr	r2, [pc, r3]
  531cd4:	ebf8fb51 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  531cd8:	eafffef6 	b	5318b8 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x40>
  531cdc:	e59f10f8 	ldr	r1, [pc, #248]	; 531ddc <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x564>
  531ce0:	e3a00001 	mov	r0, #1	; 0x1
  531ce4:	e58d3050 	str	r3, [sp, #80]
  531ce8:	e08f1001 	add	r1, pc, r1
  531cec:	eb007444 	bl	54ee04 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0xa68>
  531cf0:	e5943000 	ldr	r3, [r4]
  531cf4:	e28d1054 	add	r1, sp, #84	; 0x54
  531cf8:	e58d3054 	str	r3, [sp, #84]
  531cfc:	e1a05000 	mov	r5, r0
  531d00:	e28d0050 	add	r0, sp, #80	; 0x50
  531d04:	eb0063f4 	bl	54acdc <_ZN9__gnu_cxxmiIP4MyTpSt6vectorIS1_13GameAllocatorIS1_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSA_SD_>
  531d08:	e3550000 	cmp	r5, #0	; 0x0
  531d0c:	01a04005 	moveq	r4, r5
  531d10:	058d5004 	streq	r5, [sp, #4]
  531d14:	e1a03000 	mov	r3, r0
  531d18:	1a00001f 	bne	531d9c <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x524>
  531d1c:	e0942203 	adds	r2, r4, r3, lsl #4
  531d20:	1784a203 	strne	sl, [r4, r3, lsl #4]
  531d24:	15826004 	strne	r6, [r2, #4]
  531d28:	e59f60b0 	ldr	r6, [pc, #176]	; 531de0 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x568>
  531d2c:	11c270be 	strhne	r7, [r2, #14]
  531d30:	e08f6006 	add	r6, pc, r6
  531d34:	15829008 	strne	r9, [r2, #8]
  531d38:	11c2b0bc 	strhne	fp, [r2, #12]
  531d3c:	e1a03006 	mov	r3, r6
  531d40:	e1a02004 	mov	r2, r4
  531d44:	e59d1050 	ldr	r1, [sp, #80]
  531d48:	e5960000 	ldr	r0, [r6]
  531d4c:	eb0063e7 	bl	54acf0 <_ZSt22__uninitialized_move_aIP4MyTpS1_13GameAllocatorIS0_EET0_T_S5_S4_RT1_>
  531d50:	e5961004 	ldr	r1, [r6, #4]
  531d54:	e1a03006 	mov	r3, r6
  531d58:	e2802010 	add	r2, r0, #16	; 0x10
  531d5c:	e59d0050 	ldr	r0, [sp, #80]
  531d60:	eb0063e2 	bl	54acf0 <_ZSt22__uninitialized_move_aIP4MyTpS1_13GameAllocatorIS0_EET0_T_S5_S4_RT1_>
  531d64:	e1a07000 	mov	r7, r0
  531d68:	e5960000 	ldr	r0, [r6]
  531d6c:	e3500000 	cmp	r0, #0	; 0x0
  531d70:	0a000001 	beq	531d7c <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x504>
  531d74:	e3a01000 	mov	r1, #0	; 0x0
  531d78:	ebf96980 	bl	38c380 <_Z10CustomFreePvi>
  531d7c:	e59f3060 	ldr	r3, [pc, #96]	; 531de4 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x56c>
  531d80:	e59d1004 	ldr	r1, [sp, #4]
  531d84:	e08f3003 	add	r3, pc, r3
  531d88:	e0842001 	add	r2, r4, r1
  531d8c:	e5834000 	str	r4, [r3]
  531d90:	e5832008 	str	r2, [r3, #8]
  531d94:	e5837004 	str	r7, [r3, #4]
  531d98:	eafffed9 	b	531904 <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x8c>
  531d9c:	e1a05205 	lsl	r5, r5, #4
  531da0:	e58d3000 	str	r3, [sp]
  531da4:	e1a00005 	mov	r0, r5
  531da8:	e58d5004 	str	r5, [sp, #4]
  531dac:	ebf9696d 	bl	38c368 <_Z11CustomAllocj>
  531db0:	e59d3000 	ldr	r3, [sp]
  531db4:	e1a04000 	mov	r4, r0
  531db8:	e1a05000 	mov	r5, r0
  531dbc:	eaffffd6 	b	531d1c <_ZN15TouchScreenBase7OnEventERKN3glf9CoreEventE+0x4a4>
  531dc0:	00afe6c0 	.word	0x00afe6c0
  531dc4:	00afe6d0 	.word	0x00afe6d0
  531dc8:	00afe698 	.word	0x00afe698
  531dcc:	00afe66c 	.word	0x00afe66c
  531dd0:	00afe2e8 	.word	0x00afe2e8
  531dd4:	00955628 	.word	0x00955628
  531dd8:	0095500c 	.word	0x0095500c
  531ddc:	007f81b4 	.word	0x007f81b4
  531de0:	00afe25c 	.word	0x00afe25c
  531de4:	00afe208 	.word	0x00afe208

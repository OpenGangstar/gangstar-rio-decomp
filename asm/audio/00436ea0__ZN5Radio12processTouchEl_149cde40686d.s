/* _ZN5Radio12processTouchEl
 * Radio::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17498
 * Address: 0x00436ea0  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17498
 * Status: analysis listing
 */

00436ea0 <_ZN5Radio12processTouchEl>:
  436ea0:	e92d4070 	push	{r4, r5, r6, lr}
  436ea4:	e5903024 	ldr	r3, [r0, #36]
  436ea8:	e1a04000 	mov	r4, r0
  436eac:	e1a05001 	mov	r5, r1
  436eb0:	e3130001 	tst	r3, #1	; 0x1
  436eb4:	08bd8070 	popeq	{r4, r5, r6, pc}
  436eb8:	e59020c0 	ldr	r2, [r0, #192]
  436ebc:	e3120c01 	tst	r2, #256	; 0x100
  436ec0:	0a000004 	beq	436ed8 <_ZN5Radio12processTouchEl+0x38>
  436ec4:	e3822030 	orr	r2, r2, #48	; 0x30
  436ec8:	e3833002 	orr	r3, r3, #2	; 0x2
  436ecc:	e58020c0 	str	r2, [r0, #192]
  436ed0:	e5803024 	str	r3, [r0, #36]
  436ed4:	e8bd8070 	pop	{r4, r5, r6, pc}
  436ed8:	e59f315c 	ldr	r3, [pc, #348]	; 43703c <_ZN5Radio12processTouchEl+0x19c>
  436edc:	e79f3003 	ldr	r3, [pc, r3]
  436ee0:	e5933000 	ldr	r3, [r3]
  436ee4:	e1a00003 	mov	r0, r3
  436ee8:	e5933000 	ldr	r3, [r3]
  436eec:	e1a0e00f 	mov	lr, pc
  436ef0:	e593f03c 	ldr	pc, [r3, #60]
  436ef4:	ed947a38 	flds	s14, [r4, #224]
  436ef8:	e1d020f0 	ldrsh	r2, [r0]
  436efc:	ee072a90 	fmsr	s15, r2
  436f00:	eef87ae7 	fsitos	s15, s15
  436f04:	e1d030b2 	ldrh	r3, [r0, #2]
  436f08:	eef47ac7 	fcmpes	s15, s14
  436f0c:	eef1fa10 	fmstat
  436f10:	aa000029 	bge	436fbc <_ZN5Radio12processTouchEl+0x11c>
  436f14:	e59430c0 	ldr	r3, [r4, #192]
  436f18:	e3c33008 	bic	r3, r3, #8	; 0x8
  436f1c:	e58430c0 	str	r3, [r4, #192]
  436f20:	e1d020f0 	ldrsh	r2, [r0]
  436f24:	ee072a90 	fmsr	s15, r2
  436f28:	eef87ae7 	fsitos	s15, s15
  436f2c:	ed947a3c 	flds	s14, [r4, #240]
  436f30:	e1d020b2 	ldrh	r2, [r0, #2]
  436f34:	eef47ac7 	fcmpes	s15, s14
  436f38:	eef1fa10 	fmstat
  436f3c:	ba00000a 	blt	436f6c <_ZN5Radio12processTouchEl+0xcc>
  436f40:	e6bf2072 	sxth	r2, r2
  436f44:	ee072a10 	fmsr	s14, r2
  436f48:	eeb87ac7 	fsitos	s14, s14
  436f4c:	edd46a3d 	flds	s13, [r4, #244]
  436f50:	eeb47ae6 	fcmpes	s14, s13
  436f54:	eef1fa10 	fmstat
  436f58:	ba000003 	blt	436f6c <_ZN5Radio12processTouchEl+0xcc>
  436f5c:	edd46a3e 	flds	s13, [r4, #248]
  436f60:	eef47ae6 	fcmpes	s15, s13
  436f64:	eef1fa10 	fmstat
  436f68:	9a000026 	bls	437008 <_ZN5Radio12processTouchEl+0x168>
  436f6c:	e3c33020 	bic	r3, r3, #32	; 0x20
  436f70:	e58430c0 	str	r3, [r4, #192]
  436f74:	e5942024 	ldr	r2, [r4, #36]
  436f78:	e3120002 	tst	r2, #2	; 0x2
  436f7c:	1a000005 	bne	436f98 <_ZN5Radio12processTouchEl+0xf8>
  436f80:	e3130008 	tst	r3, #8	; 0x8
  436f84:	0a000026 	beq	437024 <_ZN5Radio12processTouchEl+0x184>
  436f88:	e3833004 	orr	r3, r3, #4	; 0x4
  436f8c:	e3822002 	orr	r2, r2, #2	; 0x2
  436f90:	e58430c0 	str	r3, [r4, #192]
  436f94:	e5842024 	str	r2, [r4, #36]
  436f98:	e59420c0 	ldr	r2, [r4, #192]
  436f9c:	e3120014 	tst	r2, #20	; 0x14
  436fa0:	18bd8070 	popne	{r4, r5, r6, pc}
  436fa4:	e3130001 	tst	r3, #1	; 0x1
  436fa8:	18bd8070 	popne	{r4, r5, r6, pc}
  436fac:	e1a00004 	mov	r0, r4
  436fb0:	e1a01005 	mov	r1, r5
  436fb4:	e8bd4070 	pop	{r4, r5, r6, lr}
  436fb8:	ea000e74 	b	43a990 <_ZN13SlideSelector12processTouchEl>
  436fbc:	e6bf3073 	sxth	r3, r3
  436fc0:	ee073a10 	fmsr	s14, r3
  436fc4:	eeb87ac7 	fsitos	s14, s14
  436fc8:	edd46a39 	flds	s13, [r4, #228]
  436fcc:	eeb47ae6 	fcmpes	s14, s13
  436fd0:	eef1fa10 	fmstat
  436fd4:	baffffce 	blt	436f14 <_ZN5Radio12processTouchEl+0x74>
  436fd8:	edd46a3a 	flds	s13, [r4, #232]
  436fdc:	eef47ae6 	fcmpes	s15, s13
  436fe0:	eef1fa10 	fmstat
  436fe4:	8affffca 	bhi	436f14 <_ZN5Radio12processTouchEl+0x74>
  436fe8:	edd47a3b 	flds	s15, [r4, #236]
  436fec:	eeb47ae7 	fcmpes	s14, s15
  436ff0:	eef1fa10 	fmstat
  436ff4:	8affffc6 	bhi	436f14 <_ZN5Radio12processTouchEl+0x74>
  436ff8:	e59430c0 	ldr	r3, [r4, #192]
  436ffc:	e3833008 	orr	r3, r3, #8	; 0x8
  437000:	e58430c0 	str	r3, [r4, #192]
  437004:	eaffffc5 	b	436f20 <_ZN5Radio12processTouchEl+0x80>
  437008:	edd47a3f 	flds	s15, [r4, #252]
  43700c:	eeb47ae7 	fcmpes	s14, s15
  437010:	eef1fa10 	fmstat
  437014:	8affffd4 	bhi	436f6c <_ZN5Radio12processTouchEl+0xcc>
  437018:	e3833020 	orr	r3, r3, #32	; 0x20
  43701c:	e58430c0 	str	r3, [r4, #192]
  437020:	eaffffd3 	b	436f74 <_ZN5Radio12processTouchEl+0xd4>
  437024:	e3130020 	tst	r3, #32	; 0x20
  437028:	13833010 	orrne	r3, r3, #16	; 0x10
  43702c:	13822002 	orrne	r2, r2, #2	; 0x2
  437030:	158430c0 	strne	r3, [r4, #192]
  437034:	15842024 	strne	r2, [r4, #36]
  437038:	eaffffd6 	b	436f98 <_ZN5Radio12processTouchEl+0xf8>
  43703c:	00a4ec1c 	.word	0x00a4ec1c

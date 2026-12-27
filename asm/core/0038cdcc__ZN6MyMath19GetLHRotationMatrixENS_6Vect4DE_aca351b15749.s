/* _ZN6MyMath19GetLHRotationMatrixENS_6Vect4DE
 * MyMath::GetLHRotationMatrix(MyMath::Vect4D)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1530
 * Address: 0x0038cdcc  Size: 0x200
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1530
 * Status: analysis listing
 */

0038cdcc <_ZN6MyMath19GetLHRotationMatrixENS_6Vect4DE>:
  38cdcc:	e24dd010 	sub	sp, sp, #16	; 0x10
  38cdd0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38cdd4:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  38cdd8:	e24dd080 	sub	sp, sp, #128	; 0x80
  38cddc:	e28dc0d4 	add	ip, sp, #212	; 0xd4
  38cde0:	e1a04000 	mov	r4, r0
  38cde4:	e28d6030 	add	r6, sp, #48	; 0x30
  38cde8:	e28d5060 	add	r5, sp, #96	; 0x60
  38cdec:	e88c000e 	stm	ip, {r1, r2, r3}
  38cdf0:	ed9dda36 	flds	s26, [sp, #216]
  38cdf4:	eeb7dacd 	fcvtds	d13, s26
  38cdf8:	e28d7020 	add	r7, sp, #32	; 0x20
  38cdfc:	e28d8050 	add	r8, sp, #80	; 0x50
  38ce00:	e28da010 	add	sl, sp, #16	; 0x10
  38ce04:	e28d9040 	add	r9, sp, #64	; 0x40
  38ce08:	ec510b1d 	vmov	r0, r1, d13
  38ce0c:	ebff8e8e 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  38ce10:	ed9d9a37 	flds	s18, [sp, #220]
  38ce14:	eeb79ac9 	fcvtds	d9, s18
  38ce18:	ec410b1b 	vmov	d11, r0, r1
  38ce1c:	ec510b19 	vmov	r0, r1, d9
  38ce20:	ebff8e89 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  38ce24:	ed9dca35 	flds	s24, [sp, #212]
  38ce28:	eeb7cacc 	fcvtds	d12, s24
  38ce2c:	ec410b18 	vmov	d8, r0, r1
  38ce30:	ec510b1c 	vmov	r0, r1, d12
  38ce34:	ebff8e84 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  38ce38:	ec410b1a 	vmov	d10, r0, r1
  38ce3c:	ec510b19 	vmov	r0, r1, d9
  38ce40:	ebff8e2d 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  38ce44:	ec410b19 	vmov	d9, r0, r1
  38ce48:	ec510b1c 	vmov	r0, r1, d12
  38ce4c:	ebff8e2a 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  38ce50:	ec410b1c 	vmov	d12, r0, r1
  38ce54:	ec510b1d 	vmov	r0, r1, d13
  38ce58:	ebff8e27 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  38ce5c:	eddf7a59 	flds	s15, [pc, #356]
  38ce60:	edcd7a1f 	fsts	s15, [sp, #124]
  38ce64:	edcd7a1b 	fsts	s15, [sp, #108]
  38ce68:	edcd7a12 	fsts	s15, [sp, #72]
  38ce6c:	edcd7a17 	fsts	s15, [sp, #92]
  38ce70:	edcd7a10 	fsts	s15, [sp, #64]
  38ce74:	edcd7a11 	fsts	s15, [sp, #68]
  38ce78:	ee2b0b09 	fmuld	d0, d11, d9
  38ce7c:	e28d3070 	add	r3, sp, #112	; 0x70
  38ce80:	e1a0c00d 	mov	ip, sp
  38ce84:	ee2b2b0a 	fmuld	d2, d11, d10
  38ce88:	ec410b16 	vmov	d6, r0, r1
  38ce8c:	ee2c5b06 	fmuld	d5, d12, d6
  38ce90:	ee2a7b06 	fmuld	d7, d10, d6
  38ce94:	ee283b05 	fmuld	d3, d8, d5
  38ce98:	ee284b07 	fmuld	d4, d8, d7
  38ce9c:	ee297b07 	fmuld	d7, d9, d7
  38cea0:	ee295b05 	fmuld	d5, d9, d5
  38cea4:	ee094b0c 	fmacd	d4, d9, d12
  38cea8:	ee0a3b49 	fnmacd	d3, d10, d9
  38ceac:	ee0c7b48 	fnmacd	d7, d12, d8
  38ceb0:	ee085b0a 	fmacd	d5, d8, d10
  38ceb4:	ee2b8b08 	fmuld	d8, d11, d8
  38ceb8:	ee2b1b0c 	fmuld	d1, d11, d12
  38cebc:	eeb74bc4 	fcvtsd	s8, d4
  38cec0:	eeb78bc8 	fcvtsd	s16, d8
  38cec4:	ed8d4a1e 	fsts	s8, [sp, #120]
  38cec8:	eeb73bc3 	fcvtsd	s6, d3
  38cecc:	ed8d8a1c 	fsts	s16, [sp, #112]
  38ced0:	eeb77bc7 	fcvtsd	s14, d7
  38ced4:	ed8d3a1d 	fsts	s6, [sp, #116]
  38ced8:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  38cedc:	e886000f 	stm	r6, {r0, r1, r2, r3}
  38cee0:	eef77a00 	fconsts	s15, #112
  38cee4:	ed8d7a1a 	fsts	s14, [sp, #104]
  38cee8:	eef74bc0 	fcvtsd	s9, d0
  38ceec:	eeb75bc5 	fcvtsd	s10, d5
  38cef0:	edcd4a18 	fsts	s9, [sp, #96]
  38cef4:	eeb76bc6 	fcvtsd	s12, d6
  38cef8:	ed8d5a19 	fsts	s10, [sp, #100]
  38cefc:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  38cf00:	edcd7a13 	fsts	s15, [sp, #76]
  38cf04:	e887000f 	stm	r7, {r0, r1, r2, r3}
  38cf08:	eef77bc2 	fcvtsd	s15, d2
  38cf0c:	eeb77bc1 	fcvtsd	s14, d1
  38cf10:	edcd7a16 	fsts	s15, [sp, #88]
  38cf14:	eddd7a0c 	flds	s15, [sp, #48]
  38cf18:	eeb16a46 	fnegs	s12, s12
  38cf1c:	ed8d7a15 	fsts	s14, [sp, #84]
  38cf20:	ed8d6a14 	fsts	s12, [sp, #80]
  38cf24:	edc47a00 	fsts	s15, [r4]
  38cf28:	e898000f 	ldm	r8, {r0, r1, r2, r3}
  38cf2c:	eddd7a08 	flds	s15, [sp, #32]
  38cf30:	edc47a04 	fsts	s15, [r4, #16]
  38cf34:	eddd7a0d 	flds	s15, [sp, #52]
  38cf38:	edc47a01 	fsts	s15, [r4, #4]
  38cf3c:	eddd7a09 	flds	s15, [sp, #36]
  38cf40:	edc47a05 	fsts	s15, [r4, #20]
  38cf44:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  38cf48:	eddd7a04 	flds	s15, [sp, #16]
  38cf4c:	edc47a08 	fsts	s15, [r4, #32]
  38cf50:	e899000f 	ldm	r9, {r0, r1, r2, r3}
  38cf54:	eddd7a05 	flds	s15, [sp, #20]
  38cf58:	edc47a09 	fsts	s15, [r4, #36]
  38cf5c:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  38cf60:	eddd7a00 	flds	s15, [sp]
  38cf64:	edc47a0c 	fsts	s15, [r4, #48]
  38cf68:	e1a00004 	mov	r0, r4
  38cf6c:	eddd7a01 	flds	s15, [sp, #4]
  38cf70:	edc47a0d 	fsts	s15, [r4, #52]
  38cf74:	eddd7a0e 	flds	s15, [sp, #56]
  38cf78:	edc47a02 	fsts	s15, [r4, #8]
  38cf7c:	eddd7a0a 	flds	s15, [sp, #40]
  38cf80:	edc47a06 	fsts	s15, [r4, #24]
  38cf84:	eddd7a06 	flds	s15, [sp, #24]
  38cf88:	edc47a0a 	fsts	s15, [r4, #40]
  38cf8c:	eddd7a02 	flds	s15, [sp, #8]
  38cf90:	edc47a0e 	fsts	s15, [r4, #56]
  38cf94:	eddd7a0f 	flds	s15, [sp, #60]
  38cf98:	edc47a03 	fsts	s15, [r4, #12]
  38cf9c:	eddd7a0b 	flds	s15, [sp, #44]
  38cfa0:	edc47a07 	fsts	s15, [r4, #28]
  38cfa4:	eddd7a07 	flds	s15, [sp, #28]
  38cfa8:	edc47a0b 	fsts	s15, [r4, #44]
  38cfac:	eddd7a03 	flds	s15, [sp, #12]
  38cfb0:	edc47a0f 	fsts	s15, [r4, #60]
  38cfb4:	e28dd080 	add	sp, sp, #128	; 0x80
  38cfb8:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  38cfbc:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  38cfc0:	e28dd010 	add	sp, sp, #16	; 0x10
  38cfc4:	e12fff1e 	bx	lr
  38cfc8:	00000000 	.word	0x00000000

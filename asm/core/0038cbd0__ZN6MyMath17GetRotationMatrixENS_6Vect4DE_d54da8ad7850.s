/* _ZN6MyMath17GetRotationMatrixENS_6Vect4DE
 * MyMath::GetRotationMatrix(MyMath::Vect4D)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11454
 * Address: 0x0038cbd0  Size: 0x1fc
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11454
 * Status: analysis listing
 */

0038cbd0 <_ZN6MyMath17GetRotationMatrixENS_6Vect4DE>:
  38cbd0:	e24dd010 	sub	sp, sp, #16	; 0x10
  38cbd4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38cbd8:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  38cbdc:	e24dd080 	sub	sp, sp, #128	; 0x80
  38cbe0:	e28dc0d4 	add	ip, sp, #212	; 0xd4
  38cbe4:	e1a04000 	mov	r4, r0
  38cbe8:	e28d6030 	add	r6, sp, #48	; 0x30
  38cbec:	e28d5060 	add	r5, sp, #96	; 0x60
  38cbf0:	e88c000e 	stm	ip, {r1, r2, r3}
  38cbf4:	ed9dda36 	flds	s26, [sp, #216]
  38cbf8:	eeb7dacd 	fcvtds	d13, s26
  38cbfc:	e28d7020 	add	r7, sp, #32	; 0x20
  38cc00:	e28d8050 	add	r8, sp, #80	; 0x50
  38cc04:	e28da010 	add	sl, sp, #16	; 0x10
  38cc08:	e28d9040 	add	r9, sp, #64	; 0x40
  38cc0c:	ec510b1d 	vmov	r0, r1, d13
  38cc10:	ebff8f0d 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  38cc14:	ed9d9a37 	flds	s18, [sp, #220]
  38cc18:	eeb79ac9 	fcvtds	d9, s18
  38cc1c:	ec410b1c 	vmov	d12, r0, r1
  38cc20:	ec510b19 	vmov	r0, r1, d9
  38cc24:	ebff8f08 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  38cc28:	ed9dba35 	flds	s22, [sp, #212]
  38cc2c:	eeb7bacb 	fcvtds	d11, s22
  38cc30:	ec410b18 	vmov	d8, r0, r1
  38cc34:	ec510b1b 	vmov	r0, r1, d11
  38cc38:	ebff8f03 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  38cc3c:	ec410b1a 	vmov	d10, r0, r1
  38cc40:	ec510b19 	vmov	r0, r1, d9
  38cc44:	ebff8eac 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  38cc48:	ec410b19 	vmov	d9, r0, r1
  38cc4c:	ec510b1b 	vmov	r0, r1, d11
  38cc50:	ebff8ea9 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  38cc54:	ec410b1b 	vmov	d11, r0, r1
  38cc58:	ec510b1d 	vmov	r0, r1, d13
  38cc5c:	ebff8ea6 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  38cc60:	eddf7a58 	flds	s15, [pc, #352]
  38cc64:	edcd7a1f 	fsts	s15, [sp, #124]
  38cc68:	edcd7a1b 	fsts	s15, [sp, #108]
  38cc6c:	edcd7a12 	fsts	s15, [sp, #72]
  38cc70:	edcd7a17 	fsts	s15, [sp, #92]
  38cc74:	edcd7a10 	fsts	s15, [sp, #64]
  38cc78:	edcd7a11 	fsts	s15, [sp, #68]
  38cc7c:	ee2c0b49 	fnmuld	d0, d12, d9
  38cc80:	e28d3070 	add	r3, sp, #112	; 0x70
  38cc84:	e1a0c00d 	mov	ip, sp
  38cc88:	ee2c2b0a 	fmuld	d2, d12, d10
  38cc8c:	ec410b16 	vmov	d6, r0, r1
  38cc90:	ee2b5b06 	fmuld	d5, d11, d6
  38cc94:	ee2a7b06 	fmuld	d7, d10, d6
  38cc98:	ee283b05 	fmuld	d3, d8, d5
  38cc9c:	ee284b07 	fmuld	d4, d8, d7
  38cca0:	ee297b07 	fmuld	d7, d9, d7
  38cca4:	ee295b05 	fmuld	d5, d9, d5
  38cca8:	ee194b0b 	fmscd	d4, d9, d11
  38ccac:	ee0a3b09 	fmacd	d3, d10, d9
  38ccb0:	ee087b0b 	fmacd	d7, d8, d11
  38ccb4:	ee185b0a 	fmscd	d5, d8, d10
  38ccb8:	ee2c8b08 	fmuld	d8, d12, d8
  38ccbc:	ee2b1b4c 	fnmuld	d1, d11, d12
  38ccc0:	eeb74bc4 	fcvtsd	s8, d4
  38ccc4:	eeb78bc8 	fcvtsd	s16, d8
  38ccc8:	ed8d4a1e 	fsts	s8, [sp, #120]
  38cccc:	eeb73bc3 	fcvtsd	s6, d3
  38ccd0:	ed8d8a1c 	fsts	s16, [sp, #112]
  38ccd4:	eeb77bc7 	fcvtsd	s14, d7
  38ccd8:	ed8d3a1d 	fsts	s6, [sp, #116]
  38ccdc:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  38cce0:	e886000f 	stm	r6, {r0, r1, r2, r3}
  38cce4:	eef77a00 	fconsts	s15, #112
  38cce8:	ed8d7a1a 	fsts	s14, [sp, #104]
  38ccec:	eef74bc0 	fcvtsd	s9, d0
  38ccf0:	eeb75bc5 	fcvtsd	s10, d5
  38ccf4:	edcd4a18 	fsts	s9, [sp, #96]
  38ccf8:	ed8d5a19 	fsts	s10, [sp, #100]
  38ccfc:	eeb76bc6 	fcvtsd	s12, d6
  38cd00:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  38cd04:	edcd7a13 	fsts	s15, [sp, #76]
  38cd08:	e887000f 	stm	r7, {r0, r1, r2, r3}
  38cd0c:	eef77bc2 	fcvtsd	s15, d2
  38cd10:	ed8d6a14 	fsts	s12, [sp, #80]
  38cd14:	eeb77bc1 	fcvtsd	s14, d1
  38cd18:	edcd7a16 	fsts	s15, [sp, #88]
  38cd1c:	eddd7a0c 	flds	s15, [sp, #48]
  38cd20:	ed8d7a15 	fsts	s14, [sp, #84]
  38cd24:	edc47a00 	fsts	s15, [r4]
  38cd28:	e898000f 	ldm	r8, {r0, r1, r2, r3}
  38cd2c:	eddd7a08 	flds	s15, [sp, #32]
  38cd30:	edc47a04 	fsts	s15, [r4, #16]
  38cd34:	eddd7a0d 	flds	s15, [sp, #52]
  38cd38:	edc47a01 	fsts	s15, [r4, #4]
  38cd3c:	eddd7a09 	flds	s15, [sp, #36]
  38cd40:	edc47a05 	fsts	s15, [r4, #20]
  38cd44:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  38cd48:	eddd7a04 	flds	s15, [sp, #16]
  38cd4c:	edc47a08 	fsts	s15, [r4, #32]
  38cd50:	e899000f 	ldm	r9, {r0, r1, r2, r3}
  38cd54:	eddd7a05 	flds	s15, [sp, #20]
  38cd58:	edc47a09 	fsts	s15, [r4, #36]
  38cd5c:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  38cd60:	eddd7a00 	flds	s15, [sp]
  38cd64:	edc47a0c 	fsts	s15, [r4, #48]
  38cd68:	e1a00004 	mov	r0, r4
  38cd6c:	eddd7a01 	flds	s15, [sp, #4]
  38cd70:	edc47a0d 	fsts	s15, [r4, #52]
  38cd74:	eddd7a0e 	flds	s15, [sp, #56]
  38cd78:	edc47a02 	fsts	s15, [r4, #8]
  38cd7c:	eddd7a0a 	flds	s15, [sp, #40]
  38cd80:	edc47a06 	fsts	s15, [r4, #24]
  38cd84:	eddd7a06 	flds	s15, [sp, #24]
  38cd88:	edc47a0a 	fsts	s15, [r4, #40]
  38cd8c:	eddd7a02 	flds	s15, [sp, #8]
  38cd90:	edc47a0e 	fsts	s15, [r4, #56]
  38cd94:	eddd7a0f 	flds	s15, [sp, #60]
  38cd98:	edc47a03 	fsts	s15, [r4, #12]
  38cd9c:	eddd7a0b 	flds	s15, [sp, #44]
  38cda0:	edc47a07 	fsts	s15, [r4, #28]
  38cda4:	eddd7a07 	flds	s15, [sp, #28]
  38cda8:	edc47a0b 	fsts	s15, [r4, #44]
  38cdac:	eddd7a03 	flds	s15, [sp, #12]
  38cdb0:	edc47a0f 	fsts	s15, [r4, #60]
  38cdb4:	e28dd080 	add	sp, sp, #128	; 0x80
  38cdb8:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  38cdbc:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  38cdc0:	e28dd010 	add	sp, sp, #16	; 0x10
  38cdc4:	e12fff1e 	bx	lr
  38cdc8:	00000000 	.word	0x00000000

/* _ZN15ContactListener12BeginContactEP9b2Contact
 * ContactListener::BeginContact(b2Contact*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19964
 * Address: 0x003d2b18  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19964
 * Status: analysis listing
 */

003d2b18 <_ZN15ContactListener12BeginContactEP9b2Contact>:
  3d2b18:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3d2b1c:	e1a04001 	mov	r4, r1
  3d2b20:	e24dd030 	sub	sp, sp, #48	; 0x30
  3d2b24:	e1a07000 	mov	r7, r0
  3d2b28:	e5943030 	ldr	r3, [r4, #48]
  3d2b2c:	e28d5008 	add	r5, sp, #8	; 0x8
  3d2b30:	e594c034 	ldr	ip, [r4, #52]
  3d2b34:	e2811038 	add	r1, r1, #56	; 0x38
  3d2b38:	e1a00005 	mov	r0, r5
  3d2b3c:	e2856008 	add	r6, r5, #8	; 0x8
  3d2b40:	e5932020 	ldr	r2, [r3, #32]
  3d2b44:	e28d8020 	add	r8, sp, #32	; 0x20
  3d2b48:	e5933024 	ldr	r3, [r3, #36]
  3d2b4c:	e59ce020 	ldr	lr, [ip, #32]
  3d2b50:	e282200c 	add	r2, r2, #12	; 0xc
  3d2b54:	e5933008 	ldr	r3, [r3, #8]
  3d2b58:	e28ee00c 	add	lr, lr, #12	; 0xc
  3d2b5c:	e58de000 	str	lr, [sp]
  3d2b60:	e59cc024 	ldr	ip, [ip, #36]
  3d2b64:	eddc7a02 	flds	s15, [ip, #8]
  3d2b68:	edcd7a01 	fsts	s15, [sp, #4]
  3d2b6c:	eb1649c3 	bl	965280 <_ZN15b2WorldManifold10InitializeEPK10b2ManifoldRK11b2TransformfS5_f>
  3d2b70:	ed9d7a03 	flds	s14, [sp, #12]
  3d2b74:	eddd7a02 	flds	s15, [sp, #8]
  3d2b78:	eeb17a47 	fnegs	s14, s14
  3d2b7c:	e594c030 	ldr	ip, [r4, #48]
  3d2b80:	e594e034 	ldr	lr, [r4, #52]
  3d2b84:	ed9d4a04 	flds	s8, [sp, #16]
  3d2b88:	eddd4a05 	flds	s9, [sp, #20]
  3d2b8c:	e1a0100c 	mov	r1, ip
  3d2b90:	e1a0200e 	mov	r2, lr
  3d2b94:	e1a00007 	mov	r0, r7
  3d2b98:	eef17a67 	fnegs	s15, s15
  3d2b9c:	ed8d7a0b 	fsts	s14, [sp, #44]
  3d2ba0:	e1a03006 	mov	r3, r6
  3d2ba4:	edcd7a0a 	fsts	s15, [sp, #40]
  3d2ba8:	e59cc020 	ldr	ip, [ip, #32]
  3d2bac:	e59ee020 	ldr	lr, [lr, #32]
  3d2bb0:	eddc3a11 	flds	s7, [ip, #68]
  3d2bb4:	ed9c3a12 	flds	s6, [ip, #72]
  3d2bb8:	ed9e2a11 	flds	s4, [lr, #68]
  3d2bbc:	edde2a12 	flds	s5, [lr, #72]
  3d2bc0:	ee743a63 	fsubs	s7, s8, s7
  3d2bc4:	eddc5a17 	flds	s11, [ip, #92]
  3d2bc8:	ed9e5a17 	flds	s10, [lr, #92]
  3d2bcc:	ed9e6a15 	flds	s12, [lr, #84]
  3d2bd0:	eddc6a15 	flds	s13, [ip, #84]
  3d2bd4:	ed9e7a16 	flds	s14, [lr, #88]
  3d2bd8:	eddc7a16 	flds	s15, [ip, #88]
  3d2bdc:	e88d0120 	stm	sp, {r5, r8}
  3d2be0:	ee343ac3 	fsubs	s6, s9, s6
  3d2be4:	ee344a42 	fsubs	s8, s8, s4
  3d2be8:	ee744ae2 	fsubs	s9, s9, s5
  3d2bec:	ee456ac3 	fnmacs	s13, s11, s6
  3d2bf0:	ee056a64 	fnmacs	s12, s10, s9
  3d2bf4:	ee057a04 	fmacs	s14, s10, s8
  3d2bf8:	ee457aa3 	fmacs	s15, s11, s7
  3d2bfc:	ee766a66 	fsubs	s13, s12, s13
  3d2c00:	ee777a67 	fsubs	s15, s14, s15
  3d2c04:	edcd6a08 	fsts	s13, [sp, #32]
  3d2c08:	edcd7a09 	fsts	s15, [sp, #36]
  3d2c0c:	ebfffc7f 	bl	3d1e10 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_>
  3d2c10:	e3500000 	cmp	r0, #0	; 0x0
  3d2c14:	1a000007 	bne	3d2c38 <_ZN15ContactListener12BeginContactEP9b2Contact+0x120>
  3d2c18:	e5942030 	ldr	r2, [r4, #48]
  3d2c1c:	e1a00007 	mov	r0, r7
  3d2c20:	e5941034 	ldr	r1, [r4, #52]
  3d2c24:	e1a03006 	mov	r3, r6
  3d2c28:	e28dc028 	add	ip, sp, #40	; 0x28
  3d2c2c:	e58d8004 	str	r8, [sp, #4]
  3d2c30:	e58dc000 	str	ip, [sp]
  3d2c34:	ebfffc75 	bl	3d1e10 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_>
  3d2c38:	e28dd030 	add	sp, sp, #48	; 0x30
  3d2c3c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

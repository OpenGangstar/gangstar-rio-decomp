/* _ZN10PhysicInfo17FindHeightWithCarEP9Character
 * PhysicInfo::FindHeightWithCar(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28426
 * Address: 0x003cfce4  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28426
 * Status: analysis listing
 */

003cfce4 <_ZN10PhysicInfo17FindHeightWithCarEP9Character>:
  3cfce4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3cfce8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  3cfcec:	e1a05000 	mov	r5, r0
  3cfcf0:	e5913000 	ldr	r3, [r1]
  3cfcf4:	e24dd010 	sub	sp, sp, #16	; 0x10
  3cfcf8:	e1a00001 	mov	r0, r1
  3cfcfc:	e1a04001 	mov	r4, r1
  3cfd00:	e1a0e00f 	mov	lr, pc
  3cfd04:	e593f08c 	ldr	pc, [r3, #140]
  3cfd08:	e594276c 	ldr	r2, [r4, #1900]
  3cfd0c:	e5923000 	ldr	r3, [r2]
  3cfd10:	e59060a4 	ldr	r6, [r0, #164]
  3cfd14:	e1a00002 	mov	r0, r2
  3cfd18:	e1a0e00f 	mov	lr, pc
  3cfd1c:	e593f08c 	ldr	pc, [r3, #140]
  3cfd20:	e5963000 	ldr	r3, [r6]
  3cfd24:	e1a00003 	mov	r0, r3
  3cfd28:	e5933000 	ldr	r3, [r3]
  3cfd2c:	e1a0e00f 	mov	lr, pc
  3cfd30:	e593f0bc 	ldr	pc, [r3, #188]
  3cfd34:	e1a03000 	mov	r3, r0
  3cfd38:	e594076c 	ldr	r0, [r4, #1900]
  3cfd3c:	ed938a00 	flds	s16, [r3]
  3cfd40:	ed939a01 	flds	s18, [r3, #4]
  3cfd44:	e28000a0 	add	r0, r0, #160	; 0xa0
  3cfd48:	e5937014 	ldr	r7, [r3, #20]
  3cfd4c:	edd38a03 	flds	s17, [r3, #12]
  3cfd50:	edd39a04 	flds	s19, [r3, #16]
  3cfd54:	eb00526a 	bl	3e4704 <_ZNK13CollisionMesh7getAABBEv>
  3cfd58:	edd07a03 	flds	s15, [r0, #12]
  3cfd5c:	eeb48ae7 	fcmpes	s16, s15
  3cfd60:	edd06a01 	flds	s13, [r0, #4]
  3cfd64:	edd07a00 	flds	s15, [r0]
  3cfd68:	e5906008 	ldr	r6, [r0, #8]
  3cfd6c:	ed907a04 	flds	s14, [r0, #16]
  3cfd70:	eef1fa10 	fmstat
  3cfd74:	8a00001b 	bhi	3cfde8 <_ZN10PhysicInfo17FindHeightWithCarEP9Character+0x104>
  3cfd78:	eef48ae7 	fcmpes	s17, s15
  3cfd7c:	eef1fa10 	fmstat
  3cfd80:	ba000018 	blt	3cfde8 <_ZN10PhysicInfo17FindHeightWithCarEP9Character+0x104>
  3cfd84:	eeb49ac7 	fcmpes	s18, s14
  3cfd88:	eef1fa10 	fmstat
  3cfd8c:	8a000015 	bhi	3cfde8 <_ZN10PhysicInfo17FindHeightWithCarEP9Character+0x104>
  3cfd90:	eef49ae6 	fcmpes	s19, s13
  3cfd94:	eef1fa10 	fmstat
  3cfd98:	ba000012 	blt	3cfde8 <_ZN10PhysicInfo17FindHeightWithCarEP9Character+0x104>
  3cfd9c:	e28d8004 	add	r8, sp, #4	; 0x4
  3cfda0:	e5943000 	ldr	r3, [r4]
  3cfda4:	e1a00008 	mov	r0, r8
  3cfda8:	e1a01004 	mov	r1, r4
  3cfdac:	e1a0e00f 	mov	lr, pc
  3cfdb0:	e593f06c 	ldr	pc, [r3, #108]
  3cfdb4:	e1a00008 	mov	r0, r8
  3cfdb8:	e1a01007 	mov	r1, r7
  3cfdbc:	e1a03006 	mov	r3, r6
  3cfdc0:	e594276c 	ldr	r2, [r4, #1900]
  3cfdc4:	eb0044c7 	bl	3e10e8 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef>
  3cfdc8:	ed9f7a09 	flds	s14, [pc, #36]
  3cfdcc:	ee070a90 	fmsr	s15, r0
  3cfdd0:	eef47a47 	fcmps	s15, s14
  3cfdd4:	eef1fa10 	fmstat
  3cfdd8:	1dc57a99 	fstsne	s15, [r5, #612]
  3cfddc:	03a03000 	moveq	r3, #0	; 0x0
  3cfde0:	0584376c 	streq	r3, [r4, #1900]
  3cfde4:	05c43aaf 	strbeq	r3, [r4, #2735]
  3cfde8:	e28dd010 	add	sp, sp, #16	; 0x10
  3cfdec:	ecbd8b04 	vldmia	sp!, {d8-d9}
  3cfdf0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3cfdf4:	c97423f0 	.word	0xc97423f0

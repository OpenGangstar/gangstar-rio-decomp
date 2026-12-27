/* _ZN9Character20steerTowardDeepWaterEv
 * Character::steerTowardDeepWater()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29745
 * Address: 0x00576fbc  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 29745
 * Status: analysis listing
 */

00576fbc <_ZN9Character20steerTowardDeepWaterEv>:
  576fbc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  576fc0:	ed2d8b02 	vstmdb	sp!, {d8}
  576fc4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  576fc8:	e1a04000 	mov	r4, r0
  576fcc:	e5905884 	ldr	r5, [r0, #2180]
  576fd0:	eb00719c 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  576fd4:	e3500007 	cmp	r0, #7	; 0x7
  576fd8:	0a00000a 	beq	577008 <_ZN9Character20steerTowardDeepWaterEv+0x4c>
  576fdc:	e30038b8 	movw	r3, #2232	; 0x8b8
  576fe0:	e3a00004 	mov	r0, #4	; 0x4
  576fe4:	e3a01000 	mov	r1, #0	; 0x0
  576fe8:	e18460d3 	ldrd	r6, [r4, r3]
  576fec:	e0062000 	and	r2, r6, r0
  576ff0:	e0073001 	and	r3, r7, r1
  576ff4:	e3520004 	cmp	r2, #4	; 0x4
  576ff8:	0a00003b 	beq	5770ec <_ZN9Character20steerTowardDeepWaterEv+0x130>
  576ffc:	e3a0143f 	mov	r1, #1056964608	; 0x3f000000
  577000:	e1a00005 	mov	r0, r5
  577004:	eb02a6d7 	bl	620b68 <_ZN7Vehicle10accelerateEf>
  577008:	e3a01000 	mov	r1, #0	; 0x0
  57700c:	e1a00005 	mov	r0, r5
  577010:	e594602c 	ldr	r6, [r4, #44]
  577014:	eb02c88f 	bl	629258 <_ZN7Vehicle8getWheelEi>
  577018:	e5943000 	ldr	r3, [r4]
  57701c:	ed9f8a36 	flds	s16, [pc, #216]
  577020:	e280700c 	add	r7, r0, #12	; 0xc
  577024:	e1a00004 	mov	r0, r4
  577028:	e1a0e00f 	mov	lr, pc
  57702c:	e593f0bc 	ldr	pc, [r3, #188]
  577030:	e1a01007 	mov	r1, r7
  577034:	e3a03000 	mov	r3, #0	; 0x0
  577038:	edd07a02 	flds	s15, [r0, #8]
  57703c:	e1a02000 	mov	r2, r0
  577040:	ed927a05 	flds	s14, [r2, #20]
  577044:	ee777a67 	fsubs	s15, s14, s15
  577048:	e1a00006 	mov	r0, r6
  57704c:	ed8d8a00 	fsts	s16, [sp]
  577050:	ee172a90 	fmrs	r2, s15
  577054:	ebf97ff1 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  577058:	e3a01001 	mov	r1, #1	; 0x1
  57705c:	e594602c 	ldr	r6, [r4, #44]
  577060:	ee080a90 	fmsr	s17, r0
  577064:	e1a00005 	mov	r0, r5
  577068:	eb02c87a 	bl	629258 <_ZN7Vehicle8getWheelEi>
  57706c:	e5943000 	ldr	r3, [r4]
  577070:	e280700c 	add	r7, r0, #12	; 0xc
  577074:	e1a00004 	mov	r0, r4
  577078:	e1a0e00f 	mov	lr, pc
  57707c:	e593f0bc 	ldr	pc, [r3, #188]
  577080:	e1a01007 	mov	r1, r7
  577084:	edd07a02 	flds	s15, [r0, #8]
  577088:	e1a03000 	mov	r3, r0
  57708c:	ed937a05 	flds	s14, [r3, #20]
  577090:	ee777a67 	fsubs	s15, s14, s15
  577094:	e1a00006 	mov	r0, r6
  577098:	e3a03000 	mov	r3, #0	; 0x0
  57709c:	ed8d8a00 	fsts	s16, [sp]
  5770a0:	ee172a90 	fmrs	r2, s15
  5770a4:	ebf97fdd 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  5770a8:	ed9f7a14 	flds	s14, [pc, #80]
  5770ac:	e5953000 	ldr	r3, [r5]
  5770b0:	ee070a90 	fmsr	s15, r0
  5770b4:	ee877a87 	fdivs	s14, s15, s14
  5770b8:	e1a00005 	mov	r0, r5
  5770bc:	eef48ae7 	fcmpes	s17, s15
  5770c0:	eef77a00 	fconsts	s15, #112
  5770c4:	eef1fa10 	fmstat
  5770c8:	43a01000 	movmi	r1, #0	; 0x0
  5770cc:	53a01001 	movpl	r1, #1	; 0x1
  5770d0:	ee777a27 	fadds	s15, s14, s15
  5770d4:	ee172a90 	fmrs	r2, s15
  5770d8:	e1a0e00f 	mov	lr, pc
  5770dc:	e593f128 	ldr	pc, [r3, #296]
  5770e0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5770e4:	ecbd8b02 	vldmia	sp!, {d8}
  5770e8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5770ec:	e3530000 	cmp	r3, #0	; 0x0
  5770f0:	03a015fe 	moveq	r1, #1065353216	; 0x3f800000
  5770f4:	0affffc1 	beq	577000 <_ZN9Character20steerTowardDeepWaterEv+0x44>
  5770f8:	eaffffbf 	b	576ffc <_ZN9Character20steerTowardDeepWaterEv+0x40>
  5770fc:	00000000 	.word	0x00000000
  577100:	437a0000 	.word	0x437a0000

/* _ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE
 * TrainCar::updatePostPhysics(glitch::core::line3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8957
 * Address: 0x004faa28  Size: 0x2d8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8957
 * Status: analysis listing
 */

004faa28 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>:
  4faa28:	e92d4030 	push	{r4, r5, lr}
  4faa2c:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  4faa30:	edd17a01 	flds	s15, [r1, #4]
  4faa34:	edd18a04 	flds	s17, [r1, #16]
  4faa38:	ee788ae7 	fsubs	s17, s17, s15
  4faa3c:	ed919a03 	flds	s18, [r1, #12]
  4faa40:	edd16a00 	flds	s13, [r1]
  4faa44:	ed917a02 	flds	s14, [r1, #8]
  4faa48:	edd19a05 	flds	s19, [r1, #20]
  4faa4c:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  4faa50:	e1a04000 	mov	r4, r0
  4faa54:	e1a05002 	mov	r5, r2
  4faa58:	ee687aa8 	fmuls	s15, s17, s17
  4faa5c:	ee399a66 	fsubs	s18, s18, s13
  4faa60:	ee497a09 	fmacs	s15, s18, s18
  4faa64:	ee799ac7 	fsubs	s19, s19, s14
  4faa68:	ee497aa9 	fmacs	s15, s19, s19
  4faa6c:	eef57a40 	fcmpzs	s15
  4faa70:	eef1fa10 	fmstat
  4faa74:	1a000072 	bne	4fac44 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x21c>
  4faa78:	e5943024 	ldr	r3, [r4, #36]
  4faa7c:	e59420b0 	ldr	r2, [r4, #176]
  4faa80:	ed92aa14 	flds	s20, [r2, #80]
  4faa84:	e3530000 	cmp	r3, #0	; 0x0
  4faa88:	0a00006a 	beq	4fac38 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x210>
  4faa8c:	e1a00003 	mov	r0, r3
  4faa90:	e1a01005 	mov	r1, r5
  4faa94:	e5933000 	ldr	r3, [r3]
  4faa98:	e1a0e00f 	mov	lr, pc
  4faa9c:	e593f0a8 	ldr	pc, [r3, #168]
  4faaa0:	e5940024 	ldr	r0, [r4, #36]
  4faaa4:	e3500000 	cmp	r0, #0	; 0x0
  4faaa8:	0a000078 	beq	4fac90 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x268>
  4faaac:	e3a01000 	mov	r1, #0	; 0x0
  4faab0:	eeb6ba00 	fconsts	s22, #96
  4faab4:	eb067891 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4faab8:	ed957a02 	flds	s14, [r5, #8]
  4faabc:	eddf7a87 	flds	s15, [pc, #540]
  4faac0:	e28d205c 	add	r2, sp, #92	; 0x5c
  4faac4:	e59400b0 	ldr	r0, [r4, #176]
  4faac8:	ed9f8a85 	flds	s16, [pc, #532]
  4faacc:	ed8d8a17 	fsts	s16, [sp, #92]
  4faad0:	ed8d8a18 	fsts	s16, [sp, #96]
  4faad4:	ee876a27 	fdivs	s12, s14, s15
  4faad8:	ee2aaa0b 	fmuls	s20, s20, s22
  4faadc:	ee161a10 	fmrs	r1, s12
  4faae0:	eef7aa00 	fconsts	s21, #112
  4faae4:	edcdaa19 	fsts	s21, [sp, #100]
  4faae8:	eb11bcfe 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4faaec:	ee1a0a10 	fmrs	r0, s20
  4faaf0:	edcdaa0c 	fsts	s21, [sp, #48]
  4faaf4:	ed8d8a0d 	fsts	s16, [sp, #52]
  4faaf8:	ed8d8a0e 	fsts	s16, [sp, #56]
  4faafc:	ed8d8a0f 	fsts	s16, [sp, #60]
  4fab00:	edcdaa10 	fsts	s21, [sp, #64]
  4fab04:	ed8d8a09 	fsts	s16, [sp, #36]
  4fab08:	ed8d8a0a 	fsts	s16, [sp, #40]
  4fab0c:	ed8d8a0b 	fsts	s16, [sp, #44]
  4fab10:	ebf9d9cc 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4fab14:	ee0a0a90 	fmsr	s21, r0
  4fab18:	ee1a0a10 	fmrs	r0, s20
  4fab1c:	ebf9d8dc 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4fab20:	ee687a88 	fmuls	s15, s17, s16
  4fab24:	edcdaa07 	fsts	s21, [sp, #28]
  4fab28:	ee597a08 	fmscs	s15, s18, s16
  4fab2c:	e58d0020 	str	r0, [sp, #32]
  4fab30:	e28d0050 	add	r0, sp, #80	; 0x50
  4fab34:	ee297a88 	fmuls	s14, s19, s16
  4fab38:	edcd7a16 	fsts	s15, [sp, #88]
  4fab3c:	ee6a6a88 	fmuls	s13, s21, s16
  4fab40:	ee777a49 	fsubs	s15, s14, s18
  4fab44:	edcd6a06 	fsts	s13, [sp, #24]
  4fab48:	edcd6a05 	fsts	s13, [sp, #20]
  4fab4c:	ee387ac7 	fsubs	s14, s17, s14
  4fab50:	edcd7a15 	fsts	s15, [sp, #84]
  4fab54:	ed8d7a14 	fsts	s14, [sp, #80]
  4fab58:	ebfbe71e 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4fab5c:	e1a03000 	mov	r3, r0
  4fab60:	e28d0044 	add	r0, sp, #68	; 0x44
  4fab64:	ed93aa02 	flds	s20, [r3, #8]
  4fab68:	edd3aa00 	flds	s21, [r3]
  4fab6c:	edd3ba01 	flds	s23, [r3, #4]
  4fab70:	ed8d8a13 	fsts	s16, [sp, #76]
  4fab74:	edcd8a12 	fsts	s17, [sp, #72]
  4fab78:	ed8d9a11 	fsts	s18, [sp, #68]
  4fab7c:	ebfbe715 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4fab80:	eeb77ae9 	fcvtds	d7, s19
  4fab84:	ec510b17 	vmov	r0, r1, d7
  4fab88:	eddd7a12 	flds	s15, [sp, #72]
  4fab8c:	ee687aa7 	fmuls	s15, s17, s15
  4fab90:	ed9d7a11 	flds	s14, [sp, #68]
  4fab94:	ee497a07 	fmacs	s15, s18, s14
  4fab98:	ed9d7a13 	flds	s14, [sp, #76]
  4fab9c:	ee497a87 	fmacs	s15, s19, s14
  4faba0:	eeb76ae7 	fcvtds	d6, s15
  4faba4:	ec532b16 	vmov	r2, r3, d6
  4faba8:	ebf9d69d 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  4fabac:	ec410b16 	vmov	d6, r0, r1
  4fabb0:	eef77bc6 	fcvtsd	s15, d6
  4fabb4:	ee278a8b 	fmuls	s16, s15, s22
  4fabb8:	ee180a10 	fmrs	r0, s16
  4fabbc:	ebf9d9a1 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4fabc0:	ee080a90 	fmsr	s17, r0
  4fabc4:	ee180a10 	fmrs	r0, s16
  4fabc8:	ebf9d8b1 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4fabcc:	ee6a7a28 	fmuls	s15, s20, s17
  4fabd0:	e28d1024 	add	r1, sp, #36	; 0x24
  4fabd4:	e28d2014 	add	r2, sp, #20	; 0x14
  4fabd8:	ee2a7aa8 	fmuls	s14, s21, s17
  4fabdc:	edcd7a0b 	fsts	s15, [sp, #44]
  4fabe0:	ee6b7aa8 	fmuls	s15, s23, s17
  4fabe4:	ed8d7a09 	fsts	s14, [sp, #36]
  4fabe8:	e58d0030 	str	r0, [sp, #48]
  4fabec:	e28d0004 	add	r0, sp, #4	; 0x4
  4fabf0:	edcd7a0a 	fsts	s15, [sp, #40]
  4fabf4:	ebfea146 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4fabf8:	e5943024 	ldr	r3, [r4, #36]
  4fabfc:	eddd7a01 	flds	s15, [sp, #4]
  4fac00:	edcd7a0d 	fsts	s15, [sp, #52]
  4fac04:	eddd7a02 	flds	s15, [sp, #8]
  4fac08:	e3530000 	cmp	r3, #0	; 0x0
  4fac0c:	edcd7a0e 	fsts	s15, [sp, #56]
  4fac10:	eddd7a03 	flds	s15, [sp, #12]
  4fac14:	edcd7a0f 	fsts	s15, [sp, #60]
  4fac18:	eddd7a04 	flds	s15, [sp, #16]
  4fac1c:	edcd7a10 	fsts	s15, [sp, #64]
  4fac20:	0a000024 	beq	4facb8 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x290>
  4fac24:	e1a00003 	mov	r0, r3
  4fac28:	e28d1034 	add	r1, sp, #52	; 0x34
  4fac2c:	e5933000 	ldr	r3, [r3]
  4fac30:	e1a0e00f 	mov	lr, pc
  4fac34:	e593f0a0 	ldr	pc, [r3, #160]
  4fac38:	e28dd06c 	add	sp, sp, #108	; 0x6c
  4fac3c:	ecbd8b08 	vldmia	sp!, {d8-d11}
  4fac40:	e8bd8030 	pop	{r4, r5, pc}
  4fac44:	eeb17ae7 	fsqrts	s14, s15
  4fac48:	eeb47a47 	fcmps	s14, s14
  4fac4c:	eef1fa10 	fmstat
  4fac50:	1a000005 	bne	4fac6c <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x244>
  4fac54:	eef77a00 	fconsts	s15, #112
  4fac58:	eec77a87 	fdivs	s15, s15, s14
  4fac5c:	ee699aa7 	fmuls	s19, s19, s15
  4fac60:	ee299a27 	fmuls	s18, s18, s15
  4fac64:	ee688aa7 	fmuls	s17, s17, s15
  4fac68:	eaffff82 	b	4faa78 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x50>
  4fac6c:	ee170a90 	fmrs	r0, s15
  4fac70:	ebf9d6ec 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4fac74:	eef77a00 	fconsts	s15, #112
  4fac78:	ee070a10 	fmsr	s14, r0
  4fac7c:	eec77a87 	fdivs	s15, s15, s14
  4fac80:	ee699aa7 	fmuls	s19, s19, s15
  4fac84:	ee299a27 	fmuls	s18, s18, s15
  4fac88:	ee688aa7 	fmuls	s17, s17, s15
  4fac8c:	eaffff79 	b	4faa78 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x50>
  4fac90:	e59f0050 	ldr	r0, [pc, #80]	; 4face8 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x2c0>
  4fac94:	e3a010a6 	mov	r1, #166	; 0xa6
  4fac98:	e59f204c 	ldr	r2, [pc, #76]	; 4facec <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x2c4>
  4fac9c:	e59f304c 	ldr	r3, [pc, #76]	; 4facf0 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x2c8>
  4faca0:	e08f0000 	add	r0, pc, r0
  4faca4:	e08f2002 	add	r2, pc, r2
  4faca8:	e08f3003 	add	r3, pc, r3
  4facac:	ebf9d9b3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4facb0:	e5940024 	ldr	r0, [r4, #36]
  4facb4:	eaffff7c 	b	4faaac <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x84>
  4facb8:	e59f0034 	ldr	r0, [pc, #52]	; 4facf4 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x2cc>
  4facbc:	e3a010a6 	mov	r1, #166	; 0xa6
  4facc0:	e59f2030 	ldr	r2, [pc, #48]	; 4facf8 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x2d0>
  4facc4:	e59f3030 	ldr	r3, [pc, #48]	; 4facfc <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x2d4>
  4facc8:	e08f0000 	add	r0, pc, r0
  4faccc:	e08f2002 	add	r2, pc, r2
  4facd0:	e08f3003 	add	r3, pc, r3
  4facd4:	ebf9d9a9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4facd8:	e5943024 	ldr	r3, [r4, #36]
  4facdc:	eaffffd0 	b	4fac24 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x1fc>
  4face0:	42c80000 	.word	0x42c80000
  4face4:	00000000 	.word	0x00000000
  4face8:	0082f0f4 	.word	0x0082f0f4
  4facec:	00849ddc 	.word	0x00849ddc
  4facf0:	0082f128 	.word	0x0082f128
  4facf4:	0082f0cc 	.word	0x0082f0cc
  4facf8:	00849db4 	.word	0x00849db4
  4facfc:	0082f100 	.word	0x0082f100

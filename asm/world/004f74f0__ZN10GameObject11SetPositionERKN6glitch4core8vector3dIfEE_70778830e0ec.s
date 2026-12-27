/* _ZN10GameObject11SetPositionERKN6glitch4core8vector3dIfEE
 * GameObject::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8198
 * Address: 0x004f74f0  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 8198
 * Status: analysis listing
 */

004f74f0 <_ZN10GameObject11SetPositionERKN6glitch4core8vector3dIfEE>:
  4f74f0:	e92d4030 	push	{r4, r5, lr}
  4f74f4:	ed2d8b02 	vstmdb	sp!, {d8}
  4f74f8:	e1a04000 	mov	r4, r0
  4f74fc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4f7500:	e1a05001 	mov	r5, r1
  4f7504:	ebfb585f 	bl	3cd688 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>
  4f7508:	e5943024 	ldr	r3, [r4, #36]
  4f750c:	e3530000 	cmp	r3, #0	; 0x0
  4f7510:	0a000006 	beq	4f7530 <_ZN10GameObject11SetPositionERKN6glitch4core8vector3dIfEE+0x40>
  4f7514:	e1a00003 	mov	r0, r3
  4f7518:	e5933000 	ldr	r3, [r3]
  4f751c:	e1a0e00f 	mov	lr, pc
  4f7520:	e593f050 	ldr	pc, [r3, #80]
  4f7524:	e1a01000 	mov	r1, r0
  4f7528:	e2840074 	add	r0, r4, #116	; 0x74
  4f752c:	ebfbb317 	bl	3e4190 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>
  4f7530:	e59400b0 	ldr	r0, [r4, #176]
  4f7534:	e3500000 	cmp	r0, #0	; 0x0
  4f7538:	0a000014 	beq	4f7590 <_ZN10GameObject11SetPositionERKN6glitch4core8vector3dIfEE+0xa0>
  4f753c:	ed957a02 	flds	s14, [r5, #8]
  4f7540:	ed9f8a15 	flds	s16, [pc, #84]
  4f7544:	eddf7a15 	flds	s15, [pc, #84]
  4f7548:	edcd7a02 	fsts	s15, [sp, #8]
  4f754c:	edcd7a01 	fsts	s15, [sp, #4]
  4f7550:	eec77a08 	fdivs	s15, s14, s16
  4f7554:	e28d2004 	add	r2, sp, #4	; 0x4
  4f7558:	ee171a90 	fmrs	r1, s15
  4f755c:	eef77a00 	fconsts	s15, #112
  4f7560:	edcd7a03 	fsts	s15, [sp, #12]
  4f7564:	eb11ca5f 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4f7568:	ed957a00 	flds	s14, [r5]
  4f756c:	edd57a01 	flds	s15, [r5, #4]
  4f7570:	ee877a08 	fdivs	s14, s14, s16
  4f7574:	e59400b0 	ldr	r0, [r4, #176]
  4f7578:	e28d1010 	add	r1, sp, #16	; 0x10
  4f757c:	eec77a88 	fdivs	s15, s15, s16
  4f7580:	ed8d7a04 	fsts	s14, [sp, #16]
  4f7584:	edcd7a05 	fsts	s15, [sp, #20]
  4f7588:	e5902050 	ldr	r2, [r0, #80]
  4f758c:	eb11cab3 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4f7590:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4f7594:	ecbd8b02 	vldmia	sp!, {d8}
  4f7598:	e8bd8030 	pop	{r4, r5, pc}
  4f759c:	42c80000 	.word	0x42c80000
  4f75a0:	00000000 	.word	0x00000000

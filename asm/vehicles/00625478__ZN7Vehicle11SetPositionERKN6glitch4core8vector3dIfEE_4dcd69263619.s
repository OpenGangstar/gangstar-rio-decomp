/* _ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE
 * Vehicle::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30508
 * Address: 0x00625478  Size: 0x184
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 30508
 * Status: analysis listing
 */

00625478 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE>:
  625478:	e92d4070 	push	{r4, r5, r6, lr}
  62547c:	ed2d8b02 	vstmdb	sp!, {d8}
  625480:	e1a04000 	mov	r4, r0
  625484:	e24dd018 	sub	sp, sp, #24	; 0x18
  625488:	e1a05001 	mov	r5, r1
  62548c:	ebf6a07d 	bl	3cd688 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>
  625490:	e5943024 	ldr	r3, [r4, #36]
  625494:	e3530000 	cmp	r3, #0	; 0x0
  625498:	0a000006 	beq	6254b8 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x40>
  62549c:	e1a00003 	mov	r0, r3
  6254a0:	e5933000 	ldr	r3, [r3]
  6254a4:	e1a0e00f 	mov	lr, pc
  6254a8:	e593f050 	ldr	pc, [r3, #80]
  6254ac:	e1a01000 	mov	r1, r0
  6254b0:	e28400a0 	add	r0, r4, #160	; 0xa0
  6254b4:	ebf6fb35 	bl	3e4190 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>
  6254b8:	e5946184 	ldr	r6, [r4, #388]
  6254bc:	e3560000 	cmp	r6, #0	; 0x0
  6254c0:	0a00003a 	beq	6255b0 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x138>
  6254c4:	e594102c 	ldr	r1, [r4, #44]
  6254c8:	e3510000 	cmp	r1, #0	; 0x0
  6254cc:	0a000013 	beq	625520 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0xa8>
  6254d0:	e5913098 	ldr	r3, [r1, #152]
  6254d4:	e3530000 	cmp	r3, #0	; 0x0
  6254d8:	0a000010 	beq	625520 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0xa8>
  6254dc:	e3a02000 	mov	r2, #0	; 0x0
  6254e0:	e3a0cf9a 	mov	ip, #616	; 0x268
  6254e4:	e1a03002 	mov	r3, r2
  6254e8:	eddf7a3d 	flds	s15, [pc, #244]
  6254ec:	ed9f7a3d 	flds	s14, [pc, #244]
  6254f0:	e5911094 	ldr	r1, [r1, #148]
  6254f4:	e2833001 	add	r3, r3, #1	; 0x1
  6254f8:	e022129c 	mla	r2, ip, r2, r1
  6254fc:	ed827a10 	fsts	s14, [r2, #64]
  625500:	edc27a0e 	fsts	s15, [r2, #56]
  625504:	edc27a0f 	fsts	s15, [r2, #60]
  625508:	e594102c 	ldr	r1, [r4, #44]
  62550c:	e1a02003 	mov	r2, r3
  625510:	e5910098 	ldr	r0, [r1, #152]
  625514:	e1530000 	cmp	r3, r0
  625518:	3afffff4 	bcc	6254f0 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x78>
  62551c:	e5946184 	ldr	r6, [r4, #388]
  625520:	e5943024 	ldr	r3, [r4, #36]
  625524:	ed957a02 	flds	s14, [r5, #8]
  625528:	eddf7a2f 	flds	s15, [pc, #188]
  62552c:	ee878a27 	fdivs	s16, s14, s15
  625530:	e3530000 	cmp	r3, #0	; 0x0
  625534:	0a000020 	beq	6255bc <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x144>
  625538:	e1a00003 	mov	r0, r3
  62553c:	e5933000 	ldr	r3, [r3]
  625540:	e1a0e00f 	mov	lr, pc
  625544:	e593f050 	ldr	pc, [r3, #80]
  625548:	ee181a10 	fmrs	r1, s16
  62554c:	e28d2004 	add	r2, sp, #4	; 0x4
  625550:	e1a03000 	mov	r3, r0
  625554:	e1a00006 	mov	r0, r6
  625558:	edd36a08 	flds	s13, [r3, #32]
  62555c:	ed937a09 	flds	s14, [r3, #36]
  625560:	edd37a0a 	flds	s15, [r3, #40]
  625564:	edcd6a01 	fsts	s13, [sp, #4]
  625568:	ed8d7a02 	fsts	s14, [sp, #8]
  62556c:	edcd7a03 	fsts	s15, [sp, #12]
  625570:	eb0d125c 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  625574:	ed957a00 	flds	s14, [r5]
  625578:	edd56a01 	flds	s13, [r5, #4]
  62557c:	eddf7a1a 	flds	s15, [pc, #104]
  625580:	ee877a27 	fdivs	s14, s14, s15
  625584:	e5940184 	ldr	r0, [r4, #388]
  625588:	e28d1010 	add	r1, sp, #16	; 0x10
  62558c:	eec67aa7 	fdivs	s15, s13, s15
  625590:	ed8d7a04 	fsts	s14, [sp, #16]
  625594:	edcd7a05 	fsts	s15, [sp, #20]
  625598:	e5902050 	ldr	r2, [r0, #80]
  62559c:	eb0d12af 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  6255a0:	e1a00004 	mov	r0, r4
  6255a4:	e5943000 	ldr	r3, [r4]
  6255a8:	e1a0e00f 	mov	lr, pc
  6255ac:	e593f144 	ldr	pc, [r3, #324]
  6255b0:	e28dd018 	add	sp, sp, #24	; 0x18
  6255b4:	ecbd8b02 	vldmia	sp!, {d8}
  6255b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6255bc:	e59f002c 	ldr	r0, [pc, #44]	; 6255f0 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x178>
  6255c0:	e3a010a6 	mov	r1, #166	; 0xa6
  6255c4:	e59f2028 	ldr	r2, [pc, #40]	; 6255f4 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x17c>
  6255c8:	e59f3028 	ldr	r3, [pc, #40]	; 6255f8 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x180>
  6255cc:	e08f0000 	add	r0, pc, r0
  6255d0:	e08f2002 	add	r2, pc, r2
  6255d4:	e08f3003 	add	r3, pc, r3
  6255d8:	ebf52f68 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  6255dc:	e5943024 	ldr	r3, [r4, #36]
  6255e0:	eaffffd4 	b	625538 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0xc0>
  6255e4:	00000000 	.word	0x00000000
  6255e8:	497423f0 	.word	0x497423f0
  6255ec:	42c80000 	.word	0x42c80000
  6255f0:	007047c8 	.word	0x007047c8
  6255f4:	00730700 	.word	0x00730700
  6255f8:	007047fc 	.word	0x007047fc

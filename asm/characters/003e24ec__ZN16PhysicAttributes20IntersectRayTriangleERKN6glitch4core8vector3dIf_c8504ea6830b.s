/* _ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_
 * PhysicAttributes::IntersectRayTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, float*, glitch::core::vector3d<float>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24734
 * Address: 0x003e24ec  Size: 0x284
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 24734
 * Status: analysis listing
 */

003e24ec <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_>:
  3e24ec:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3e24f0:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  3e24f4:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  3e24f8:	ed926a02 	flds	s12, [r2, #8]
  3e24fc:	edd13a00 	flds	s7, [r1]
  3e2500:	edd25a00 	flds	s11, [r2]
  3e2504:	e59dc078 	ldr	ip, [sp, #120]
  3e2508:	eddc9a02 	flds	s19, [ip, #8]
  3e250c:	ee799ac6 	fsubs	s19, s19, s12
  3e2510:	ed925a01 	flds	s10, [r2, #4]
  3e2514:	ed9c9a00 	flds	s18, [ip]
  3e2518:	eddc8a01 	flds	s17, [ip, #4]
  3e251c:	ed917a02 	flds	s14, [r1, #8]
  3e2520:	ed933a01 	flds	s6, [r3, #4]
  3e2524:	edd17a01 	flds	s15, [r1, #4]
  3e2528:	ed934a00 	flds	s8, [r3]
  3e252c:	edd34a02 	flds	s9, [r3, #8]
  3e2530:	e1a04001 	mov	r4, r1
  3e2534:	e1a05000 	mov	r5, r0
  3e2538:	e59d6080 	ldr	r6, [sp, #128]
  3e253c:	ee696aa3 	fmuls	s13, s19, s7
  3e2540:	ee399a65 	fsubs	s18, s18, s11
  3e2544:	ee788ac5 	fsubs	s17, s17, s10
  3e2548:	ee596a07 	fmscs	s13, s18, s14
  3e254c:	ee287a87 	fmuls	s14, s17, s14
  3e2550:	ee333a45 	fsubs	s6, s6, s10
  3e2554:	ee197aa7 	fmscs	s14, s19, s15
  3e2558:	ed8d3a10 	fsts	s6, [sp, #64]
  3e255c:	ee697a27 	fmuls	s15, s18, s15
  3e2560:	ee238a26 	fmuls	s16, s6, s13
  3e2564:	ee344a65 	fsubs	s8, s8, s11
  3e2568:	ee587aa3 	fmscs	s15, s17, s7
  3e256c:	ed8d4a0f 	fsts	s8, [sp, #60]
  3e2570:	ee048a07 	fmacs	s16, s8, s14
  3e2574:	ee744ac6 	fsubs	s9, s9, s12
  3e2578:	ee048aa7 	fmacs	s16, s9, s15
  3e257c:	edcd4a11 	fsts	s9, [sp, #68]
  3e2580:	eddf4a78 	flds	s9, [pc, #480]
  3e2584:	eeb48ae4 	fcmpes	s16, s9
  3e2588:	eef1fa10 	fmstat
  3e258c:	ca00002e 	bgt	3e264c <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x160>
  3e2590:	eddf4a75 	flds	s9, [pc, #468]
  3e2594:	eeb48ae4 	fcmpes	s16, s9
  3e2598:	eef1fa10 	fmstat
  3e259c:	4a000003 	bmi	3e25b0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xc4>
  3e25a0:	e3a00000 	mov	r0, #0	; 0x0
  3e25a4:	e28dd04c 	add	sp, sp, #76	; 0x4c
  3e25a8:	ecbd8b06 	vldmia	sp!, {d8-d10}
  3e25ac:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3e25b0:	edd04a01 	flds	s9, [r0, #4]
  3e25b4:	ee345ac5 	fsubs	s10, s9, s10
  3e25b8:	ed904a00 	flds	s8, [r0]
  3e25bc:	edd04a02 	flds	s9, [r0, #8]
  3e25c0:	ee26aa85 	fmuls	s20, s13, s10
  3e25c4:	ed8d5a0a 	fsts	s10, [sp, #40]
  3e25c8:	ee745a65 	fsubs	s11, s8, s11
  3e25cc:	ee07aa25 	fmacs	s20, s14, s11
  3e25d0:	edcd5a09 	fsts	s11, [sp, #36]
  3e25d4:	ee346ac6 	fsubs	s12, s9, s12
  3e25d8:	ee07aa86 	fmacs	s20, s15, s12
  3e25dc:	eeb5aac0 	fcmpezs	s20
  3e25e0:	eef1fa10 	fmstat
  3e25e4:	caffffed 	bgt	3e25a0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xb4>
  3e25e8:	eeb48aca 	fcmpes	s16, s20
  3e25ec:	eef1fa10 	fmstat
  3e25f0:	caffffea 	bgt	3e25a0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xb4>
  3e25f4:	e28d0018 	add	r0, sp, #24	; 0x18
  3e25f8:	e28d1024 	add	r1, sp, #36	; 0x24
  3e25fc:	e28d203c 	add	r2, sp, #60	; 0x3c
  3e2600:	ed8d6a0b 	fsts	s12, [sp, #44]
  3e2604:	eb004853 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3e2608:	ed9d6a07 	flds	s12, [sp, #28]
  3e260c:	edd47a01 	flds	s15, [r4, #4]
  3e2610:	ee667a27 	fmuls	s15, s12, s15
  3e2614:	eddd6a06 	flds	s13, [sp, #24]
  3e2618:	ed945a00 	flds	s10, [r4]
  3e261c:	ed9d7a08 	flds	s14, [sp, #32]
  3e2620:	edd45a02 	flds	s11, [r4, #8]
  3e2624:	ee467a85 	fmacs	s15, s13, s10
  3e2628:	ee477a25 	fmacs	s15, s14, s11
  3e262c:	eef57ac0 	fcmpezs	s15
  3e2630:	eef1fa10 	fmstat
  3e2634:	caffffd9 	bgt	3e25a0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xb4>
  3e2638:	ee7a7a27 	fadds	s15, s20, s15
  3e263c:	eef47ac8 	fcmpes	s15, s16
  3e2640:	eef1fa10 	fmstat
  3e2644:	5a000026 	bpl	3e26e4 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x1f8>
  3e2648:	eaffffd4 	b	3e25a0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xb4>
  3e264c:	edd04a01 	flds	s9, [r0, #4]
  3e2650:	ee345ac5 	fsubs	s10, s9, s10
  3e2654:	ed904a00 	flds	s8, [r0]
  3e2658:	edd04a02 	flds	s9, [r0, #8]
  3e265c:	ee26aa85 	fmuls	s20, s13, s10
  3e2660:	ed8d5a0a 	fsts	s10, [sp, #40]
  3e2664:	ee745a65 	fsubs	s11, s8, s11
  3e2668:	ee07aa25 	fmacs	s20, s14, s11
  3e266c:	edcd5a09 	fsts	s11, [sp, #36]
  3e2670:	ee346ac6 	fsubs	s12, s9, s12
  3e2674:	ee07aa86 	fmacs	s20, s15, s12
  3e2678:	eeb5aac0 	fcmpezs	s20
  3e267c:	eef1fa10 	fmstat
  3e2680:	4affffc6 	bmi	3e25a0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xb4>
  3e2684:	eeb48aca 	fcmpes	s16, s20
  3e2688:	eef1fa10 	fmstat
  3e268c:	4affffc3 	bmi	3e25a0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xb4>
  3e2690:	e28d0030 	add	r0, sp, #48	; 0x30
  3e2694:	e28d1024 	add	r1, sp, #36	; 0x24
  3e2698:	e28d203c 	add	r2, sp, #60	; 0x3c
  3e269c:	ed8d6a0b 	fsts	s12, [sp, #44]
  3e26a0:	eb00482c 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3e26a4:	ed9d6a0d 	flds	s12, [sp, #52]
  3e26a8:	edd47a01 	flds	s15, [r4, #4]
  3e26ac:	ee667a27 	fmuls	s15, s12, s15
  3e26b0:	eddd6a0c 	flds	s13, [sp, #48]
  3e26b4:	ed945a00 	flds	s10, [r4]
  3e26b8:	ed9d7a0e 	flds	s14, [sp, #56]
  3e26bc:	edd45a02 	flds	s11, [r4, #8]
  3e26c0:	ee467a85 	fmacs	s15, s13, s10
  3e26c4:	ee477a25 	fmacs	s15, s14, s11
  3e26c8:	eef57ac0 	fcmpezs	s15
  3e26cc:	eef1fa10 	fmstat
  3e26d0:	4affffb2 	bmi	3e25a0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xb4>
  3e26d4:	ee7a7a27 	fadds	s15, s20, s15
  3e26d8:	eef47ac8 	fcmpes	s15, s16
  3e26dc:	eef1fa10 	fmstat
  3e26e0:	caffffae 	bgt	3e25a0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xb4>
  3e26e4:	ee667a28 	fmuls	s15, s12, s17
  3e26e8:	eeb76a00 	fconsts	s12, #112
  3e26ec:	ee467a89 	fmacs	s15, s13, s18
  3e26f0:	eec66a08 	fdivs	s13, s12, s16
  3e26f4:	ee477a29 	fmacs	s15, s14, s19
  3e26f8:	ee667aa7 	fmuls	s15, s13, s15
  3e26fc:	eef57ac0 	fcmpezs	s15
  3e2700:	eef1fa10 	fmstat
  3e2704:	4affffa5 	bmi	3e25a0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xb4>
  3e2708:	eef47ac6 	fcmpes	s15, s12
  3e270c:	eef1fa10 	fmstat
  3e2710:	caffffa2 	bgt	3e25a0 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xb4>
  3e2714:	e3560000 	cmp	r6, #0	; 0x0
  3e2718:	e59d307c 	ldr	r3, [sp, #124]
  3e271c:	edc37a00 	fsts	s15, [r3]
  3e2720:	0a00000e 	beq	3e2760 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0x274>
  3e2724:	e28d700c 	add	r7, sp, #12	; 0xc
  3e2728:	ee172a90 	fmrs	r2, s15
  3e272c:	e1a01004 	mov	r1, r4
  3e2730:	e1a00007 	mov	r0, r7
  3e2734:	eb004840 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3e2738:	e1a01005 	mov	r1, r5
  3e273c:	e1a02007 	mov	r2, r7
  3e2740:	e1a0000d 	mov	r0, sp
  3e2744:	eb004813 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3e2748:	eddd7a00 	flds	s15, [sp]
  3e274c:	edc67a00 	fsts	s15, [r6]
  3e2750:	eddd7a01 	flds	s15, [sp, #4]
  3e2754:	edc67a01 	fsts	s15, [r6, #4]
  3e2758:	eddd7a02 	flds	s15, [sp, #8]
  3e275c:	edc67a02 	fsts	s15, [r6, #8]
  3e2760:	e3a00001 	mov	r0, #1	; 0x1
  3e2764:	eaffff8e 	b	3e25a4 <_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_+0xb8>
  3e2768:	358637bd 	.word	0x358637bd
  3e276c:	b58637bd 	.word	0xb58637bd

/* _ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE
 * MeshCollision::checkCollision(glitch::core::triangle3d<float> const&, glitch::core::line3d<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3970
 * Address: 0x003cf634  Size: 0x1cc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MeshCollision
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3970
 * Status: analysis listing
 */

003cf634 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE>:
  3cf634:	e92d4070 	push	{r4, r5, r6, lr}
  3cf638:	ed2d8b02 	vstmdb	sp!, {d8}
  3cf63c:	ed907a02 	flds	s14, [r0, #8]
  3cf640:	edd17a00 	flds	s15, [r1]
  3cf644:	eeb47ae7 	fcmpes	s14, s15
  3cf648:	e24dd010 	sub	sp, sp, #16	; 0x10
  3cf64c:	e1a04000 	mov	r4, r0
  3cf650:	e1a05002 	mov	r5, r2
  3cf654:	eef1fa10 	fmstat
  3cf658:	da00000b 	ble	3cf68c <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x58>
  3cf65c:	edd16a03 	flds	s13, [r1, #12]
  3cf660:	eeb47ae6 	fcmpes	s14, s13
  3cf664:	eef1fa10 	fmstat
  3cf668:	da000007 	ble	3cf68c <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x58>
  3cf66c:	edd16a06 	flds	s13, [r1, #24]
  3cf670:	eeb47ae6 	fcmpes	s14, s13
  3cf674:	eef1fa10 	fmstat
  3cf678:	da000003 	ble	3cf68c <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x58>
  3cf67c:	e3a00000 	mov	r0, #0	; 0x0
  3cf680:	e28dd010 	add	sp, sp, #16	; 0x10
  3cf684:	ecbd8b02 	vldmia	sp!, {d8}
  3cf688:	e8bd8070 	pop	{r4, r5, r6, pc}
  3cf68c:	ed947a03 	flds	s14, [r4, #12]
  3cf690:	eef47ac7 	fcmpes	s15, s14
  3cf694:	eef1fa10 	fmstat
  3cf698:	da000007 	ble	3cf6bc <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x88>
  3cf69c:	edd17a03 	flds	s15, [r1, #12]
  3cf6a0:	eeb47ae7 	fcmpes	s14, s15
  3cf6a4:	eef1fa10 	fmstat
  3cf6a8:	5a000003 	bpl	3cf6bc <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x88>
  3cf6ac:	edd17a06 	flds	s15, [r1, #24]
  3cf6b0:	eeb47ae7 	fcmpes	s14, s15
  3cf6b4:	eef1fa10 	fmstat
  3cf6b8:	4affffef 	bmi	3cf67c <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x48>
  3cf6bc:	ed947a04 	flds	s14, [r4, #16]
  3cf6c0:	edd17a01 	flds	s15, [r1, #4]
  3cf6c4:	eeb47ae7 	fcmpes	s14, s15
  3cf6c8:	eef1fa10 	fmstat
  3cf6cc:	da000007 	ble	3cf6f0 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0xbc>
  3cf6d0:	edd16a04 	flds	s13, [r1, #16]
  3cf6d4:	eeb47ae6 	fcmpes	s14, s13
  3cf6d8:	eef1fa10 	fmstat
  3cf6dc:	da000003 	ble	3cf6f0 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0xbc>
  3cf6e0:	edd16a07 	flds	s13, [r1, #28]
  3cf6e4:	eeb47ae6 	fcmpes	s14, s13
  3cf6e8:	eef1fa10 	fmstat
  3cf6ec:	caffffe2 	bgt	3cf67c <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x48>
  3cf6f0:	ed947a05 	flds	s14, [r4, #20]
  3cf6f4:	eef47ac7 	fcmpes	s15, s14
  3cf6f8:	eef1fa10 	fmstat
  3cf6fc:	da000007 	ble	3cf720 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0xec>
  3cf700:	edd17a04 	flds	s15, [r1, #16]
  3cf704:	eeb47ae7 	fcmpes	s14, s15
  3cf708:	eef1fa10 	fmstat
  3cf70c:	5a000003 	bpl	3cf720 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0xec>
  3cf710:	edd17a07 	flds	s15, [r1, #28]
  3cf714:	eeb47ae7 	fcmpes	s14, s15
  3cf718:	eef1fa10 	fmstat
  3cf71c:	4affffd6 	bmi	3cf67c <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x48>
  3cf720:	ed947a06 	flds	s14, [r4, #24]
  3cf724:	edd17a02 	flds	s15, [r1, #8]
  3cf728:	eeb47ae7 	fcmpes	s14, s15
  3cf72c:	eef1fa10 	fmstat
  3cf730:	da000003 	ble	3cf744 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x110>
  3cf734:	edd16a05 	flds	s13, [r1, #20]
  3cf738:	eeb47ae6 	fcmpes	s14, s13
  3cf73c:	eef1fa10 	fmstat
  3cf740:	ca000028 	bgt	3cf7e8 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x1b4>
  3cf744:	ed947a07 	flds	s14, [r4, #28]
  3cf748:	eef47ac7 	fcmpes	s15, s14
  3cf74c:	eef1fa10 	fmstat
  3cf750:	da000007 	ble	3cf774 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x140>
  3cf754:	edd17a05 	flds	s15, [r1, #20]
  3cf758:	eeb47ae7 	fcmpes	s14, s15
  3cf75c:	eef1fa10 	fmstat
  3cf760:	5a000003 	bpl	3cf774 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x140>
  3cf764:	edd17a08 	flds	s15, [r1, #32]
  3cf768:	eeb47ae7 	fcmpes	s14, s15
  3cf76c:	eef1fa10 	fmstat
  3cf770:	4affffc1 	bmi	3cf67c <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x48>
  3cf774:	e28d6004 	add	r6, sp, #4	; 0x4
  3cf778:	e1a00001 	mov	r0, r1
  3cf77c:	e2842024 	add	r2, r4, #36	; 0x24
  3cf780:	e1a01005 	mov	r1, r5
  3cf784:	e1a03006 	mov	r3, r6
  3cf788:	eddf7a1b 	flds	s15, [pc, #108]
  3cf78c:	edcd7a03 	fsts	s15, [sp, #12]
  3cf790:	edcd7a01 	fsts	s15, [sp, #4]
  3cf794:	edcd7a02 	fsts	s15, [sp, #8]
  3cf798:	eb00a01c 	bl	3f7810 <_ZNK6glitch4core10triangle3dIfE23getIntersectionWithLineERKNS0_8vector3dIfEES6_RS4_>
  3cf79c:	e3500000 	cmp	r0, #0	; 0x0
  3cf7a0:	0affffb5 	beq	3cf67c <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x48>
  3cf7a4:	e1a01005 	mov	r1, r5
  3cf7a8:	e1a00006 	mov	r0, r6
  3cf7ac:	eb009587 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  3cf7b0:	e285100c 	add	r1, r5, #12	; 0xc
  3cf7b4:	ee080a10 	fmsr	s16, r0
  3cf7b8:	e1a00006 	mov	r0, r6
  3cf7bc:	eb009583 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  3cf7c0:	edd47a08 	flds	s15, [r4, #32]
  3cf7c4:	eeb48ae7 	fcmpes	s16, s15
  3cf7c8:	eef1fa10 	fmstat
  3cf7cc:	ee070a10 	fmsr	s14, r0
  3cf7d0:	5affffa9 	bpl	3cf67c <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x48>
  3cf7d4:	eeb47ae7 	fcmpes	s14, s15
  3cf7d8:	eef1fa10 	fmstat
  3cf7dc:	53a00000 	movpl	r0, #0	; 0x0
  3cf7e0:	43a00001 	movmi	r0, #1	; 0x1
  3cf7e4:	eaffffa5 	b	3cf680 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x4c>
  3cf7e8:	edd16a08 	flds	s13, [r1, #32]
  3cf7ec:	eeb47ae6 	fcmpes	s14, s13
  3cf7f0:	eef1fa10 	fmstat
  3cf7f4:	caffffa0 	bgt	3cf67c <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x48>
  3cf7f8:	eaffffd1 	b	3cf744 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE+0x110>
  3cf7fc:	00000000 	.word	0x00000000

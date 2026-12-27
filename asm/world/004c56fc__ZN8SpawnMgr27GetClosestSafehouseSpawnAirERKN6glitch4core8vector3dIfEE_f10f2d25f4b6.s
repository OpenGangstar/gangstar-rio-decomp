/* _ZN8SpawnMgr27GetClosestSafehouseSpawnAirERKN6glitch4core8vector3dIfEE
 * SpawnMgr::GetClosestSafehouseSpawnAir(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6505
 * Address: 0x004c56fc  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6505
 * Status: analysis listing
 */

004c56fc <_ZN8SpawnMgr27GetClosestSafehouseSpawnAirERKN6glitch4core8vector3dIfEE>:
  4c56fc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4c5700:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4c5704:	e30e70f4 	movw	r7, #57588	; 0xe0f4
  4c5708:	e30e20f8 	movw	r2, #57592	; 0xe0f8
  4c570c:	e24dd018 	sub	sp, sp, #24	; 0x18
  4c5710:	e7903007 	ldr	r3, [r0, r7]
  4c5714:	e1a06000 	mov	r6, r0
  4c5718:	e7908002 	ldr	r8, [r0, r2]
  4c571c:	e1a05001 	mov	r5, r1
  4c5720:	e0638008 	rsb	r8, r3, r8
  4c5724:	e1b08148 	asrs	r8, r8, #2
  4c5728:	01a0a008 	moveq	sl, r8
  4c572c:	1a000003 	bne	4c5740 <_ZN8SpawnMgr27GetClosestSafehouseSpawnAirERKN6glitch4core8vector3dIfEE+0x44>
  4c5730:	e1a0000a 	mov	r0, sl
  4c5734:	e28dd018 	add	sp, sp, #24	; 0x18
  4c5738:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4c573c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4c5740:	e593a000 	ldr	sl, [r3]
  4c5744:	e28d000c 	add	r0, sp, #12	; 0xc
  4c5748:	e3a04000 	mov	r4, #0	; 0x0
  4c574c:	e1a0900d 	mov	r9, sp
  4c5750:	e1a0100a 	mov	r1, sl
  4c5754:	e59a3000 	ldr	r3, [sl]
  4c5758:	e1a0e00f 	mov	lr, pc
  4c575c:	e593f06c 	ldr	pc, [r3, #108]
  4c5760:	edd57a00 	flds	s15, [r5]
  4c5764:	ed957a01 	flds	s14, [r5, #4]
  4c5768:	ed9d8a03 	flds	s16, [sp, #12]
  4c576c:	eddd8a04 	flds	s17, [sp, #16]
  4c5770:	ee388a67 	fsubs	s16, s16, s15
  4c5774:	ed9d9a05 	flds	s18, [sp, #20]
  4c5778:	edd57a02 	flds	s15, [r5, #8]
  4c577c:	ee788ac7 	fsubs	s17, s17, s14
  4c5780:	ee399a67 	fsubs	s18, s18, s15
  4c5784:	e7963007 	ldr	r3, [r6, r7]
  4c5788:	e1a0000d 	mov	r0, sp
  4c578c:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  4c5790:	e1a01003 	mov	r1, r3
  4c5794:	e5933000 	ldr	r3, [r3]
  4c5798:	e1a0e00f 	mov	lr, pc
  4c579c:	e593f06c 	ldr	pc, [r3, #108]
  4c57a0:	edd57a01 	flds	s15, [r5, #4]
  4c57a4:	ed9d6a01 	flds	s12, [sp, #4]
  4c57a8:	ee366a67 	fsubs	s12, s12, s15
  4c57ac:	ed9d5a00 	flds	s10, [sp]
  4c57b0:	edd55a00 	flds	s11, [r5]
  4c57b4:	edd56a02 	flds	s13, [r5, #8]
  4c57b8:	ee287aa8 	fmuls	s14, s17, s17
  4c57bc:	ee667a06 	fmuls	s15, s12, s12
  4c57c0:	ee755a65 	fsubs	s11, s10, s11
  4c57c4:	ed9d5a02 	flds	s10, [sp, #8]
  4c57c8:	ee087a08 	fmacs	s14, s16, s16
  4c57cc:	ee457aa5 	fmacs	s15, s11, s11
  4c57d0:	ee756a66 	fsubs	s13, s10, s13
  4c57d4:	ee097a09 	fmacs	s14, s18, s18
  4c57d8:	ee467aa6 	fmacs	s15, s13, s13
  4c57dc:	eeb47ae7 	fcmpes	s14, s15
  4c57e0:	eef1fa10 	fmstat
  4c57e4:	c7963007 	ldrgt	r3, [r6, r7]
  4c57e8:	def05a48 	fcpysle	s11, s16
  4c57ec:	c793a104 	ldrgt	sl, [r3, r4, lsl #2]
  4c57f0:	e2844001 	add	r4, r4, #1	; 0x1
  4c57f4:	deb06a68 	fcpysle	s12, s17
  4c57f8:	def06a49 	fcpysle	s13, s18
  4c57fc:	e1540008 	cmp	r4, r8
  4c5800:	eeb08a65 	fcpys	s16, s11
  4c5804:	eef08a46 	fcpys	s17, s12
  4c5808:	eeb09a66 	fcpys	s18, s13
  4c580c:	1affffdc 	bne	4c5784 <_ZN8SpawnMgr27GetClosestSafehouseSpawnAirERKN6glitch4core8vector3dIfEE+0x88>
  4c5810:	eaffffc6 	b	4c5730 <_ZN8SpawnMgr27GetClosestSafehouseSpawnAirERKN6glitch4core8vector3dIfEE+0x34>

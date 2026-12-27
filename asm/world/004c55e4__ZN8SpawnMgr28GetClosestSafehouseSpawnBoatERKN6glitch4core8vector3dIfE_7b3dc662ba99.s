/* _ZN8SpawnMgr28GetClosestSafehouseSpawnBoatERKN6glitch4core8vector3dIfEE
 * SpawnMgr::GetClosestSafehouseSpawnBoat(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28086
 * Address: 0x004c55e4  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28086
 * Status: analysis listing
 */

004c55e4 <_ZN8SpawnMgr28GetClosestSafehouseSpawnBoatERKN6glitch4core8vector3dIfEE>:
  4c55e4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4c55e8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4c55ec:	e30e70e8 	movw	r7, #57576	; 0xe0e8
  4c55f0:	e30e20ec 	movw	r2, #57580	; 0xe0ec
  4c55f4:	e24dd018 	sub	sp, sp, #24	; 0x18
  4c55f8:	e7903007 	ldr	r3, [r0, r7]
  4c55fc:	e1a06000 	mov	r6, r0
  4c5600:	e7908002 	ldr	r8, [r0, r2]
  4c5604:	e1a05001 	mov	r5, r1
  4c5608:	e0638008 	rsb	r8, r3, r8
  4c560c:	e1b08148 	asrs	r8, r8, #2
  4c5610:	01a0a008 	moveq	sl, r8
  4c5614:	1a000003 	bne	4c5628 <_ZN8SpawnMgr28GetClosestSafehouseSpawnBoatERKN6glitch4core8vector3dIfEE+0x44>
  4c5618:	e1a0000a 	mov	r0, sl
  4c561c:	e28dd018 	add	sp, sp, #24	; 0x18
  4c5620:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4c5624:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4c5628:	e593a000 	ldr	sl, [r3]
  4c562c:	e28d000c 	add	r0, sp, #12	; 0xc
  4c5630:	e3a04000 	mov	r4, #0	; 0x0
  4c5634:	e1a0900d 	mov	r9, sp
  4c5638:	e1a0100a 	mov	r1, sl
  4c563c:	e59a3000 	ldr	r3, [sl]
  4c5640:	e1a0e00f 	mov	lr, pc
  4c5644:	e593f06c 	ldr	pc, [r3, #108]
  4c5648:	edd57a00 	flds	s15, [r5]
  4c564c:	ed957a01 	flds	s14, [r5, #4]
  4c5650:	ed9d8a03 	flds	s16, [sp, #12]
  4c5654:	eddd8a04 	flds	s17, [sp, #16]
  4c5658:	ee388a67 	fsubs	s16, s16, s15
  4c565c:	ed9d9a05 	flds	s18, [sp, #20]
  4c5660:	edd57a02 	flds	s15, [r5, #8]
  4c5664:	ee788ac7 	fsubs	s17, s17, s14
  4c5668:	ee399a67 	fsubs	s18, s18, s15
  4c566c:	e7963007 	ldr	r3, [r6, r7]
  4c5670:	e1a0000d 	mov	r0, sp
  4c5674:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  4c5678:	e1a01003 	mov	r1, r3
  4c567c:	e5933000 	ldr	r3, [r3]
  4c5680:	e1a0e00f 	mov	lr, pc
  4c5684:	e593f06c 	ldr	pc, [r3, #108]
  4c5688:	edd57a01 	flds	s15, [r5, #4]
  4c568c:	ed9d6a01 	flds	s12, [sp, #4]
  4c5690:	ee366a67 	fsubs	s12, s12, s15
  4c5694:	ed9d5a00 	flds	s10, [sp]
  4c5698:	edd55a00 	flds	s11, [r5]
  4c569c:	edd56a02 	flds	s13, [r5, #8]
  4c56a0:	ee287aa8 	fmuls	s14, s17, s17
  4c56a4:	ee667a06 	fmuls	s15, s12, s12
  4c56a8:	ee755a65 	fsubs	s11, s10, s11
  4c56ac:	ed9d5a02 	flds	s10, [sp, #8]
  4c56b0:	ee087a08 	fmacs	s14, s16, s16
  4c56b4:	ee457aa5 	fmacs	s15, s11, s11
  4c56b8:	ee756a66 	fsubs	s13, s10, s13
  4c56bc:	ee097a09 	fmacs	s14, s18, s18
  4c56c0:	ee467aa6 	fmacs	s15, s13, s13
  4c56c4:	eeb47ae7 	fcmpes	s14, s15
  4c56c8:	eef1fa10 	fmstat
  4c56cc:	c7963007 	ldrgt	r3, [r6, r7]
  4c56d0:	def05a48 	fcpysle	s11, s16
  4c56d4:	c793a104 	ldrgt	sl, [r3, r4, lsl #2]
  4c56d8:	e2844001 	add	r4, r4, #1	; 0x1
  4c56dc:	deb06a68 	fcpysle	s12, s17
  4c56e0:	def06a49 	fcpysle	s13, s18
  4c56e4:	e1540008 	cmp	r4, r8
  4c56e8:	eeb08a65 	fcpys	s16, s11
  4c56ec:	eef08a46 	fcpys	s17, s12
  4c56f0:	eeb09a66 	fcpys	s18, s13
  4c56f4:	1affffdc 	bne	4c566c <_ZN8SpawnMgr28GetClosestSafehouseSpawnBoatERKN6glitch4core8vector3dIfEE+0x88>
  4c56f8:	eaffffc6 	b	4c5618 <_ZN8SpawnMgr28GetClosestSafehouseSpawnBoatERKN6glitch4core8vector3dIfEE+0x34>

/* _ZN8SpawnMgr27GetClosestSafehouseSpawnCarERKN6glitch4core8vector3dIfEE
 * SpawnMgr::GetClosestSafehouseSpawnCar(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 905
 * Address: 0x004c54cc  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 905
 * Status: analysis listing
 */

004c54cc <_ZN8SpawnMgr27GetClosestSafehouseSpawnCarERKN6glitch4core8vector3dIfEE>:
  4c54cc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4c54d0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4c54d4:	e30e70dc 	movw	r7, #57564	; 0xe0dc
  4c54d8:	e30e20e0 	movw	r2, #57568	; 0xe0e0
  4c54dc:	e24dd018 	sub	sp, sp, #24	; 0x18
  4c54e0:	e7903007 	ldr	r3, [r0, r7]
  4c54e4:	e1a06000 	mov	r6, r0
  4c54e8:	e7908002 	ldr	r8, [r0, r2]
  4c54ec:	e1a05001 	mov	r5, r1
  4c54f0:	e0638008 	rsb	r8, r3, r8
  4c54f4:	e1b08148 	asrs	r8, r8, #2
  4c54f8:	01a0a008 	moveq	sl, r8
  4c54fc:	1a000003 	bne	4c5510 <_ZN8SpawnMgr27GetClosestSafehouseSpawnCarERKN6glitch4core8vector3dIfEE+0x44>
  4c5500:	e1a0000a 	mov	r0, sl
  4c5504:	e28dd018 	add	sp, sp, #24	; 0x18
  4c5508:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4c550c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4c5510:	e593a000 	ldr	sl, [r3]
  4c5514:	e28d000c 	add	r0, sp, #12	; 0xc
  4c5518:	e3a04000 	mov	r4, #0	; 0x0
  4c551c:	e1a0900d 	mov	r9, sp
  4c5520:	e1a0100a 	mov	r1, sl
  4c5524:	e59a3000 	ldr	r3, [sl]
  4c5528:	e1a0e00f 	mov	lr, pc
  4c552c:	e593f06c 	ldr	pc, [r3, #108]
  4c5530:	edd57a00 	flds	s15, [r5]
  4c5534:	ed957a01 	flds	s14, [r5, #4]
  4c5538:	ed9d8a03 	flds	s16, [sp, #12]
  4c553c:	eddd8a04 	flds	s17, [sp, #16]
  4c5540:	ee388a67 	fsubs	s16, s16, s15
  4c5544:	ed9d9a05 	flds	s18, [sp, #20]
  4c5548:	edd57a02 	flds	s15, [r5, #8]
  4c554c:	ee788ac7 	fsubs	s17, s17, s14
  4c5550:	ee399a67 	fsubs	s18, s18, s15
  4c5554:	e7963007 	ldr	r3, [r6, r7]
  4c5558:	e1a0000d 	mov	r0, sp
  4c555c:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  4c5560:	e1a01003 	mov	r1, r3
  4c5564:	e5933000 	ldr	r3, [r3]
  4c5568:	e1a0e00f 	mov	lr, pc
  4c556c:	e593f06c 	ldr	pc, [r3, #108]
  4c5570:	edd57a01 	flds	s15, [r5, #4]
  4c5574:	ed9d6a01 	flds	s12, [sp, #4]
  4c5578:	ee366a67 	fsubs	s12, s12, s15
  4c557c:	ed9d5a00 	flds	s10, [sp]
  4c5580:	edd55a00 	flds	s11, [r5]
  4c5584:	edd56a02 	flds	s13, [r5, #8]
  4c5588:	ee287aa8 	fmuls	s14, s17, s17
  4c558c:	ee667a06 	fmuls	s15, s12, s12
  4c5590:	ee755a65 	fsubs	s11, s10, s11
  4c5594:	ed9d5a02 	flds	s10, [sp, #8]
  4c5598:	ee087a08 	fmacs	s14, s16, s16
  4c559c:	ee457aa5 	fmacs	s15, s11, s11
  4c55a0:	ee756a66 	fsubs	s13, s10, s13
  4c55a4:	ee097a09 	fmacs	s14, s18, s18
  4c55a8:	ee467aa6 	fmacs	s15, s13, s13
  4c55ac:	eeb47ae7 	fcmpes	s14, s15
  4c55b0:	eef1fa10 	fmstat
  4c55b4:	c7963007 	ldrgt	r3, [r6, r7]
  4c55b8:	def05a48 	fcpysle	s11, s16
  4c55bc:	c793a104 	ldrgt	sl, [r3, r4, lsl #2]
  4c55c0:	e2844001 	add	r4, r4, #1	; 0x1
  4c55c4:	deb06a68 	fcpysle	s12, s17
  4c55c8:	def06a49 	fcpysle	s13, s18
  4c55cc:	e1540008 	cmp	r4, r8
  4c55d0:	eeb08a65 	fcpys	s16, s11
  4c55d4:	eef08a46 	fcpys	s17, s12
  4c55d8:	eeb09a66 	fcpys	s18, s13
  4c55dc:	1affffdc 	bne	4c5554 <_ZN8SpawnMgr27GetClosestSafehouseSpawnCarERKN6glitch4core8vector3dIfEE+0x88>
  4c55e0:	eaffffc6 	b	4c5500 <_ZN8SpawnMgr27GetClosestSafehouseSpawnCarERKN6glitch4core8vector3dIfEE+0x34>

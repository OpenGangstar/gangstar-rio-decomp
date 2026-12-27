/* _ZN12ParentMarker11SetPositionERKN6glitch4core8vector3dIfEE
 * ParentMarker::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26148
 * Address: 0x004ac7b8  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 26148
 * Status: analysis listing
 */

004ac7b8 <_ZN12ParentMarker11SetPositionERKN6glitch4core8vector3dIfEE>:
  4ac7b8:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4ac7bc:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4ac7c0:	e1a06000 	mov	r6, r0
  4ac7c4:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4ac7c8:	e1a04001 	mov	r4, r1
  4ac7cc:	e5963000 	ldr	r3, [r6]
  4ac7d0:	e28d001c 	add	r0, sp, #28	; 0x1c
  4ac7d4:	e1a01006 	mov	r1, r6
  4ac7d8:	e1a0e00f 	mov	lr, pc
  4ac7dc:	e593f06c 	ldr	pc, [r3, #108]
  4ac7e0:	e1a01004 	mov	r1, r4
  4ac7e4:	e1a00006 	mov	r0, r6
  4ac7e8:	eddd7a07 	flds	s15, [sp, #28]
  4ac7ec:	ed948a00 	flds	s16, [r4]
  4ac7f0:	edd48a01 	flds	s17, [r4, #4]
  4ac7f4:	ed949a02 	flds	s18, [r4, #8]
  4ac7f8:	ee388a67 	fsubs	s16, s16, s15
  4ac7fc:	eddd7a08 	flds	s15, [sp, #32]
  4ac800:	ee788ae7 	fsubs	s17, s17, s15
  4ac804:	eddd7a09 	flds	s15, [sp, #36]
  4ac808:	ee399a67 	fsubs	s18, s18, s15
  4ac80c:	eb007032 	bl	4c88dc <_ZN14Transformation11SetPositionERKN6glitch4core8vector3dIfEE>
  4ac810:	e5963098 	ldr	r3, [r6, #152]
  4ac814:	e3530000 	cmp	r3, #0	; 0x0
  4ac818:	da00001a 	ble	4ac888 <_ZN12ParentMarker11SetPositionERKN6glitch4core8vector3dIfEE+0xd0>
  4ac81c:	e3a04000 	mov	r4, #0	; 0x0
  4ac820:	e28da010 	add	sl, sp, #16	; 0x10
  4ac824:	e28d8004 	add	r8, sp, #4	; 0x4
  4ac828:	e5963094 	ldr	r3, [r6, #148]
  4ac82c:	e1a0000a 	mov	r0, sl
  4ac830:	e7935284 	ldr	r5, [r3, r4, lsl #5]
  4ac834:	e2844001 	add	r4, r4, #1	; 0x1
  4ac838:	e1a01005 	mov	r1, r5
  4ac83c:	e5953000 	ldr	r3, [r5]
  4ac840:	e593707c 	ldr	r7, [r3, #124]
  4ac844:	e1a0e00f 	mov	lr, pc
  4ac848:	e593f06c 	ldr	pc, [r3, #108]
  4ac84c:	eddd7a04 	flds	s15, [sp, #16]
  4ac850:	ee787a27 	fadds	s15, s16, s15
  4ac854:	ed9d7a05 	flds	s14, [sp, #20]
  4ac858:	e1a00005 	mov	r0, r5
  4ac85c:	e1a01008 	mov	r1, r8
  4ac860:	ee387a87 	fadds	s14, s17, s14
  4ac864:	edcd7a01 	fsts	s15, [sp, #4]
  4ac868:	eddd7a06 	flds	s15, [sp, #24]
  4ac86c:	ee797a27 	fadds	s15, s18, s15
  4ac870:	ed8d7a02 	fsts	s14, [sp, #8]
  4ac874:	edcd7a03 	fsts	s15, [sp, #12]
  4ac878:	e12fff37 	blx	r7
  4ac87c:	e5963098 	ldr	r3, [r6, #152]
  4ac880:	e1530004 	cmp	r3, r4
  4ac884:	caffffe7 	bgt	4ac828 <_ZN12ParentMarker11SetPositionERKN6glitch4core8vector3dIfEE+0x70>
  4ac888:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4ac88c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4ac890:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}

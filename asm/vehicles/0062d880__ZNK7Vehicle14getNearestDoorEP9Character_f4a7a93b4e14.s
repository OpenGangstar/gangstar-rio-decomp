/* _ZNK7Vehicle14getNearestDoorEP9Character
 * Vehicle::getNearestDoor(Character*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28203
 * Address: 0x0062d880  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 28203
 * Status: analysis listing
 */

0062d880 <_ZNK7Vehicle14getNearestDoorEP9Character>:
  62d880:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  62d884:	ed2d8b02 	vstmdb	sp!, {d8}
  62d888:	e1a06000 	mov	r6, r0
  62d88c:	eddf8a3c 	flds	s17, [pc, #240]
  62d890:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  62d894:	e5913000 	ldr	r3, [r1]
  62d898:	e28d000c 	add	r0, sp, #12	; 0xc
  62d89c:	e1a07001 	mov	r7, r1
  62d8a0:	e1a0e00f 	mov	lr, pc
  62d8a4:	e593f06c 	ldr	pc, [r3, #108]
  62d8a8:	e59627d4 	ldr	r2, [r6, #2004]
  62d8ac:	edcd8a05 	fsts	s17, [sp, #20]
  62d8b0:	e3520000 	cmp	r2, #0	; 0x0
  62d8b4:	d3e0a000 	mvnle	sl, #0	; 0x0
  62d8b8:	da000015 	ble	62d914 <_ZNK7Vehicle14getNearestDoorEP9Character+0x94>
  62d8bc:	eeb08a68 	fcpys	s16, s17
  62d8c0:	e3a04000 	mov	r4, #0	; 0x0
  62d8c4:	e3e0a000 	mvn	sl, #0	; 0x0
  62d8c8:	e1a05004 	mov	r5, r4
  62d8cc:	e1a0800d 	mov	r8, sp
  62d8d0:	e59637e8 	ldr	r3, [r6, #2024]
  62d8d4:	e1a00007 	mov	r0, r7
  62d8d8:	e0833004 	add	r3, r3, r4
  62d8dc:	e593301c 	ldr	r3, [r3, #28]
  62d8e0:	e3530000 	cmp	r3, #0	; 0x0
  62d8e4:	0a000006 	beq	62d904 <_ZNK7Vehicle14getNearestDoorEP9Character+0x84>
  62d8e8:	ebfcf505 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  62d8ec:	e3500000 	cmp	r0, #0	; 0x0
  62d8f0:	e1a0000d 	mov	r0, sp
  62d8f4:	0a00000a 	beq	62d924 <_ZNK7Vehicle14getNearestDoorEP9Character+0xa4>
  62d8f8:	e3550001 	cmp	r5, #1	; 0x1
  62d8fc:	9a000008 	bls	62d924 <_ZNK7Vehicle14getNearestDoorEP9Character+0xa4>
  62d900:	e59627d4 	ldr	r2, [r6, #2004]
  62d904:	e2855001 	add	r5, r5, #1	; 0x1
  62d908:	e284402c 	add	r4, r4, #44	; 0x2c
  62d90c:	e1550002 	cmp	r5, r2
  62d910:	baffffee 	blt	62d8d0 <_ZNK7Vehicle14getNearestDoorEP9Character+0x50>
  62d914:	e1a0000a 	mov	r0, sl
  62d918:	e28dd01c 	add	sp, sp, #28	; 0x1c
  62d91c:	ecbd8b02 	vldmia	sp!, {d8}
  62d920:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  62d924:	e59637e8 	ldr	r3, [r6, #2024]
  62d928:	e0833004 	add	r3, r3, r4
  62d92c:	e593101c 	ldr	r1, [r3, #28]
  62d930:	eb01abea 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  62d934:	ed9d7a01 	flds	s14, [sp, #4]
  62d938:	eddd7a04 	flds	s15, [sp, #16]
  62d93c:	ee777a67 	fsubs	s15, s14, s15
  62d940:	eddd6a00 	flds	s13, [sp]
  62d944:	ed9d7a03 	flds	s14, [sp, #12]
  62d948:	e37a0001 	cmn	sl, #1	; 0x1
  62d94c:	ee677aa7 	fmuls	s15, s15, s15
  62d950:	ee367ac7 	fsubs	s14, s13, s14
  62d954:	ee477a07 	fmacs	s15, s14, s14
  62d958:	ed9d7a05 	flds	s14, [sp, #20]
  62d95c:	ee387a47 	fsubs	s14, s16, s14
  62d960:	ee477a07 	fmacs	s15, s14, s14
  62d964:	0a000002 	beq	62d974 <_ZNK7Vehicle14getNearestDoorEP9Character+0xf4>
  62d968:	eef48ae7 	fcmpes	s17, s15
  62d96c:	eef1fa10 	fmstat
  62d970:	daffffe2 	ble	62d900 <_ZNK7Vehicle14getNearestDoorEP9Character+0x80>
  62d974:	e1a0a005 	mov	sl, r5
  62d978:	e59627d4 	ldr	r2, [r6, #2004]
  62d97c:	eef08a67 	fcpys	s17, s15
  62d980:	eaffffdf 	b	62d904 <_ZNK7Vehicle14getNearestDoorEP9Character+0x84>
  62d984:	00000000 	.word	0x00000000

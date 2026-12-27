/* _ZN11LevelObject17canSeeLevelObjectEPS_RN6glitch4core8vector3dIfEE
 * LevelObject::canSeeLevelObject(LevelObject*, glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8897
 * Address: 0x003cc934  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 8897
 * Status: analysis listing
 */

003cc934 <_ZN11LevelObject17canSeeLevelObjectEPS_RN6glitch4core8vector3dIfEE>:
  3cc934:	e1a03000 	mov	r3, r0
  3cc938:	e92d4010 	push	{r4, lr}
  3cc93c:	e1a04001 	mov	r4, r1
  3cc940:	e24dd018 	sub	sp, sp, #24	; 0x18
  3cc944:	e1a01000 	mov	r1, r0
  3cc948:	e5933000 	ldr	r3, [r3]
  3cc94c:	e28d000c 	add	r0, sp, #12	; 0xc
  3cc950:	e1a0e00f 	mov	lr, pc
  3cc954:	e593f06c 	ldr	pc, [r3, #108]
  3cc958:	e1a0000d 	mov	r0, sp
  3cc95c:	e1a01004 	mov	r1, r4
  3cc960:	e5943000 	ldr	r3, [r4]
  3cc964:	e1a0e00f 	mov	lr, pc
  3cc968:	e593f06c 	ldr	pc, [r3, #108]
  3cc96c:	ed9d7a04 	flds	s14, [sp, #16]
  3cc970:	eddd7a01 	flds	s15, [sp, #4]
  3cc974:	ee777a67 	fsubs	s15, s14, s15
  3cc978:	eddd6a03 	flds	s13, [sp, #12]
  3cc97c:	ed9d7a00 	flds	s14, [sp]
  3cc980:	ee677aa7 	fmuls	s15, s15, s15
  3cc984:	ee367ac7 	fsubs	s14, s13, s14
  3cc988:	eddd6a05 	flds	s13, [sp, #20]
  3cc98c:	ee477a07 	fmacs	s15, s14, s14
  3cc990:	ed9d7a02 	flds	s14, [sp, #8]
  3cc994:	ee367ac7 	fsubs	s14, s13, s14
  3cc998:	ee477a07 	fmacs	s15, s14, s14
  3cc99c:	ed9f7a05 	flds	s14, [pc, #20]
  3cc9a0:	eef47ac7 	fcmpes	s15, s14
  3cc9a4:	eef1fa10 	fmstat
  3cc9a8:	53a00000 	movpl	r0, #0	; 0x0
  3cc9ac:	43a00001 	movmi	r0, #1	; 0x1
  3cc9b0:	e28dd018 	add	sp, sp, #24	; 0x18
  3cc9b4:	e8bd8010 	pop	{r4, pc}
  3cc9b8:	4bbebc20 	.word	0x4bbebc20

/* _ZN7Vehicle5debugEPN6glitch5video12IVideoDriverE
 * Vehicle::debug(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20072
 * Address: 0x006288f4  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 20072
 * Status: analysis listing
 */

006288f4 <_ZN7Vehicle5debugEPN6glitch5video12IVideoDriverE>:
  6288f4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  6288f8:	ed2d8b02 	vstmdb	sp!, {d8}
  6288fc:	e1a04000 	mov	r4, r0
  628900:	ed9f8a47 	flds	s16, [pc, #284]
  628904:	e24dd060 	sub	sp, sp, #96	; 0x60
  628908:	ee182a10 	fmrs	r2, s16
  62890c:	e1a0100d 	mov	r1, sp
  628910:	eddf7a44 	flds	s15, [pc, #272]
  628914:	edcd7a0b 	fsts	s15, [sp, #44]
  628918:	edcd7a00 	fsts	s15, [sp]
  62891c:	edcd7a01 	fsts	s15, [sp, #4]
  628920:	edcd7a02 	fsts	s15, [sp, #8]
  628924:	edcd7a03 	fsts	s15, [sp, #12]
  628928:	edcd7a04 	fsts	s15, [sp, #16]
  62892c:	edcd7a05 	fsts	s15, [sp, #20]
  628930:	edcd7a06 	fsts	s15, [sp, #24]
  628934:	edcd7a07 	fsts	s15, [sp, #28]
  628938:	edcd7a08 	fsts	s15, [sp, #32]
  62893c:	edcd7a09 	fsts	s15, [sp, #36]
  628940:	edcd7a0a 	fsts	s15, [sp, #40]
  628944:	ebfffa29 	bl	6271f0 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf>
  628948:	e28d0054 	add	r0, sp, #84	; 0x54
  62894c:	e1a01004 	mov	r1, r4
  628950:	e5943000 	ldr	r3, [r4]
  628954:	e1a0e00f 	mov	lr, pc
  628958:	e593f06c 	ldr	pc, [r3, #108]
  62895c:	eddd7a17 	flds	s15, [sp, #92]
  628960:	ee777a88 	fadds	s15, s15, s16
  628964:	e5943000 	ldr	r3, [r4]
  628968:	e28d0048 	add	r0, sp, #72	; 0x48
  62896c:	e1a01004 	mov	r1, r4
  628970:	e28d800c 	add	r8, sp, #12	; 0xc
  628974:	e28d7018 	add	r7, sp, #24	; 0x18
  628978:	e28d6024 	add	r6, sp, #36	; 0x24
  62897c:	e1a0500d 	mov	r5, sp
  628980:	edcd7a02 	fsts	s15, [sp, #8]
  628984:	e1a0e00f 	mov	lr, pc
  628988:	e593f06c 	ldr	pc, [r3, #108]
  62898c:	eddd7a14 	flds	s15, [sp, #80]
  628990:	ee777a88 	fadds	s15, s15, s16
  628994:	e5943000 	ldr	r3, [r4]
  628998:	e28d003c 	add	r0, sp, #60	; 0x3c
  62899c:	e1a01004 	mov	r1, r4
  6289a0:	edcd7a05 	fsts	s15, [sp, #20]
  6289a4:	e1a0e00f 	mov	lr, pc
  6289a8:	e593f06c 	ldr	pc, [r3, #108]
  6289ac:	eddd7a11 	flds	s15, [sp, #68]
  6289b0:	ee777a88 	fadds	s15, s15, s16
  6289b4:	e5943000 	ldr	r3, [r4]
  6289b8:	e1a01004 	mov	r1, r4
  6289bc:	e28d0030 	add	r0, sp, #48	; 0x30
  6289c0:	edcd7a08 	fsts	s15, [sp, #32]
  6289c4:	e1a0e00f 	mov	lr, pc
  6289c8:	e593f06c 	ldr	pc, [r3, #108]
  6289cc:	eddd7a0e 	flds	s15, [sp, #56]
  6289d0:	ee378a88 	fadds	s16, s15, s16
  6289d4:	e1a0000d 	mov	r0, sp
  6289d8:	e1a01008 	mov	r1, r8
  6289dc:	e3e02000 	mvn	r2, #0	; 0x0
  6289e0:	ed8d8a0b 	fsts	s16, [sp, #44]
  6289e4:	ebf62a86 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  6289e8:	e1a00008 	mov	r0, r8
  6289ec:	e1a01007 	mov	r1, r7
  6289f0:	e3e02000 	mvn	r2, #0	; 0x0
  6289f4:	ebf62a82 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  6289f8:	e1a00007 	mov	r0, r7
  6289fc:	e1a01006 	mov	r1, r6
  628a00:	e3e02000 	mvn	r2, #0	; 0x0
  628a04:	ebf62a7e 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  628a08:	e1a00006 	mov	r0, r6
  628a0c:	e1a0100d 	mov	r1, sp
  628a10:	e3e02000 	mvn	r2, #0	; 0x0
  628a14:	ebf62a7a 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  628a18:	e28dd060 	add	sp, sp, #96	; 0x60
  628a1c:	ecbd8b02 	vldmia	sp!, {d8}
  628a20:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  628a24:	42480000 	.word	0x42480000
  628a28:	00000000 	.word	0x00000000

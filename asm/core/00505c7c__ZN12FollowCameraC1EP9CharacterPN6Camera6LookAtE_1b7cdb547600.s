/* _ZN12FollowCameraC1EP9CharacterPN6Camera6LookAtE
 * FollowCamera::FollowCamera(Character*, Camera::LookAt*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22532
 * Address: 0x00505c7c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 22532
 * Status: analysis listing
 */

00505c7c <_ZN12FollowCameraC1EP9CharacterPN6Camera6LookAtE>:
  505c7c:	e92d4070 	push	{r4, r5, r6, lr}
  505c80:	e1a06001 	mov	r6, r1
  505c84:	e59f5058 	ldr	r5, [pc, #88]	; 505ce4 <_ZN12FollowCameraC1EP9CharacterPN6Camera6LookAtE+0x68>
  505c88:	e1a01002 	mov	r1, r2
  505c8c:	e1a04000 	mov	r4, r0
  505c90:	ebffec3a 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  505c94:	e59f004c 	ldr	r0, [pc, #76]	; 505ce8 <_ZN12FollowCameraC1EP9CharacterPN6Camera6LookAtE+0x6c>
  505c98:	e08f5005 	add	r5, pc, r5
  505c9c:	e3a03000 	mov	r3, #0	; 0x0
  505ca0:	eddf7a0e 	flds	s15, [pc, #56]
  505ca4:	e1a01006 	mov	r1, r6
  505ca8:	e5c43050 	strb	r3, [r4, #80]
  505cac:	e7950000 	ldr	r0, [r5, r0]
  505cb0:	e1a02003 	mov	r2, r3
  505cb4:	e5843064 	str	r3, [r4, #100]
  505cb8:	edc47a17 	fsts	s15, [r4, #92]
  505cbc:	e2800008 	add	r0, r0, #8	; 0x8
  505cc0:	edc47a15 	fsts	s15, [r4, #84]
  505cc4:	e5840000 	str	r0, [r4]
  505cc8:	edc47a16 	fsts	s15, [r4, #88]
  505ccc:	e1a00004 	mov	r0, r4
  505cd0:	e5c4306c 	strb	r3, [r4, #108]
  505cd4:	eb00014a 	bl	506204 <_ZN12FollowCamera4initEP11LevelObjecti>
  505cd8:	e1a00004 	mov	r0, r4
  505cdc:	e8bd8070 	pop	{r4, r5, r6, pc}
  505ce0:	00000000 	.word	0x00000000
  505ce4:	0097f80c 	.word	0x0097f80c
  505ce8:	00001348 	.word	0x00001348

/* _ZN12FollowCameraC2EP9CharacterPN6Camera6LookAtE
 * FollowCamera::FollowCamera(Character*, Camera::LookAt*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8884
 * Address: 0x00505c0c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 8884
 * Status: analysis listing
 */

00505c0c <_ZN12FollowCameraC2EP9CharacterPN6Camera6LookAtE>:
  505c0c:	e92d4070 	push	{r4, r5, r6, lr}
  505c10:	e1a06001 	mov	r6, r1
  505c14:	e59f5058 	ldr	r5, [pc, #88]	; 505c74 <_ZN12FollowCameraC2EP9CharacterPN6Camera6LookAtE+0x68>
  505c18:	e1a01002 	mov	r1, r2
  505c1c:	e1a04000 	mov	r4, r0
  505c20:	ebffec56 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  505c24:	e59f004c 	ldr	r0, [pc, #76]	; 505c78 <_ZN12FollowCameraC2EP9CharacterPN6Camera6LookAtE+0x6c>
  505c28:	e08f5005 	add	r5, pc, r5
  505c2c:	e3a03000 	mov	r3, #0	; 0x0
  505c30:	eddf7a0e 	flds	s15, [pc, #56]
  505c34:	e1a01006 	mov	r1, r6
  505c38:	e5c43050 	strb	r3, [r4, #80]
  505c3c:	e7950000 	ldr	r0, [r5, r0]
  505c40:	e1a02003 	mov	r2, r3
  505c44:	e5843064 	str	r3, [r4, #100]
  505c48:	edc47a17 	fsts	s15, [r4, #92]
  505c4c:	e2800008 	add	r0, r0, #8	; 0x8
  505c50:	edc47a15 	fsts	s15, [r4, #84]
  505c54:	e5840000 	str	r0, [r4]
  505c58:	edc47a16 	fsts	s15, [r4, #88]
  505c5c:	e1a00004 	mov	r0, r4
  505c60:	e5c4306c 	strb	r3, [r4, #108]
  505c64:	eb000166 	bl	506204 <_ZN12FollowCamera4initEP11LevelObjecti>
  505c68:	e1a00004 	mov	r0, r4
  505c6c:	e8bd8070 	pop	{r4, r5, r6, pc}
  505c70:	00000000 	.word	0x00000000
  505c74:	0097f87c 	.word	0x0097f87c
  505c78:	00001348 	.word	0x00001348

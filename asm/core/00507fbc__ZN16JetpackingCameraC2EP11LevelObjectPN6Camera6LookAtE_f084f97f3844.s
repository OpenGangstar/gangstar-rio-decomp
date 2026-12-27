/* _ZN16JetpackingCameraC2EP11LevelObjectPN6Camera6LookAtE
 * JetpackingCamera::JetpackingCamera(LevelObject*, Camera::LookAt*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30075
 * Address: 0x00507fbc  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackingCamera; source candidate from embedded path
 * Source file candidate: JetpackingCamera.cpp
 * Section: .text
 * Alias symbol indices: 30075
 * Status: analysis listing
 */

00507fbc <_ZN16JetpackingCameraC2EP11LevelObjectPN6Camera6LookAtE>:
  507fbc:	e92d4070 	push	{r4, r5, r6, lr}
  507fc0:	e1a06001 	mov	r6, r1
  507fc4:	e59f505c 	ldr	r5, [pc, #92]	; 508028 <_ZN16JetpackingCameraC2EP11LevelObjectPN6Camera6LookAtE+0x6c>
  507fc8:	e1a01002 	mov	r1, r2
  507fcc:	e1a04000 	mov	r4, r0
  507fd0:	ebffe36a 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  507fd4:	e59f0050 	ldr	r0, [pc, #80]	; 50802c <_ZN16JetpackingCameraC2EP11LevelObjectPN6Camera6LookAtE+0x70>
  507fd8:	e08f5005 	add	r5, pc, r5
  507fdc:	e3a03000 	mov	r3, #0	; 0x0
  507fe0:	eddf7a0f 	flds	s15, [pc, #60]
  507fe4:	e1a01006 	mov	r1, r6
  507fe8:	e5c43050 	strb	r3, [r4, #80]
  507fec:	e7950000 	ldr	r0, [r5, r0]
  507ff0:	e1a02003 	mov	r2, r3
  507ff4:	e5843064 	str	r3, [r4, #100]
  507ff8:	edc47a17 	fsts	s15, [r4, #92]
  507ffc:	e2800008 	add	r0, r0, #8	; 0x8
  508000:	edc47a15 	fsts	s15, [r4, #84]
  508004:	e5840000 	str	r0, [r4]
  508008:	edc47a16 	fsts	s15, [r4, #88]
  50800c:	e1a00004 	mov	r0, r4
  508010:	e5c4306c 	strb	r3, [r4, #108]
  508014:	e5843070 	str	r3, [r4, #112]
  508018:	eb000198 	bl	508680 <_ZN16JetpackingCamera4initEP11LevelObjecti>
  50801c:	e1a00004 	mov	r0, r4
  508020:	e8bd8070 	pop	{r4, r5, r6, pc}
  508024:	00000000 	.word	0x00000000
  508028:	0097d4cc 	.word	0x0097d4cc
  50802c:	00001b0c 	.word	0x00001b0c

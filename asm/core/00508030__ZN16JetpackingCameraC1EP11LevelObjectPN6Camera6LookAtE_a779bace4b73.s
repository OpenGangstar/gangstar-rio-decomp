/* _ZN16JetpackingCameraC1EP11LevelObjectPN6Camera6LookAtE
 * JetpackingCamera::JetpackingCamera(LevelObject*, Camera::LookAt*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5877
 * Address: 0x00508030  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackingCamera; source candidate from embedded path
 * Source file candidate: JetpackingCamera.cpp
 * Section: .text
 * Alias symbol indices: 5877
 * Status: analysis listing
 */

00508030 <_ZN16JetpackingCameraC1EP11LevelObjectPN6Camera6LookAtE>:
  508030:	e92d4070 	push	{r4, r5, r6, lr}
  508034:	e1a06001 	mov	r6, r1
  508038:	e59f505c 	ldr	r5, [pc, #92]	; 50809c <_ZN16JetpackingCameraC1EP11LevelObjectPN6Camera6LookAtE+0x6c>
  50803c:	e1a01002 	mov	r1, r2
  508040:	e1a04000 	mov	r4, r0
  508044:	ebffe34d 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  508048:	e59f0050 	ldr	r0, [pc, #80]	; 5080a0 <_ZN16JetpackingCameraC1EP11LevelObjectPN6Camera6LookAtE+0x70>
  50804c:	e08f5005 	add	r5, pc, r5
  508050:	e3a03000 	mov	r3, #0	; 0x0
  508054:	eddf7a0f 	flds	s15, [pc, #60]
  508058:	e1a01006 	mov	r1, r6
  50805c:	e5c43050 	strb	r3, [r4, #80]
  508060:	e7950000 	ldr	r0, [r5, r0]
  508064:	e1a02003 	mov	r2, r3
  508068:	e5843064 	str	r3, [r4, #100]
  50806c:	edc47a17 	fsts	s15, [r4, #92]
  508070:	e2800008 	add	r0, r0, #8	; 0x8
  508074:	edc47a15 	fsts	s15, [r4, #84]
  508078:	e5840000 	str	r0, [r4]
  50807c:	edc47a16 	fsts	s15, [r4, #88]
  508080:	e1a00004 	mov	r0, r4
  508084:	e5c4306c 	strb	r3, [r4, #108]
  508088:	e5843070 	str	r3, [r4, #112]
  50808c:	eb00017b 	bl	508680 <_ZN16JetpackingCamera4initEP11LevelObjecti>
  508090:	e1a00004 	mov	r0, r4
  508094:	e8bd8070 	pop	{r4, r5, r6, pc}
  508098:	00000000 	.word	0x00000000
  50809c:	0097d458 	.word	0x0097d458
  5080a0:	00001b0c 	.word	0x00001b0c

/* _ZN11DebugCameraC2Ev
 * DebugCamera::DebugCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15040
 * Address: 0x00504434  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15040
 * Status: analysis listing
 */

00504434 <_ZN11DebugCameraC2Ev>:
  504434:	e92d4070 	push	{r4, r5, r6, lr}
  504438:	e3a01000 	mov	r1, #0	; 0x0
  50443c:	e59f607c 	ldr	r6, [pc, #124]	; 5044c0 <_ZN11DebugCameraC2Ev+0x8c>
  504440:	e1a04000 	mov	r4, r0
  504444:	ebfff24d 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  504448:	e59f3074 	ldr	r3, [pc, #116]	; 5044c4 <_ZN11DebugCameraC2Ev+0x90>
  50444c:	e08f6006 	add	r6, pc, r6
  504450:	e3a05000 	mov	r5, #0	; 0x0
  504454:	e1a00004 	mov	r0, r4
  504458:	e584505c 	str	r5, [r4, #92]
  50445c:	e7963003 	ldr	r3, [r6, r3]
  504460:	eddf7a13 	flds	s15, [pc, #76]
  504464:	e5845060 	str	r5, [r4, #96]
  504468:	edc47a1b 	fsts	s15, [r4, #108]
  50446c:	e2833008 	add	r3, r3, #8	; 0x8
  504470:	eddf7a10 	flds	s15, [pc, #64]
  504474:	e5845064 	str	r5, [r4, #100]
  504478:	edc47a1c 	fsts	s15, [r4, #112]
  50447c:	e5843000 	str	r3, [r4]
  504480:	e1a01005 	mov	r1, r5
  504484:	e5845068 	str	r5, [r4, #104]
  504488:	e1a02005 	mov	r2, r5
  50448c:	eb000053 	bl	5045e0 <_ZN11DebugCamera4initEP11LevelObjecti>
  504490:	eddf7a09 	flds	s15, [pc, #36]
  504494:	e5c45020 	strb	r5, [r4, #32]
  504498:	e1a00004 	mov	r0, r4
  50449c:	e5845050 	str	r5, [r4, #80]
  5044a0:	edc47a13 	fsts	s15, [r4, #76]
  5044a4:	e5845054 	str	r5, [r4, #84]
  5044a8:	edc47a12 	fsts	s15, [r4, #72]
  5044ac:	e5845058 	str	r5, [r4, #88]
  5044b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5044b4:	42480000 	.word	0x42480000
  5044b8:	3dcccccd 	.word	0x3dcccccd
  5044bc:	00000000 	.word	0x00000000
  5044c0:	00981058 	.word	0x00981058
  5044c4:	00000ce0 	.word	0x00000ce0

/* _ZN11DebugCameraC1Ev
 * DebugCamera::DebugCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35878
 * Address: 0x005044c8  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35878
 * Status: analysis listing
 */

005044c8 <_ZN11DebugCameraC1Ev>:
  5044c8:	e92d4070 	push	{r4, r5, r6, lr}
  5044cc:	e3a01000 	mov	r1, #0	; 0x0
  5044d0:	e59f607c 	ldr	r6, [pc, #124]	; 504554 <_ZN11DebugCameraC1Ev+0x8c>
  5044d4:	e1a04000 	mov	r4, r0
  5044d8:	ebfff228 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  5044dc:	e59f3074 	ldr	r3, [pc, #116]	; 504558 <_ZN11DebugCameraC1Ev+0x90>
  5044e0:	e08f6006 	add	r6, pc, r6
  5044e4:	e3a05000 	mov	r5, #0	; 0x0
  5044e8:	e1a00004 	mov	r0, r4
  5044ec:	e584505c 	str	r5, [r4, #92]
  5044f0:	e7963003 	ldr	r3, [r6, r3]
  5044f4:	eddf7a13 	flds	s15, [pc, #76]
  5044f8:	e5845060 	str	r5, [r4, #96]
  5044fc:	edc47a1b 	fsts	s15, [r4, #108]
  504500:	e2833008 	add	r3, r3, #8	; 0x8
  504504:	eddf7a10 	flds	s15, [pc, #64]
  504508:	e5845064 	str	r5, [r4, #100]
  50450c:	edc47a1c 	fsts	s15, [r4, #112]
  504510:	e5843000 	str	r3, [r4]
  504514:	e1a01005 	mov	r1, r5
  504518:	e5845068 	str	r5, [r4, #104]
  50451c:	e1a02005 	mov	r2, r5
  504520:	eb00002e 	bl	5045e0 <_ZN11DebugCamera4initEP11LevelObjecti>
  504524:	eddf7a09 	flds	s15, [pc, #36]
  504528:	e5c45020 	strb	r5, [r4, #32]
  50452c:	e1a00004 	mov	r0, r4
  504530:	e5845050 	str	r5, [r4, #80]
  504534:	edc47a13 	fsts	s15, [r4, #76]
  504538:	e5845054 	str	r5, [r4, #84]
  50453c:	edc47a12 	fsts	s15, [r4, #72]
  504540:	e5845058 	str	r5, [r4, #88]
  504544:	e8bd8070 	pop	{r4, r5, r6, pc}
  504548:	42480000 	.word	0x42480000
  50454c:	3dcccccd 	.word	0x3dcccccd
  504550:	00000000 	.word	0x00000000
  504554:	00980fc4 	.word	0x00980fc4
  504558:	00000ce0 	.word	0x00000ce0

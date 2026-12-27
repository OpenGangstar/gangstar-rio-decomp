/* _ZN11SceneCameraC1Eb
 * SceneCamera::SceneCamera(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22202
 * Address: 0x00509410  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22202
 * Status: analysis listing
 */

00509410 <_ZN11SceneCameraC1Eb>:
  509410:	e92d4070 	push	{r4, r5, r6, lr}
  509414:	e1a04000 	mov	r4, r0
  509418:	e1a06001 	mov	r6, r1
  50941c:	e3a01000 	mov	r1, #0	; 0x0
  509420:	ebffde56 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  509424:	e59f5078 	ldr	r5, [pc, #120]	; 5094a4 <_ZN11SceneCameraC1Eb+0x94>
  509428:	e1a01006 	mov	r1, r6
  50942c:	e2840048 	add	r0, r4, #72	; 0x48
  509430:	ebfefcd5 	bl	4c878c <_ZN14TransformationC2Eb>
  509434:	e59f306c 	ldr	r3, [pc, #108]	; 5094a8 <_ZN11SceneCameraC1Eb+0x98>
  509438:	e08f5005 	add	r5, pc, r5
  50943c:	e3a01000 	mov	r1, #0	; 0x0
  509440:	eddf7a16 	flds	s15, [pc, #88]
  509444:	e1a00004 	mov	r0, r4
  509448:	e7953003 	ldr	r3, [r5, r3]
  50944c:	edc47a3d 	fsts	s15, [r4, #244]
  509450:	edc47a35 	fsts	s15, [r4, #212]
  509454:	edc47a36 	fsts	s15, [r4, #216]
  509458:	e2832f59 	add	r2, r3, #356	; 0x164
  50945c:	edc47a37 	fsts	s15, [r4, #220]
  509460:	e584204c 	str	r2, [r4, #76]
  509464:	edc47a38 	fsts	s15, [r4, #224]
  509468:	e2832008 	add	r2, r3, #8	; 0x8
  50946c:	edc47a39 	fsts	s15, [r4, #228]
  509470:	e5842000 	str	r2, [r4]
  509474:	e2833058 	add	r3, r3, #88	; 0x58
  509478:	edc47a3a 	fsts	s15, [r4, #232]
  50947c:	e5843048 	str	r3, [r4, #72]
  509480:	edc47a3b 	fsts	s15, [r4, #236]
  509484:	edc47a3c 	fsts	s15, [r4, #240]
  509488:	e1a02001 	mov	r2, r1
  50948c:	eb000006 	bl	5094ac <_ZN11SceneCamera4initEP11LevelObjecti>
  509490:	e3a03001 	mov	r3, #1	; 0x1
  509494:	e1a00004 	mov	r0, r4
  509498:	e5c430d0 	strb	r3, [r4, #208]
  50949c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5094a0:	00000000 	.word	0x00000000
  5094a4:	0097c06c 	.word	0x0097c06c
  5094a8:	0000292c 	.word	0x0000292c

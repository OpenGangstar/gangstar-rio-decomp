/* _ZN11SceneCameraC2Eb
 * SceneCamera::SceneCamera(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24715
 * Address: 0x00509374  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24715
 * Status: analysis listing
 */

00509374 <_ZN11SceneCameraC2Eb>:
  509374:	e92d4070 	push	{r4, r5, r6, lr}
  509378:	e1a04000 	mov	r4, r0
  50937c:	e1a06001 	mov	r6, r1
  509380:	e3a01000 	mov	r1, #0	; 0x0
  509384:	ebffde7d 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  509388:	e59f5078 	ldr	r5, [pc, #120]	; 509408 <_ZN11SceneCameraC2Eb+0x94>
  50938c:	e1a01006 	mov	r1, r6
  509390:	e2840048 	add	r0, r4, #72	; 0x48
  509394:	ebfefcfc 	bl	4c878c <_ZN14TransformationC2Eb>
  509398:	e59f306c 	ldr	r3, [pc, #108]	; 50940c <_ZN11SceneCameraC2Eb+0x98>
  50939c:	e08f5005 	add	r5, pc, r5
  5093a0:	e3a01000 	mov	r1, #0	; 0x0
  5093a4:	eddf7a16 	flds	s15, [pc, #88]
  5093a8:	e1a00004 	mov	r0, r4
  5093ac:	e7953003 	ldr	r3, [r5, r3]
  5093b0:	edc47a3d 	fsts	s15, [r4, #244]
  5093b4:	edc47a35 	fsts	s15, [r4, #212]
  5093b8:	edc47a36 	fsts	s15, [r4, #216]
  5093bc:	e2832f59 	add	r2, r3, #356	; 0x164
  5093c0:	edc47a37 	fsts	s15, [r4, #220]
  5093c4:	e584204c 	str	r2, [r4, #76]
  5093c8:	edc47a38 	fsts	s15, [r4, #224]
  5093cc:	e2832008 	add	r2, r3, #8	; 0x8
  5093d0:	edc47a39 	fsts	s15, [r4, #228]
  5093d4:	e5842000 	str	r2, [r4]
  5093d8:	e2833058 	add	r3, r3, #88	; 0x58
  5093dc:	edc47a3a 	fsts	s15, [r4, #232]
  5093e0:	e5843048 	str	r3, [r4, #72]
  5093e4:	edc47a3b 	fsts	s15, [r4, #236]
  5093e8:	edc47a3c 	fsts	s15, [r4, #240]
  5093ec:	e1a02001 	mov	r2, r1
  5093f0:	eb00002d 	bl	5094ac <_ZN11SceneCamera4initEP11LevelObjecti>
  5093f4:	e3a03001 	mov	r3, #1	; 0x1
  5093f8:	e1a00004 	mov	r0, r4
  5093fc:	e5c430d0 	strb	r3, [r4, #208]
  509400:	e8bd8070 	pop	{r4, r5, r6, pc}
  509404:	00000000 	.word	0x00000000
  509408:	0097c108 	.word	0x0097c108
  50940c:	0000292c 	.word	0x0000292c

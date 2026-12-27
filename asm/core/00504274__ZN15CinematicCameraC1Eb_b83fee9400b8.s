/* _ZN15CinematicCameraC1Eb
 * CinematicCamera::CinematicCamera(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18876
 * Address: 0x00504274  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18876
 * Status: analysis listing
 */

00504274 <_ZN15CinematicCameraC1Eb>:
  504274:	e92d4070 	push	{r4, r5, r6, lr}
  504278:	e1a04000 	mov	r4, r0
  50427c:	e1a06001 	mov	r6, r1
  504280:	e3a01000 	mov	r1, #0	; 0x0
  504284:	ebfff2bd 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  504288:	e59f506c 	ldr	r5, [pc, #108]	; 5042fc <_ZN15CinematicCameraC1Eb+0x88>
  50428c:	e1a01006 	mov	r1, r6
  504290:	e2840048 	add	r0, r4, #72	; 0x48
  504294:	ebff113c 	bl	4c878c <_ZN14TransformationC2Eb>
  504298:	e59f3060 	ldr	r3, [pc, #96]	; 504300 <_ZN15CinematicCameraC1Eb+0x8c>
  50429c:	e08f5005 	add	r5, pc, r5
  5042a0:	eddf7a14 	flds	s15, [pc, #80]
  5042a4:	e1a00004 	mov	r0, r4
  5042a8:	edc47a3f 	fsts	s15, [r4, #252]
  5042ac:	e7953003 	ldr	r3, [r5, r3]
  5042b0:	edc47a34 	fsts	s15, [r4, #208]
  5042b4:	edc47a35 	fsts	s15, [r4, #212]
  5042b8:	edc47a36 	fsts	s15, [r4, #216]
  5042bc:	e2832f59 	add	r2, r3, #356	; 0x164
  5042c0:	edc47a37 	fsts	s15, [r4, #220]
  5042c4:	e584204c 	str	r2, [r4, #76]
  5042c8:	edc47a38 	fsts	s15, [r4, #224]
  5042cc:	e2832008 	add	r2, r3, #8	; 0x8
  5042d0:	edc47a39 	fsts	s15, [r4, #228]
  5042d4:	e2833058 	add	r3, r3, #88	; 0x58
  5042d8:	edc47a3a 	fsts	s15, [r4, #232]
  5042dc:	edc47a3b 	fsts	s15, [r4, #236]
  5042e0:	edc47a3c 	fsts	s15, [r4, #240]
  5042e4:	edc47a3d 	fsts	s15, [r4, #244]
  5042e8:	edc47a3e 	fsts	s15, [r4, #248]
  5042ec:	e5842000 	str	r2, [r4]
  5042f0:	e5843048 	str	r3, [r4, #72]
  5042f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5042f8:	00000000 	.word	0x00000000
  5042fc:	00981208 	.word	0x00981208
  504300:	00002a78 	.word	0x00002a78

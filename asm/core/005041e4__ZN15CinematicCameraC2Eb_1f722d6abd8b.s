/* _ZN15CinematicCameraC2Eb
 * CinematicCamera::CinematicCamera(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16340
 * Address: 0x005041e4  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16340
 * Status: analysis listing
 */

005041e4 <_ZN15CinematicCameraC2Eb>:
  5041e4:	e92d4070 	push	{r4, r5, r6, lr}
  5041e8:	e1a04000 	mov	r4, r0
  5041ec:	e1a06001 	mov	r6, r1
  5041f0:	e3a01000 	mov	r1, #0	; 0x0
  5041f4:	ebfff2e1 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  5041f8:	e59f506c 	ldr	r5, [pc, #108]	; 50426c <_ZN15CinematicCameraC2Eb+0x88>
  5041fc:	e1a01006 	mov	r1, r6
  504200:	e2840048 	add	r0, r4, #72	; 0x48
  504204:	ebff1160 	bl	4c878c <_ZN14TransformationC2Eb>
  504208:	e59f3060 	ldr	r3, [pc, #96]	; 504270 <_ZN15CinematicCameraC2Eb+0x8c>
  50420c:	e08f5005 	add	r5, pc, r5
  504210:	eddf7a14 	flds	s15, [pc, #80]
  504214:	e1a00004 	mov	r0, r4
  504218:	edc47a3f 	fsts	s15, [r4, #252]
  50421c:	e7953003 	ldr	r3, [r5, r3]
  504220:	edc47a34 	fsts	s15, [r4, #208]
  504224:	edc47a35 	fsts	s15, [r4, #212]
  504228:	edc47a36 	fsts	s15, [r4, #216]
  50422c:	e2832f59 	add	r2, r3, #356	; 0x164
  504230:	edc47a37 	fsts	s15, [r4, #220]
  504234:	e584204c 	str	r2, [r4, #76]
  504238:	edc47a38 	fsts	s15, [r4, #224]
  50423c:	e2832008 	add	r2, r3, #8	; 0x8
  504240:	edc47a39 	fsts	s15, [r4, #228]
  504244:	e2833058 	add	r3, r3, #88	; 0x58
  504248:	edc47a3a 	fsts	s15, [r4, #232]
  50424c:	edc47a3b 	fsts	s15, [r4, #236]
  504250:	edc47a3c 	fsts	s15, [r4, #240]
  504254:	edc47a3d 	fsts	s15, [r4, #244]
  504258:	edc47a3e 	fsts	s15, [r4, #248]
  50425c:	e5842000 	str	r2, [r4]
  504260:	e5843048 	str	r3, [r4, #72]
  504264:	e8bd8070 	pop	{r4, r5, r6, pc}
  504268:	00000000 	.word	0x00000000
  50426c:	00981298 	.word	0x00981298
  504270:	00002a78 	.word	0x00002a78

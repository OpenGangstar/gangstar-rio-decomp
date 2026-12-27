/* _ZN9FPSCamera4exitEv
 * FPSCamera::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13849
 * Address: 0x00507268  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13849
 * Status: analysis listing
 */

00507268 <_ZN9FPSCamera4exitEv>:
  507268:	e92d4070 	push	{r4, r5, r6, lr}
  50726c:	eddf7a19 	flds	s15, [pc, #100]
  507270:	e3006000 	movw	r6, #0	; 0x0
  507274:	edc07a1a 	fsts	s15, [r0, #104]
  507278:	e3a05000 	mov	r5, #0	; 0x0
  50727c:	e1a04000 	mov	r4, r0
  507280:	e3446248 	movt	r6, #16968	; 0x4248
  507284:	edc07a19 	fsts	s15, [r0, #100]
  507288:	e5806074 	str	r6, [r0, #116]
  50728c:	eddf7a12 	flds	s15, [pc, #72]
  507290:	e5805050 	str	r5, [r0, #80]
  507294:	edc07a1e 	fsts	s15, [r0, #120]
  507298:	e580505c 	str	r5, [r0, #92]
  50729c:	e5805060 	str	r5, [r0, #96]
  5072a0:	e5805054 	str	r5, [r0, #84]
  5072a4:	e5805058 	str	r5, [r0, #88]
  5072a8:	e580504c 	str	r5, [r0, #76]
  5072ac:	ebffe8bc 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5072b0:	e1a01006 	mov	r1, r6
  5072b4:	ebffeb03 	bl	501ec8 <_ZN13CameraManager6setFOVEf>
  5072b8:	e5943004 	ldr	r3, [r4, #4]
  5072bc:	e1a01005 	mov	r1, r5
  5072c0:	e1a00003 	mov	r0, r3
  5072c4:	e5933000 	ldr	r3, [r3]
  5072c8:	e1a0e00f 	mov	lr, pc
  5072cc:	e593f0e0 	ldr	pc, [r3, #224]
  5072d0:	e5c45020 	strb	r5, [r4, #32]
  5072d4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5072d8:	00000000 	.word	0x00000000
  5072dc:	3dcccccd 	.word	0x3dcccccd

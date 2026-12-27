/* _ZN12FlyingCamera8goToSideEb
 * FlyingCamera::goToSide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32815
 * Address: 0x00505408  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32815
 * Status: analysis listing
 */

00505408 <_ZN12FlyingCamera8goToSideEb>:
  505408:	e92d4010 	push	{r4, lr}
  50540c:	e5903004 	ldr	r3, [r0, #4]
  505410:	e24dd030 	sub	sp, sp, #48	; 0x30
  505414:	e1a04000 	mov	r4, r0
  505418:	e3530000 	cmp	r3, #0	; 0x0
  50541c:	0a000032 	beq	5054ec <_ZN12FlyingCamera8goToSideEb+0xe4>
  505420:	e3510000 	cmp	r1, #0	; 0x0
  505424:	1a000032 	bne	5054f4 <_ZN12FlyingCamera8goToSideEb+0xec>
  505428:	e1a01003 	mov	r1, r3
  50542c:	e28d0024 	add	r0, sp, #36	; 0x24
  505430:	e5933000 	ldr	r3, [r3]
  505434:	e1a0e00f 	mov	lr, pc
  505438:	e593f074 	ldr	pc, [r3, #116]
  50543c:	eddd6a09 	flds	s13, [sp, #36]
  505440:	ed9d7a0a 	flds	s14, [sp, #40]
  505444:	eef16a66 	fnegs	s13, s13
  505448:	ed9d6a0b 	flds	s12, [sp, #44]
  50544c:	eeb17a47 	fnegs	s14, s14
  505450:	edcd6a06 	fsts	s13, [sp, #24]
  505454:	eeb16a46 	fnegs	s12, s12
  505458:	ed8d7a07 	fsts	s14, [sp, #28]
  50545c:	ed8d6a08 	fsts	s12, [sp, #32]
  505460:	e5943004 	ldr	r3, [r4, #4]
  505464:	e28d000c 	add	r0, sp, #12	; 0xc
  505468:	e1a01003 	mov	r1, r3
  50546c:	e593269c 	ldr	r2, [r3, #1692]
  505470:	ee072a90 	fmsr	s15, r2
  505474:	eef87ae7 	fsitos	s15, s15
  505478:	ee266a27 	fmuls	s12, s12, s15
  50547c:	ee676aa6 	fmuls	s13, s15, s13
  505480:	ed846a15 	fsts	s12, [r4, #84]
  505484:	ee677a87 	fmuls	s15, s15, s14
  505488:	edc46a13 	fsts	s13, [r4, #76]
  50548c:	edc47a14 	fsts	s15, [r4, #80]
  505490:	e59326a0 	ldr	r2, [r3, #1696]
  505494:	e2622000 	rsb	r2, r2, #0	; 0x0
  505498:	ee072a90 	fmsr	s15, r2
  50549c:	eef87ae7 	fsitos	s15, s15
  5054a0:	edc47a15 	fsts	s15, [r4, #84]
  5054a4:	e5933000 	ldr	r3, [r3]
  5054a8:	e1a0e00f 	mov	lr, pc
  5054ac:	e593f06c 	ldr	pc, [r3, #108]
  5054b0:	edd47a13 	flds	s15, [r4, #76]
  5054b4:	eddd6a03 	flds	s13, [sp, #12]
  5054b8:	ee766ae7 	fsubs	s13, s13, s15
  5054bc:	ed947a14 	flds	s14, [r4, #80]
  5054c0:	edd47a15 	flds	s15, [r4, #84]
  5054c4:	ed9d6a04 	flds	s12, [sp, #16]
  5054c8:	e1a00004 	mov	r0, r4
  5054cc:	e1a0100d 	mov	r1, sp
  5054d0:	ee367a47 	fsubs	s14, s12, s14
  5054d4:	edcd6a00 	fsts	s13, [sp]
  5054d8:	eddd6a05 	flds	s13, [sp, #20]
  5054dc:	ee767ae7 	fsubs	s15, s13, s15
  5054e0:	ed8d7a01 	fsts	s14, [sp, #4]
  5054e4:	edcd7a02 	fsts	s15, [sp, #8]
  5054e8:	ebffeeef 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  5054ec:	e28dd030 	add	sp, sp, #48	; 0x30
  5054f0:	e8bd8010 	pop	{r4, pc}
  5054f4:	e1a01003 	mov	r1, r3
  5054f8:	e28d0018 	add	r0, sp, #24	; 0x18
  5054fc:	e5933000 	ldr	r3, [r3]
  505500:	e1a0e00f 	mov	lr, pc
  505504:	e593f074 	ldr	pc, [r3, #116]
  505508:	eddd6a06 	flds	s13, [sp, #24]
  50550c:	ed9d7a07 	flds	s14, [sp, #28]
  505510:	ed9d6a08 	flds	s12, [sp, #32]
  505514:	eaffffd1 	b	505460 <_ZN12FlyingCamera8goToSideEb+0x58>

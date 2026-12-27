/* _ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b
 * Trail::AddPoint(glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20522
 * Address: 0x004655f4  Size: 0x240
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 20522
 * Status: analysis listing
 */

004655f4 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b>:
  4655f4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4655f8:	e24dd024 	sub	sp, sp, #36	; 0x24
  4655fc:	e1a04000 	mov	r4, r0
  465600:	e1a05001 	mov	r5, r1
  465604:	e28d0018 	add	r0, sp, #24	; 0x18
  465608:	e58d200c 	str	r2, [sp, #12]
  46560c:	e284104c 	add	r1, r4, #76	; 0x4c
  465610:	e3a02005 	mov	r2, #5	; 0x5
  465614:	e58d0010 	str	r0, [sp, #16]
  465618:	e58d3014 	str	r3, [sp, #20]
  46561c:	ebffbcae 	bl	4548dc <_ZN6glitch5video15SMapBufferWriteC1ERKN5boost13intrusive_ptrINS0_7IBufferEEENS0_19E_BUFFER_MAP_ACCESSE>
  465620:	e594b010 	ldr	fp, [r4, #16]
  465624:	edd57a00 	flds	s15, [r5]
  465628:	edc47a0c 	fsts	s15, [r4, #48]
  46562c:	edd57a01 	flds	s15, [r5, #4]
  465630:	e24b2001 	sub	r2, fp, #1	; 0x1
  465634:	edc47a0d 	fsts	s15, [r4, #52]
  465638:	e3520000 	cmp	r2, #0	; 0x0
  46563c:	e59d601c 	ldr	r6, [sp, #28]
  465640:	edd57a02 	flds	s15, [r5, #8]
  465644:	edc47a0e 	fsts	s15, [r4, #56]
  465648:	da00004e 	ble	465788 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x194>
  46564c:	e24b3002 	sub	r3, fp, #2	; 0x2
  465650:	e0827182 	add	r7, r2, r2, lsl #3
  465654:	e1a0828b 	lsl	r8, fp, #5
  465658:	e1a09282 	lsl	r9, r2, #5
  46565c:	e0833183 	add	r3, r3, r3, lsl #3
  465660:	e1a07187 	lsl	r7, r7, #3
  465664:	e048810b 	sub	r8, r8, fp, lsl #2
  465668:	e0499102 	sub	r9, r9, r2, lsl #2
  46566c:	e287a024 	add	sl, r7, #36	; 0x24
  465670:	e2488038 	sub	r8, r8, #56	; 0x38
  465674:	e0863183 	add	r3, r6, r3, lsl #3
  465678:	e58d5004 	str	r5, [sp, #4]
  46567c:	e594e024 	ldr	lr, [r4, #36]
  465680:	e0861007 	add	r1, r6, r7
  465684:	e086200a 	add	r2, r6, sl
  465688:	e24bb001 	sub	fp, fp, #1	; 0x1
  46568c:	e08ec008 	add	ip, lr, r8
  465690:	e08e0009 	add	r0, lr, r9
  465694:	eddc7a00 	flds	s15, [ip]
  465698:	ee175a90 	fmrs	r5, s15
  46569c:	e78e5009 	str	r5, [lr, r9]
  4656a0:	eddc7a01 	flds	s15, [ip, #4]
  4656a4:	edc07a01 	fsts	s15, [r0, #4]
  4656a8:	eddc7a02 	flds	s15, [ip, #8]
  4656ac:	edc07a02 	fsts	s15, [r0, #8]
  4656b0:	eddc7a03 	flds	s15, [ip, #12]
  4656b4:	edc07a03 	fsts	s15, [r0, #12]
  4656b8:	eddc7a04 	flds	s15, [ip, #16]
  4656bc:	edc07a04 	fsts	s15, [r0, #16]
  4656c0:	eddc7a05 	flds	s15, [ip, #20]
  4656c4:	edc07a05 	fsts	s15, [r0, #20]
  4656c8:	e59cc018 	ldr	ip, [ip, #24]
  4656cc:	e35b0001 	cmp	fp, #1	; 0x1
  4656d0:	e248801c 	sub	r8, r8, #28	; 0x1c
  4656d4:	e249901c 	sub	r9, r9, #28	; 0x1c
  4656d8:	e580c018 	str	ip, [r0, #24]
  4656dc:	edd37a00 	flds	s15, [r3]
  4656e0:	ee170a90 	fmrs	r0, s15
  4656e4:	e7860007 	str	r0, [r6, r7]
  4656e8:	edd37a01 	flds	s15, [r3, #4]
  4656ec:	edc17a01 	fsts	s15, [r1, #4]
  4656f0:	edd37a02 	flds	s15, [r3, #8]
  4656f4:	edc17a02 	fsts	s15, [r1, #8]
  4656f8:	edd37a03 	flds	s15, [r3, #12]
  4656fc:	edc17a03 	fsts	s15, [r1, #12]
  465700:	edd37a04 	flds	s15, [r3, #16]
  465704:	edc17a04 	fsts	s15, [r1, #16]
  465708:	edd37a05 	flds	s15, [r3, #20]
  46570c:	edc17a05 	fsts	s15, [r1, #20]
  465710:	e5930018 	ldr	r0, [r3, #24]
  465714:	e2477048 	sub	r7, r7, #72	; 0x48
  465718:	e5810018 	str	r0, [r1, #24]
  46571c:	edd37a07 	flds	s15, [r3, #28]
  465720:	edc17a07 	fsts	s15, [r1, #28]
  465724:	edd37a08 	flds	s15, [r3, #32]
  465728:	edc17a08 	fsts	s15, [r1, #32]
  46572c:	edd37a09 	flds	s15, [r3, #36]
  465730:	ee171a90 	fmrs	r1, s15
  465734:	e786100a 	str	r1, [r6, sl]
  465738:	edd37a0a 	flds	s15, [r3, #40]
  46573c:	edc27a01 	fsts	s15, [r2, #4]
  465740:	edd37a0b 	flds	s15, [r3, #44]
  465744:	edc27a02 	fsts	s15, [r2, #8]
  465748:	edd37a0c 	flds	s15, [r3, #48]
  46574c:	edc27a03 	fsts	s15, [r2, #12]
  465750:	edd37a0d 	flds	s15, [r3, #52]
  465754:	edc27a04 	fsts	s15, [r2, #16]
  465758:	edd37a0e 	flds	s15, [r3, #56]
  46575c:	edc27a05 	fsts	s15, [r2, #20]
  465760:	e593103c 	ldr	r1, [r3, #60]
  465764:	e24aa048 	sub	sl, sl, #72	; 0x48
  465768:	e5821018 	str	r1, [r2, #24]
  46576c:	edd37a10 	flds	s15, [r3, #64]
  465770:	edc27a07 	fsts	s15, [r2, #28]
  465774:	edd37a11 	flds	s15, [r3, #68]
  465778:	e2433048 	sub	r3, r3, #72	; 0x48
  46577c:	edc27a08 	fsts	s15, [r2, #32]
  465780:	1affffbd 	bne	46567c <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x88>
  465784:	e59d5004 	ldr	r5, [sp, #4]
  465788:	e5943024 	ldr	r3, [r4, #36]
  46578c:	e5942004 	ldr	r2, [r4, #4]
  465790:	e5832018 	str	r2, [r3, #24]
  465794:	edd57a00 	flds	s15, [r5]
  465798:	e5943024 	ldr	r3, [r4, #36]
  46579c:	edc37a00 	fsts	s15, [r3]
  4657a0:	edd57a01 	flds	s15, [r5, #4]
  4657a4:	edc37a01 	fsts	s15, [r3, #4]
  4657a8:	edd57a02 	flds	s15, [r5, #8]
  4657ac:	edc37a02 	fsts	s15, [r3, #8]
  4657b0:	e59d200c 	ldr	r2, [sp, #12]
  4657b4:	edd27a00 	flds	s15, [r2]
  4657b8:	e5943024 	ldr	r3, [r4, #36]
  4657bc:	edc37a03 	fsts	s15, [r3, #12]
  4657c0:	edd27a01 	flds	s15, [r2, #4]
  4657c4:	edc37a04 	fsts	s15, [r3, #16]
  4657c8:	edd27a02 	flds	s15, [r2, #8]
  4657cc:	edc37a05 	fsts	s15, [r3, #20]
  4657d0:	e594202c 	ldr	r2, [r4, #44]
  4657d4:	e5943010 	ldr	r3, [r4, #16]
  4657d8:	e2822001 	add	r2, r2, #1	; 0x1
  4657dc:	e584202c 	str	r2, [r4, #44]
  4657e0:	e1520003 	cmp	r2, r3
  4657e4:	d1a03002 	movle	r3, r2
  4657e8:	c584302c 	strgt	r3, [r4, #44]
  4657ec:	e3530002 	cmp	r3, #2	; 0x2
  4657f0:	0a000009 	beq	46581c <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x228>
  4657f4:	e3530001 	cmp	r3, #1	; 0x1
  4657f8:	da000003 	ble	46580c <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x218>
  4657fc:	e1a00004 	mov	r0, r4
  465800:	e59d2014 	ldr	r2, [sp, #20]
  465804:	e3a01000 	mov	r1, #0	; 0x0
  465808:	eb000009 	bl	465834 <_ZN5Trail10BuildPointEib>
  46580c:	e59d0010 	ldr	r0, [sp, #16]
  465810:	ebffbd63 	bl	454da4 <_ZN6glitch5video15SMapBufferWriteD1Ev>
  465814:	e28dd024 	add	sp, sp, #36	; 0x24
  465818:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  46581c:	e1a00004 	mov	r0, r4
  465820:	e3a01001 	mov	r1, #1	; 0x1
  465824:	e59d2014 	ldr	r2, [sp, #20]
  465828:	eb000001 	bl	465834 <_ZN5Trail10BuildPointEib>
  46582c:	e594302c 	ldr	r3, [r4, #44]
  465830:	eaffffef 	b	4657f4 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x200>

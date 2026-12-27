/* _ZNK10GPSManager25_getMapToWorldCoordinatesERKN6glitch4core8vector2dIiEE
 * GPSManager::_getMapToWorldCoordinates(glitch::core::vector2d<int> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16576
 * Address: 0x00431948  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPSManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16576
 * Status: analysis listing
 */

00431948 <_ZNK10GPSManager25_getMapToWorldCoordinatesERKN6glitch4core8vector2dIiEE>:
  431948:	e92d4070 	push	{r4, r5, r6, lr}
  43194c:	ed2d8b02 	vstmdb	sp!, {d8}
  431950:	e5914008 	ldr	r4, [r1, #8]
  431954:	ed947a0c 	flds	s14, [r4, #48]
  431958:	edd47a0d 	flds	s15, [r4, #52]
  43195c:	edd48a0e 	flds	s17, [r4, #56]
  431960:	ed948a0f 	flds	s16, [r4, #60]
  431964:	e1a05000 	mov	r5, r0
  431968:	e5943000 	ldr	r3, [r4]
  43196c:	e1a06002 	mov	r6, r2
  431970:	ee788ac7 	fsubs	s17, s17, s14
  431974:	e3530000 	cmp	r3, #0	; 0x0
  431978:	ee388a67 	fsubs	s16, s16, s15
  43197c:	0a000023 	beq	431a10 <_ZNK10GPSManager25_getMapToWorldCoordinatesERKN6glitch4core8vector2dIiEE+0xc8>
  431980:	e5960000 	ldr	r0, [r6]
  431984:	e5932018 	ldr	r2, [r3, #24]
  431988:	e3500000 	cmp	r0, #0	; 0x0
  43198c:	e5961004 	ldr	r1, [r6, #4]
  431990:	e593301c 	ldr	r3, [r3, #28]
  431994:	bd9f6a27 	fldslt	s12, [pc, #156]
  431998:	ba000002 	blt	4319a8 <_ZNK10GPSManager25_getMapToWorldCoordinatesERKN6glitch4core8vector2dIiEE+0x60>
  43199c:	e1500002 	cmp	r0, r2
  4319a0:	a1a00002 	movge	r0, r2
  4319a4:	ee060a10 	fmsr	s12, r0
  4319a8:	e3510000 	cmp	r1, #0	; 0x0
  4319ac:	bd9f7a21 	fldslt	s14, [pc, #132]
  4319b0:	ba000002 	blt	4319c0 <_ZNK10GPSManager25_getMapToWorldCoordinatesERKN6glitch4core8vector2dIiEE+0x78>
  4319b4:	e1510003 	cmp	r1, r3
  4319b8:	a1a01003 	movge	r1, r3
  4319bc:	ee071a10 	fmsr	s14, r1
  4319c0:	ee052a90 	fmsr	s11, r2
  4319c4:	eeb86ac6 	fsitos	s12, s12
  4319c8:	eddf7a1b 	flds	s15, [pc, #108]
  4319cc:	edc57a02 	fsts	s15, [r5, #8]
  4319d0:	e1a00005 	mov	r0, r5
  4319d4:	eef86ae5 	fsitos	s13, s11
  4319d8:	ee053a90 	fmsr	s11, r3
  4319dc:	eeb87ac7 	fsitos	s14, s14
  4319e0:	eef87ae5 	fsitos	s15, s11
  4319e4:	eec66a26 	fdivs	s13, s12, s13
  4319e8:	ee877a27 	fdivs	s14, s14, s15
  4319ec:	eef67a00 	fconsts	s15, #96
  4319f0:	ee377ac7 	fsubs	s14, s15, s14
  4319f4:	ee767ae7 	fsubs	s15, s13, s15
  4319f8:	ee277a08 	fmuls	s14, s14, s16
  4319fc:	ee677aa8 	fmuls	s15, s15, s17
  431a00:	ed857a01 	fsts	s14, [r5, #4]
  431a04:	edc57a00 	fsts	s15, [r5]
  431a08:	ecbd8b02 	vldmia	sp!, {d8}
  431a0c:	e8bd8070 	pop	{r4, r5, r6, pc}
  431a10:	e59f0028 	ldr	r0, [pc, #40]	; 431a40 <_ZNK10GPSManager25_getMapToWorldCoordinatesERKN6glitch4core8vector2dIiEE+0xf8>
  431a14:	e3a010a6 	mov	r1, #166	; 0xa6
  431a18:	e59f2024 	ldr	r2, [pc, #36]	; 431a44 <_ZNK10GPSManager25_getMapToWorldCoordinatesERKN6glitch4core8vector2dIiEE+0xfc>
  431a1c:	e59f3024 	ldr	r3, [pc, #36]	; 431a48 <_ZNK10GPSManager25_getMapToWorldCoordinatesERKN6glitch4core8vector2dIiEE+0x100>
  431a20:	e08f0000 	add	r0, pc, r0
  431a24:	e08f2002 	add	r2, pc, r2
  431a28:	e08f3003 	add	r3, pc, r3
  431a2c:	ebfcfe53 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  431a30:	e5943000 	ldr	r3, [r4]
  431a34:	eaffffd1 	b	431980 <_ZNK10GPSManager25_getMapToWorldCoordinatesERKN6glitch4core8vector2dIiEE+0x38>
  431a38:	00000000 	.word	0x00000000
  431a3c:	00000000 	.word	0x00000000
  431a40:	008f8374 	.word	0x008f8374
  431a44:	00905680 	.word	0x00905680
  431a48:	008f83a8 	.word	0x008f83a8

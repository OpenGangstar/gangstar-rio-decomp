/* _ZN3GPS18_getMapCoordinatesERKN6glitch4core8vector3dIfEE
 * GPS::_getMapCoordinates(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10985
 * Address: 0x00430654  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 10985
 * Status: analysis listing
 */

00430654 <_ZN3GPS18_getMapCoordinatesERKN6glitch4core8vector3dIfEE>:
  430654:	e92d4070 	push	{r4, r5, r6, lr}
  430658:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  43065c:	e5914004 	ldr	r4, [r1, #4]
  430660:	edd48a0c 	flds	s17, [r4, #48]
  430664:	ed948a0d 	flds	s16, [r4, #52]
  430668:	edd49a0e 	flds	s19, [r4, #56]
  43066c:	ed949a0f 	flds	s18, [r4, #60]
  430670:	e1a05000 	mov	r5, r0
  430674:	e5943000 	ldr	r3, [r4]
  430678:	e1a06002 	mov	r6, r2
  43067c:	ee799ae8 	fsubs	s19, s19, s17
  430680:	e3530000 	cmp	r3, #0	; 0x0
  430684:	ee399a48 	fsubs	s18, s18, s16
  430688:	0a000014 	beq	4306e0 <_ZN3GPS18_getMapCoordinatesERKN6glitch4core8vector3dIfEE+0x8c>
  43068c:	edd67a01 	flds	s15, [r6, #4]
  430690:	ee378ac8 	fsubs	s16, s15, s16
  430694:	edd66a00 	flds	s13, [r6]
  430698:	ed937a06 	flds	s14, [r3, #24]
  43069c:	edd37a07 	flds	s15, [r3, #28]
  4306a0:	ed9f6a18 	flds	s12, [pc, #96]
  4306a4:	ed856a02 	fsts	s12, [r5, #8]
  4306a8:	e1a00005 	mov	r0, r5
  4306ac:	ee768ae8 	fsubs	s17, s13, s17
  4306b0:	eec86a09 	fdivs	s13, s16, s18
  4306b4:	ee886aa9 	fdivs	s12, s17, s19
  4306b8:	eef75a00 	fconsts	s11, #112
  4306bc:	ee756ae6 	fsubs	s13, s11, s13
  4306c0:	eeb87ac7 	fsitos	s14, s14
  4306c4:	eef87ae7 	fsitos	s15, s15
  4306c8:	ee267a07 	fmuls	s14, s12, s14
  4306cc:	ee667aa7 	fmuls	s15, s13, s15
  4306d0:	ed857a00 	fsts	s14, [r5]
  4306d4:	edc57a01 	fsts	s15, [r5, #4]
  4306d8:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4306dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4306e0:	e59f0024 	ldr	r0, [pc, #36]	; 43070c <_ZN3GPS18_getMapCoordinatesERKN6glitch4core8vector3dIfEE+0xb8>
  4306e4:	e3a010a6 	mov	r1, #166	; 0xa6
  4306e8:	e59f2020 	ldr	r2, [pc, #32]	; 430710 <_ZN3GPS18_getMapCoordinatesERKN6glitch4core8vector3dIfEE+0xbc>
  4306ec:	e59f3020 	ldr	r3, [pc, #32]	; 430714 <_ZN3GPS18_getMapCoordinatesERKN6glitch4core8vector3dIfEE+0xc0>
  4306f0:	e08f0000 	add	r0, pc, r0
  4306f4:	e08f2002 	add	r2, pc, r2
  4306f8:	e08f3003 	add	r3, pc, r3
  4306fc:	ebfd031f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  430700:	e5943000 	ldr	r3, [r4]
  430704:	eaffffe0 	b	43068c <_ZN3GPS18_getMapCoordinatesERKN6glitch4core8vector3dIfEE+0x38>
  430708:	00000000 	.word	0x00000000
  43070c:	008f96a4 	.word	0x008f96a4
  430710:	009069b0 	.word	0x009069b0
  430714:	008f96d8 	.word	0x008f96d8

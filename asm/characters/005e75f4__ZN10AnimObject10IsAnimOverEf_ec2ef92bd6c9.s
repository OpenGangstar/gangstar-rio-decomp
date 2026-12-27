/* _ZN10AnimObject10IsAnimOverEf
 * AnimObject::IsAnimOver(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10091
 * Address: 0x005e75f4  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10091
 * Status: analysis listing
 */

005e75f4 <_ZN10AnimObject10IsAnimOverEf>:
  5e75f4:	e92d4010 	push	{r4, lr}
  5e75f8:	ed2d8b02 	vstmdb	sp!, {d8}
  5e75fc:	e1a04000 	mov	r4, r0
  5e7600:	ee081a10 	fmsr	s16, r1
  5e7604:	e5900028 	ldr	r0, [r0, #40]
  5e7608:	e5941010 	ldr	r1, [r4, #16]
  5e760c:	eb000fde 	bl	5eb58c <_ZN7ASprite15GetAnimDurationEi>
  5e7610:	ee070a90 	fmsr	s15, r0
  5e7614:	eef86ae7 	fsitos	s13, s15
  5e7618:	eef77a00 	fconsts	s15, #112
  5e761c:	eef46ae7 	fcmpes	s13, s15
  5e7620:	eef1fa10 	fmstat
  5e7624:	9a00000f 	bls	5e7668 <_ZN10AnimObject10IsAnimOverEf+0x74>
  5e7628:	eddf7a16 	flds	s15, [pc, #88]
  5e762c:	ee886a27 	fdivs	s12, s16, s15
  5e7630:	ed947a07 	flds	s14, [r4, #28]
  5e7634:	edd47a05 	flds	s15, [r4, #20]
  5e7638:	eeb57ac0 	fcmpezs	s14
  5e763c:	ee467a07 	fmacs	s15, s12, s14
  5e7640:	eef1fa10 	fmstat
  5e7644:	4a00000a 	bmi	5e7674 <_ZN10AnimObject10IsAnimOverEf+0x80>
  5e7648:	eeb57ac0 	fcmpezs	s14
  5e764c:	eef1fa10 	fmstat
  5e7650:	da000004 	ble	5e7668 <_ZN10AnimObject10IsAnimOverEf+0x74>
  5e7654:	eef47ae6 	fcmpes	s15, s13
  5e7658:	eef1fa10 	fmstat
  5e765c:	b3a00000 	movlt	r0, #0	; 0x0
  5e7660:	a3a00001 	movge	r0, #1	; 0x1
  5e7664:	ea000000 	b	5e766c <_ZN10AnimObject10IsAnimOverEf+0x78>
  5e7668:	e3a00000 	mov	r0, #0	; 0x0
  5e766c:	ecbd8b02 	vldmia	sp!, {d8}
  5e7670:	e8bd8010 	pop	{r4, pc}
  5e7674:	eef57ac0 	fcmpezs	s15
  5e7678:	eef1fa10 	fmstat
  5e767c:	93a00001 	movls	r0, #1	; 0x1
  5e7680:	8afffff0 	bhi	5e7648 <_ZN10AnimObject10IsAnimOverEf+0x54>
  5e7684:	eafffff8 	b	5e766c <_ZN10AnimObject10IsAnimOverEf+0x78>
  5e7688:	42480000 	.word	0x42480000

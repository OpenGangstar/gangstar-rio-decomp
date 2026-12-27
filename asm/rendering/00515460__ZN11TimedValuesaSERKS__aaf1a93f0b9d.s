/* _ZN11TimedValuesaSERKS_
 * TimedValues::operator=(TimedValues const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8724
 * Address: 0x00515460  Size: 0x368
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8724
 * Status: analysis listing
 */

00515460 <_ZN11TimedValuesaSERKS_>:
  515460:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  515464:	e5913000 	ldr	r3, [r1]
  515468:	e1510000 	cmp	r1, r0
  51546c:	e1a05001 	mov	r5, r1
  515470:	e1a04000 	mov	r4, r0
  515474:	e5803000 	str	r3, [r0]
  515478:	e1c120d8 	ldrd	r2, [r1, #8]
  51547c:	e1c020f8 	strd	r2, [r0, #8]
  515480:	0a00003a 	beq	515570 <_ZN11TimedValuesaSERKS_+0x110>
  515484:	e5917014 	ldr	r7, [r1, #20]
  515488:	e3060db7 	movw	r0, #28087	; 0x6db7
  51548c:	e5916010 	ldr	r6, [r1, #16]
  515490:	e34b06db 	movt	r0, #46811	; 0xb6db
  515494:	e5943010 	ldr	r3, [r4, #16]
  515498:	e5942018 	ldr	r2, [r4, #24]
  51549c:	e066a007 	rsb	sl, r6, r7
  5154a0:	e0632002 	rsb	r2, r3, r2
  5154a4:	e1a0a14a 	asr	sl, sl, #2
  5154a8:	e1a02142 	asr	r2, r2, #2
  5154ac:	e00a0a90 	mul	sl, r0, sl
  5154b0:	e0020290 	mul	r2, r0, r2
  5154b4:	e1a0100a 	mov	r1, sl
  5154b8:	e152000a 	cmp	r2, sl
  5154bc:	2a00005e 	bcs	51563c <_ZN11TimedValuesaSERKS_+0x1dc>
  5154c0:	e35a0000 	cmp	sl, #0	; 0x0
  5154c4:	01a0800a 	moveq	r8, sl
  5154c8:	0a000008 	beq	5154f0 <_ZN11TimedValuesaSERKS_+0x90>
  5154cc:	e3093249 	movw	r3, #37449	; 0x9249
  5154d0:	e3403924 	movt	r3, #2340	; 0x924
  5154d4:	e15a0003 	cmp	sl, r3
  5154d8:	8a0000b9 	bhi	5157c4 <_ZN11TimedValuesaSERKS_+0x364>
  5154dc:	e1a0328a 	lsl	r3, sl, #5
  5154e0:	e043a10a 	sub	sl, r3, sl, lsl #2
  5154e4:	e1a0000a 	mov	r0, sl
  5154e8:	ebf9dc5b 	bl	38c65c <_Znwj>
  5154ec:	e1a08000 	mov	r8, r0
  5154f0:	e1570006 	cmp	r7, r6
  5154f4:	0a000015 	beq	515550 <_ZN11TimedValuesaSERKS_+0xf0>
  5154f8:	e1a03008 	mov	r3, r8
  5154fc:	ea000000 	b	515504 <_ZN11TimedValuesaSERKS_+0xa4>
  515500:	e283301c 	add	r3, r3, #28	; 0x1c
  515504:	e3530000 	cmp	r3, #0	; 0x0
  515508:	0a00000d 	beq	515544 <_ZN11TimedValuesaSERKS_+0xe4>
  51550c:	e5d62000 	ldrb	r2, [r6]
  515510:	e5c32000 	strb	r2, [r3]
  515514:	e5962004 	ldr	r2, [r6, #4]
  515518:	e5832004 	str	r2, [r3, #4]
  51551c:	e5962008 	ldr	r2, [r6, #8]
  515520:	e5832008 	str	r2, [r3, #8]
  515524:	e596200c 	ldr	r2, [r6, #12]
  515528:	e583200c 	str	r2, [r3, #12]
  51552c:	edd67a04 	flds	s15, [r6, #16]
  515530:	edc37a04 	fsts	s15, [r3, #16]
  515534:	edd67a05 	flds	s15, [r6, #20]
  515538:	edc37a05 	fsts	s15, [r3, #20]
  51553c:	edd67a06 	flds	s15, [r6, #24]
  515540:	edc37a06 	fsts	s15, [r3, #24]
  515544:	e286601c 	add	r6, r6, #28	; 0x1c
  515548:	e1560007 	cmp	r6, r7
  51554c:	1affffeb 	bne	515500 <_ZN11TimedValuesaSERKS_+0xa0>
  515550:	e5940010 	ldr	r0, [r4, #16]
  515554:	e3500000 	cmp	r0, #0	; 0x0
  515558:	0a000000 	beq	515560 <_ZN11TimedValuesaSERKS_+0x100>
  51555c:	ebf9dc40 	bl	38c664 <_ZdlPv>
  515560:	e088a00a 	add	sl, r8, sl
  515564:	e5848010 	str	r8, [r4, #16]
  515568:	e584a018 	str	sl, [r4, #24]
  51556c:	e584a014 	str	sl, [r4, #20]
  515570:	e5d5301c 	ldrb	r3, [r5, #28]
  515574:	e285106c 	add	r1, r5, #108	; 0x6c
  515578:	e284006c 	add	r0, r4, #108	; 0x6c
  51557c:	e5c4301c 	strb	r3, [r4, #28]
  515580:	e5953020 	ldr	r3, [r5, #32]
  515584:	e5843020 	str	r3, [r4, #32]
  515588:	edd57a09 	flds	s15, [r5, #36]
  51558c:	edc47a09 	fsts	s15, [r4, #36]
  515590:	edd57a0a 	flds	s15, [r5, #40]
  515594:	edc47a0a 	fsts	s15, [r4, #40]
  515598:	edd57a0b 	flds	s15, [r5, #44]
  51559c:	edc47a0b 	fsts	s15, [r4, #44]
  5155a0:	edd57a0c 	flds	s15, [r5, #48]
  5155a4:	edc47a0c 	fsts	s15, [r4, #48]
  5155a8:	edd57a0d 	flds	s15, [r5, #52]
  5155ac:	edc47a0d 	fsts	s15, [r4, #52]
  5155b0:	edd57a0e 	flds	s15, [r5, #56]
  5155b4:	edc47a0e 	fsts	s15, [r4, #56]
  5155b8:	edd57a0f 	flds	s15, [r5, #60]
  5155bc:	edc47a0f 	fsts	s15, [r4, #60]
  5155c0:	edd57a10 	flds	s15, [r5, #64]
  5155c4:	edc47a10 	fsts	s15, [r4, #64]
  5155c8:	edd57a11 	flds	s15, [r5, #68]
  5155cc:	edc47a11 	fsts	s15, [r4, #68]
  5155d0:	edd57a12 	flds	s15, [r5, #72]
  5155d4:	edc47a12 	fsts	s15, [r4, #72]
  5155d8:	edd57a13 	flds	s15, [r5, #76]
  5155dc:	edc47a13 	fsts	s15, [r4, #76]
  5155e0:	edd57a14 	flds	s15, [r5, #80]
  5155e4:	edc47a14 	fsts	s15, [r4, #80]
  5155e8:	edd57a15 	flds	s15, [r5, #84]
  5155ec:	edc47a15 	fsts	s15, [r4, #84]
  5155f0:	edd57a16 	flds	s15, [r5, #88]
  5155f4:	edc47a16 	fsts	s15, [r4, #88]
  5155f8:	edd57a17 	flds	s15, [r5, #92]
  5155fc:	edc47a17 	fsts	s15, [r4, #92]
  515600:	edd57a18 	flds	s15, [r5, #96]
  515604:	edc47a18 	fsts	s15, [r4, #96]
  515608:	edd57a19 	flds	s15, [r5, #100]
  51560c:	edc47a19 	fsts	s15, [r4, #100]
  515610:	edd57a1a 	flds	s15, [r5, #104]
  515614:	edc47a1a 	fsts	s15, [r4, #104]
  515618:	ebffde20 	bl	50cea0 <_ZN12SkyBoxColorsaSERKS_>
  51561c:	e28510a4 	add	r1, r5, #164	; 0xa4
  515620:	e28400a4 	add	r0, r4, #164	; 0xa4
  515624:	ebffdd8f 	bl	50cc68 <_ZN13CubeMapValuesaSERKS_>
  515628:	e28510b8 	add	r1, r5, #184	; 0xb8
  51562c:	e28400b8 	add	r0, r4, #184	; 0xb8
  515630:	ebffdd37 	bl	50cb14 <_ZN10SpecValuesaSERKS_>
  515634:	e1a00004 	mov	r0, r4
  515638:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  51563c:	e5942014 	ldr	r2, [r4, #20]
  515640:	e063c002 	rsb	ip, r3, r2
  515644:	e1a0c14c 	asr	ip, ip, #2
  515648:	e00c0c90 	mul	ip, r0, ip
  51564c:	e15a000c 	cmp	sl, ip
  515650:	8a000019 	bhi	5156bc <_ZN11TimedValuesaSERKS_+0x25c>
  515654:	e35a0000 	cmp	sl, #0	; 0x0
  515658:	da000054 	ble	5157b0 <_ZN11TimedValuesaSERKS_+0x350>
  51565c:	e5d62000 	ldrb	r2, [r6]
  515660:	e2511001 	subs	r1, r1, #1	; 0x1
  515664:	e5c32000 	strb	r2, [r3]
  515668:	e5962004 	ldr	r2, [r6, #4]
  51566c:	e5832004 	str	r2, [r3, #4]
  515670:	e5962008 	ldr	r2, [r6, #8]
  515674:	e5832008 	str	r2, [r3, #8]
  515678:	e596200c 	ldr	r2, [r6, #12]
  51567c:	e583200c 	str	r2, [r3, #12]
  515680:	edd67a04 	flds	s15, [r6, #16]
  515684:	edc37a04 	fsts	s15, [r3, #16]
  515688:	edd67a05 	flds	s15, [r6, #20]
  51568c:	edc37a05 	fsts	s15, [r3, #20]
  515690:	edd67a06 	flds	s15, [r6, #24]
  515694:	e286601c 	add	r6, r6, #28	; 0x1c
  515698:	edc37a06 	fsts	s15, [r3, #24]
  51569c:	e283301c 	add	r3, r3, #28	; 0x1c
  5156a0:	1affffed 	bne	51565c <_ZN11TimedValuesaSERKS_+0x1fc>
  5156a4:	e1a0228a 	lsl	r2, sl, #5
  5156a8:	e5943010 	ldr	r3, [r4, #16]
  5156ac:	e042a10a 	sub	sl, r2, sl, lsl #2
  5156b0:	e083a00a 	add	sl, r3, sl
  5156b4:	e584a014 	str	sl, [r4, #20]
  5156b8:	eaffffac 	b	515570 <_ZN11TimedValuesaSERKS_+0x110>
  5156bc:	e1a0128c 	lsl	r1, ip, #5
  5156c0:	e041c10c 	sub	ip, r1, ip, lsl #2
  5156c4:	e086100c 	add	r1, r6, ip
  5156c8:	e1a0c14c 	asr	ip, ip, #2
  5156cc:	e0000c90 	mul	r0, r0, ip
  5156d0:	e3500000 	cmp	r0, #0	; 0x0
  5156d4:	da00001d 	ble	515750 <_ZN11TimedValuesaSERKS_+0x2f0>
  5156d8:	e5d62000 	ldrb	r2, [r6]
  5156dc:	e2500001 	subs	r0, r0, #1	; 0x1
  5156e0:	e5c32000 	strb	r2, [r3]
  5156e4:	e5962004 	ldr	r2, [r6, #4]
  5156e8:	e5832004 	str	r2, [r3, #4]
  5156ec:	e5962008 	ldr	r2, [r6, #8]
  5156f0:	e5832008 	str	r2, [r3, #8]
  5156f4:	e596200c 	ldr	r2, [r6, #12]
  5156f8:	e583200c 	str	r2, [r3, #12]
  5156fc:	edd67a04 	flds	s15, [r6, #16]
  515700:	edc37a04 	fsts	s15, [r3, #16]
  515704:	edd67a05 	flds	s15, [r6, #20]
  515708:	edc37a05 	fsts	s15, [r3, #20]
  51570c:	edd67a06 	flds	s15, [r6, #24]
  515710:	e286601c 	add	r6, r6, #28	; 0x1c
  515714:	edc37a06 	fsts	s15, [r3, #24]
  515718:	e283301c 	add	r3, r3, #28	; 0x1c
  51571c:	1affffed 	bne	5156d8 <_ZN11TimedValuesaSERKS_+0x278>
  515720:	e5942014 	ldr	r2, [r4, #20]
  515724:	e3061db7 	movw	r1, #28087	; 0x6db7
  515728:	e5943010 	ldr	r3, [r4, #16]
  51572c:	e34b16db 	movt	r1, #46811	; 0xb6db
  515730:	e5950010 	ldr	r0, [r5, #16]
  515734:	e063c002 	rsb	ip, r3, r2
  515738:	e5957014 	ldr	r7, [r5, #20]
  51573c:	e1a0c14c 	asr	ip, ip, #2
  515740:	e0010c91 	mul	r1, r1, ip
  515744:	e1a0c281 	lsl	ip, r1, #5
  515748:	e04c1101 	sub	r1, ip, r1, lsl #2
  51574c:	e0801001 	add	r1, r0, r1
  515750:	e1570001 	cmp	r7, r1
  515754:	1a000001 	bne	515760 <_ZN11TimedValuesaSERKS_+0x300>
  515758:	ea000014 	b	5157b0 <_ZN11TimedValuesaSERKS_+0x350>
  51575c:	e282201c 	add	r2, r2, #28	; 0x1c
  515760:	e3520000 	cmp	r2, #0	; 0x0
  515764:	0a00000d 	beq	5157a0 <_ZN11TimedValuesaSERKS_+0x340>
  515768:	e5d13000 	ldrb	r3, [r1]
  51576c:	e5c23000 	strb	r3, [r2]
  515770:	e5913004 	ldr	r3, [r1, #4]
  515774:	e5823004 	str	r3, [r2, #4]
  515778:	e5913008 	ldr	r3, [r1, #8]
  51577c:	e5823008 	str	r3, [r2, #8]
  515780:	e591300c 	ldr	r3, [r1, #12]
  515784:	e582300c 	str	r3, [r2, #12]
  515788:	edd17a04 	flds	s15, [r1, #16]
  51578c:	edc27a04 	fsts	s15, [r2, #16]
  515790:	edd17a05 	flds	s15, [r1, #20]
  515794:	edc27a05 	fsts	s15, [r2, #20]
  515798:	edd17a06 	flds	s15, [r1, #24]
  51579c:	edc27a06 	fsts	s15, [r2, #24]
  5157a0:	e281101c 	add	r1, r1, #28	; 0x1c
  5157a4:	e1570001 	cmp	r7, r1
  5157a8:	1affffeb 	bne	51575c <_ZN11TimedValuesaSERKS_+0x2fc>
  5157ac:	eaffffbc 	b	5156a4 <_ZN11TimedValuesaSERKS_+0x244>
  5157b0:	e1a0228a 	lsl	r2, sl, #5
  5157b4:	e042a10a 	sub	sl, r2, sl, lsl #2
  5157b8:	e083a00a 	add	sl, r3, sl
  5157bc:	e584a014 	str	sl, [r4, #20]
  5157c0:	eaffff6a 	b	515570 <_ZN11TimedValuesaSERKS_+0x110>
  5157c4:	eb1c8dbd 	bl	c38ec0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0xd84>

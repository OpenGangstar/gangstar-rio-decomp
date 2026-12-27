/* _ZNK13StringManager11getStringIdEPKcS1_
 * StringManager::getStringId(char const*, char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13362
 * Address: 0x00523664  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13362
 * Status: analysis listing
 */

00523664 <_ZNK13StringManager11getStringIdEPKcS1_>:
  523664:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  523668:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52366c:	e1a09001 	mov	r9, r1
  523670:	e58d2004 	str	r2, [sp, #4]
  523674:	e5903014 	ldr	r3, [r0, #20]
  523678:	e590a010 	ldr	sl, [r0, #16]
  52367c:	e06a3003 	rsb	r3, sl, r3
  523680:	e1a03143 	asr	r3, r3, #2
  523684:	e083b083 	add	fp, r3, r3, lsl #1
  523688:	e08bb20b 	add	fp, fp, fp, lsl #4
  52368c:	e08bb40b 	add	fp, fp, fp, lsl #8
  523690:	e08bb80b 	add	fp, fp, fp, lsl #16
  523694:	e093b10b 	adds	fp, r3, fp, lsl #2
  523698:	0a000018 	beq	523700 <_ZNK13StringManager11getStringIdEPKcS1_+0x9c>
  52369c:	e1a00001 	mov	r0, r1
  5236a0:	e3a05000 	mov	r5, #0	; 0x0
  5236a4:	ebf933ae 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5236a8:	e1a04005 	mov	r4, r5
  5236ac:	e3e08000 	mvn	r8, #0	; 0x0
  5236b0:	e1a07000 	mov	r7, r0
  5236b4:	e08a3005 	add	r3, sl, r5
  5236b8:	e1a01009 	mov	r1, r9
  5236bc:	e2855014 	add	r5, r5, #20	; 0x14
  5236c0:	e5933004 	ldr	r3, [r3, #4]
  5236c4:	e1a00003 	mov	r0, r3
  5236c8:	e513600c 	ldr	r6, [r3, #-12]
  5236cc:	e1570006 	cmp	r7, r6
  5236d0:	31a02007 	movcc	r2, r7
  5236d4:	21a02006 	movcs	r2, r6
  5236d8:	ebf9358d 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5236dc:	e3500000 	cmp	r0, #0	; 0x0
  5236e0:	1a000001 	bne	5236ec <_ZNK13StringManager11getStringIdEPKcS1_+0x88>
  5236e4:	e1560007 	cmp	r6, r7
  5236e8:	01a08004 	moveq	r8, r4
  5236ec:	e2844001 	add	r4, r4, #1	; 0x1
  5236f0:	e154000b 	cmp	r4, fp
  5236f4:	3affffee 	bcc	5236b4 <_ZNK13StringManager11getStringIdEPKcS1_+0x50>
  5236f8:	e15b0008 	cmp	fp, r8
  5236fc:	8a000002 	bhi	52370c <_ZNK13StringManager11getStringIdEPKcS1_+0xa8>
  523700:	e3e00000 	mvn	r0, #0	; 0x0
  523704:	e28dd00c 	add	sp, sp, #12	; 0xc
  523708:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  52370c:	e0883108 	add	r3, r8, r8, lsl #2
  523710:	e08aa103 	add	sl, sl, r3, lsl #2
  523714:	e59a0008 	ldr	r0, [sl, #8]
  523718:	e59a300c 	ldr	r3, [sl, #12]
  52371c:	e0603003 	rsb	r3, r0, r3
  523720:	e1b031a3 	lsrs	r3, r3, #3
  523724:	0afffff5 	beq	523700 <_ZNK13StringManager11getStringIdEPKcS1_+0x9c>
  523728:	e3a04000 	mov	r4, #0	; 0x0
  52372c:	ea000005 	b	523748 <_ZNK13StringManager11getStringIdEPKcS1_+0xe4>
  523730:	e59a0008 	ldr	r0, [sl, #8]
  523734:	e2844001 	add	r4, r4, #1	; 0x1
  523738:	e59a300c 	ldr	r3, [sl, #12]
  52373c:	e0603003 	rsb	r3, r0, r3
  523740:	e15401c3 	cmp	r4, r3, asr #3
  523744:	2affffed 	bcs	523700 <_ZNK13StringManager11getStringIdEPKcS1_+0x9c>
  523748:	e0800184 	add	r0, r0, r4, lsl #3
  52374c:	e59d1004 	ldr	r1, [sp, #4]
  523750:	ebfb5253 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  523754:	e3500000 	cmp	r0, #0	; 0x0
  523758:	1afffff4 	bne	523730 <_ZNK13StringManager11getStringIdEPKcS1_+0xcc>
  52375c:	e3740001 	cmn	r4, #1	; 0x1
  523760:	0affffe6 	beq	523700 <_ZNK13StringManager11getStringIdEPKcS1_+0x9c>
  523764:	e1a04a04 	lsl	r4, r4, #20
  523768:	e1a00e08 	lsl	r0, r8, #28
  52376c:	e1a04a24 	lsr	r4, r4, #20
  523770:	e0840820 	add	r0, r4, r0, lsr #16
  523774:	eaffffe2 	b	523704 <_ZNK13StringManager11getStringIdEPKcS1_+0xa0>

/* _ZN12MetatypeInfoC1ERKS_
 * MetatypeInfo::MetatypeInfo(MetatypeInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28345
 * Address: 0x005db604  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetatypeInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28345
 * Status: analysis listing
 */

005db604 <_ZN12MetatypeInfoC1ERKS_>:
  5db604:	e92d4070 	push	{r4, r5, r6, lr}
  5db608:	e5912000 	ldr	r2, [r1]
  5db60c:	e1a04000 	mov	r4, r0
  5db610:	e1a05001 	mov	r5, r1
  5db614:	e3a03000 	mov	r3, #0	; 0x0
  5db618:	e5802000 	str	r2, [r0]
  5db61c:	e5912004 	ldr	r2, [r1, #4]
  5db620:	e5802004 	str	r2, [r0, #4]
  5db624:	e5912008 	ldr	r2, [r1, #8]
  5db628:	e5802008 	str	r2, [r0, #8]
  5db62c:	e591200c 	ldr	r2, [r1, #12]
  5db630:	e580200c 	str	r2, [r0, #12]
  5db634:	e5912010 	ldr	r2, [r1, #16]
  5db638:	e5802010 	str	r2, [r0, #16]
  5db63c:	e1c101d8 	ldrd	r0, [r1, #24]
  5db640:	e1c401f8 	strd	r0, [r4, #24]
  5db644:	e5d52020 	ldrb	r2, [r5, #32]
  5db648:	e5c42020 	strb	r2, [r4, #32]
  5db64c:	e5956028 	ldr	r6, [r5, #40]
  5db650:	e5952024 	ldr	r2, [r5, #36]
  5db654:	e584302c 	str	r3, [r4, #44]
  5db658:	e0626006 	rsb	r6, r2, r6
  5db65c:	e5843024 	str	r3, [r4, #36]
  5db660:	e5843028 	str	r3, [r4, #40]
  5db664:	e1b06146 	asrs	r6, r6, #2
  5db668:	01a00006 	moveq	r0, r6
  5db66c:	1a00001d 	bne	5db6e8 <_ZN12MetatypeInfoC1ERKS_+0xe4>
  5db670:	e5840024 	str	r0, [r4, #36]
  5db674:	e0806006 	add	r6, r0, r6
  5db678:	e5840028 	str	r0, [r4, #40]
  5db67c:	e584602c 	str	r6, [r4, #44]
  5db680:	e5951024 	ldr	r1, [r5, #36]
  5db684:	e5952028 	ldr	r2, [r5, #40]
  5db688:	e1510002 	cmp	r1, r2
  5db68c:	0a00000c 	beq	5db6c4 <_ZN12MetatypeInfoC1ERKS_+0xc0>
  5db690:	e281c004 	add	ip, r1, #4	; 0x4
  5db694:	e3a03000 	mov	r3, #0	; 0x0
  5db698:	e06cc002 	rsb	ip, ip, r2
  5db69c:	e3ccc003 	bic	ip, ip, #3	; 0x3
  5db6a0:	e28cc004 	add	ip, ip, #4	; 0x4
  5db6a4:	e0802003 	add	r2, r0, r3
  5db6a8:	e3520000 	cmp	r2, #0	; 0x0
  5db6ac:	17912003 	ldrne	r2, [r1, r3]
  5db6b0:	17802003 	strne	r2, [r0, r3]
  5db6b4:	e2833004 	add	r3, r3, #4	; 0x4
  5db6b8:	e153000c 	cmp	r3, ip
  5db6bc:	1afffff8 	bne	5db6a4 <_ZN12MetatypeInfoC1ERKS_+0xa0>
  5db6c0:	e0800003 	add	r0, r0, r3
  5db6c4:	e5840028 	str	r0, [r4, #40]
  5db6c8:	e1a00004 	mov	r0, r4
  5db6cc:	e5d53030 	ldrb	r3, [r5, #48]
  5db6d0:	e5c43030 	strb	r3, [r4, #48]
  5db6d4:	e5d53031 	ldrb	r3, [r5, #49]
  5db6d8:	e5c43031 	strb	r3, [r4, #49]
  5db6dc:	e5d53032 	ldrb	r3, [r5, #50]
  5db6e0:	e5c43032 	strb	r3, [r4, #50]
  5db6e4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5db6e8:	e1a06106 	lsl	r6, r6, #2
  5db6ec:	e1a00006 	mov	r0, r6
  5db6f0:	ebf6c31c 	bl	38c368 <_Z11CustomAllocj>
  5db6f4:	eaffffdd 	b	5db670 <_ZN12MetatypeInfoC1ERKS_+0x6c>

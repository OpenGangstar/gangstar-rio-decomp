/* _ZN6Player15updateBloodlustEi
 * Player::updateBloodlust(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22451
 * Address: 0x004b95e0  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 22451
 * Status: analysis listing
 */

004b95e0 <_ZN6Player15updateBloodlustEi>:
  4b95e0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b95e4:	e5903b40 	ldr	r3, [r0, #2880]
  4b95e8:	e1a04000 	mov	r4, r0
  4b95ec:	e1a05001 	mov	r5, r1
  4b95f0:	e3530000 	cmp	r3, #0	; 0x0
  4b95f4:	da000023 	ble	4b9688 <_ZN6Player15updateBloodlustEi+0xa8>
  4b95f8:	eb011fe9 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b95fc:	e1a01005 	mov	r1, r5
  4b9600:	e3a0204b 	mov	r2, #75	; 0x4b
  4b9604:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  4b9608:	eb012012 	bl	501658 <_ZN13CameraManager6addFovEiif>
  4b960c:	e284006c 	add	r0, r4, #108	; 0x6c
  4b9610:	e3a01077 	mov	r1, #119	; 0x77
  4b9614:	eb004f59 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  4b9618:	e3500000 	cmp	r0, #0	; 0x0
  4b961c:	1a000015 	bne	4b9678 <_ZN6Player15updateBloodlustEi+0x98>
  4b9620:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b9624:	e3a01000 	mov	r1, #0	; 0x0
  4b9628:	e3a00001 	mov	r0, #1	; 0x1
  4b962c:	e18460d3 	ldrd	r6, [r4, r3]
  4b9630:	e0062000 	and	r2, r6, r0
  4b9634:	e0073001 	and	r3, r7, r1
  4b9638:	e1921003 	orrs	r1, r2, r3
  4b963c:	1a00001f 	bne	4b96c0 <_ZN6Player15updateBloodlustEi+0xe0>
  4b9640:	e5943b40 	ldr	r3, [r4, #2880]
  4b9644:	e0655003 	rsb	r5, r5, r3
  4b9648:	e5845b40 	str	r5, [r4, #2880]
  4b964c:	e3550ffa 	cmp	r5, #1000	; 0x3e8
  4b9650:	ca000004 	bgt	4b9668 <_ZN6Player15updateBloodlustEi+0x88>
  4b9654:	e5d46b44 	ldrb	r6, [r4, #2884]
  4b9658:	e3560000 	cmp	r6, #0	; 0x0
  4b965c:	0a00001d 	beq	4b96d8 <_ZN6Player15updateBloodlustEi+0xf8>
  4b9660:	e3550000 	cmp	r5, #0	; 0x0
  4b9664:	da000027 	ble	4b9708 <_ZN6Player15updateBloodlustEi+0x128>
  4b9668:	eddf7a39 	flds	s15, [pc, #228]
  4b966c:	ee171a90 	fmrs	r1, s15
  4b9670:	e5841528 	str	r1, [r4, #1320]
  4b9674:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b9678:	e5d4347e 	ldrb	r3, [r4, #1150]
  4b967c:	e3530000 	cmp	r3, #0	; 0x0
  4b9680:	0affffee 	beq	4b9640 <_ZN6Player15updateBloodlustEi+0x60>
  4b9684:	eaffffe5 	b	4b9620 <_ZN6Player15updateBloodlustEi+0x40>
  4b9688:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b968c:	e3a06c01 	mov	r6, #256	; 0x100
  4b9690:	e3a07000 	mov	r7, #0	; 0x0
  4b9694:	e18000d3 	ldrd	r0, [r0, r3]
  4b9698:	e0002006 	and	r2, r0, r6
  4b969c:	e0013007 	and	r3, r1, r7
  4b96a0:	e3520c01 	cmp	r2, #256	; 0x100
  4b96a4:	0a00001f 	beq	4b9728 <_ZN6Player15updateBloodlustEi+0x148>
  4b96a8:	eb011fbd 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b96ac:	e1a01005 	mov	r1, r5
  4b96b0:	e3a02032 	mov	r2, #50	; 0x32
  4b96b4:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  4b96b8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4b96bc:	ea012002 	b	5016cc <_ZN13CameraManager6subFovEiif>
  4b96c0:	e1a00004 	mov	r0, r4
  4b96c4:	e3a01001 	mov	r1, #1	; 0x1
  4b96c8:	eb031c40 	bl	5807d0 <_ZN9Character14setIsSprintingEb>
  4b96cc:	e3a03001 	mov	r3, #1	; 0x1
  4b96d0:	e5c43aae 	strb	r3, [r4, #2734]
  4b96d4:	eaffffd9 	b	4b9640 <_ZN6Player15updateBloodlustEi+0x60>
  4b96d8:	ebfb5ccb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b96dc:	e590300c 	ldr	r3, [r0, #12]
  4b96e0:	e3530000 	cmp	r3, #0	; 0x0
  4b96e4:	0a000003 	beq	4b96f8 <_ZN6Player15updateBloodlustEi+0x118>
  4b96e8:	ebfb5cc7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b96ec:	e1a01006 	mov	r1, r6
  4b96f0:	e590000c 	ldr	r0, [r0, #12]
  4b96f4:	eb04191d 	bl	5bfb70 <_ZN14UnderlayLayout13exitBloodlustEb>
  4b96f8:	e3a03001 	mov	r3, #1	; 0x1
  4b96fc:	e5945b40 	ldr	r5, [r4, #2880]
  4b9700:	e5c43b44 	strb	r3, [r4, #2884]
  4b9704:	eaffffd5 	b	4b9660 <_ZN6Player15updateBloodlustEi+0x80>
  4b9708:	e3a03000 	mov	r3, #0	; 0x0
  4b970c:	e1a00004 	mov	r0, r4
  4b9710:	e5843b40 	str	r3, [r4, #2880]
  4b9714:	eb031ad7 	bl	580278 <_ZN9Character13stopSprintingEv>
  4b9718:	eef77a00 	fconsts	s15, #112
  4b971c:	ee173a90 	fmrs	r3, s15
  4b9720:	e5843528 	str	r3, [r4, #1320]
  4b9724:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b9728:	e3530000 	cmp	r3, #0	; 0x0
  4b972c:	1affffdd 	bne	4b96a8 <_ZN6Player15updateBloodlustEi+0xc8>
  4b9730:	e3a06502 	mov	r6, #8388608	; 0x800000
  4b9734:	e3a07000 	mov	r7, #0	; 0x0
  4b9738:	e0002006 	and	r2, r0, r6
  4b973c:	e0013007 	and	r3, r1, r7
  4b9740:	e3520502 	cmp	r2, #8388608	; 0x800000
  4b9744:	1affffd7 	bne	4b96a8 <_ZN6Player15updateBloodlustEi+0xc8>
  4b9748:	e3530000 	cmp	r3, #0	; 0x0
  4b974c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4b9750:	eaffffd4 	b	4b96a8 <_ZN6Player15updateBloodlustEi+0xc8>
  4b9754:	3fb33333 	.word	0x3fb33333

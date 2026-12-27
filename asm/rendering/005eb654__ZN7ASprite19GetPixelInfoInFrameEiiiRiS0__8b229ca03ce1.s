/* _ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_
 * ASprite::GetPixelInfoInFrame(int, int, int, int&, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16316
 * Address: 0x005eb654  Size: 0x230
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 16316
 * Status: analysis listing
 */

005eb654 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_>:
  5eb654:	e92d0ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp}
  5eb658:	e24dd018 	sub	sp, sp, #24	; 0x18
  5eb65c:	e58d0014 	str	r0, [sp, #20]
  5eb660:	e1a00101 	lsl	r0, r1, #2
  5eb664:	e0601281 	rsb	r1, r0, r1, lsl #5
  5eb668:	e59d0014 	ldr	r0, [sp, #20]
  5eb66c:	e58d2004 	str	r2, [sp, #4]
  5eb670:	e5900004 	ldr	r0, [r0, #4]
  5eb674:	e58d300c 	str	r3, [sp, #12]
  5eb678:	e58d0008 	str	r0, [sp, #8]
  5eb67c:	e5902028 	ldr	r2, [r0, #40]
  5eb680:	e0802002 	add	r2, r0, r2
  5eb684:	e0823001 	add	r3, r2, r1
  5eb688:	e7d22001 	ldrb	r2, [r2, r1]
  5eb68c:	e5d35001 	ldrb	r5, [r3, #1]
  5eb690:	e1825405 	orr	r5, r2, r5, lsl #8
  5eb694:	e6bf5075 	sxth	r5, r5
  5eb698:	e3550000 	cmp	r5, #0	; 0x0
  5eb69c:	da000076 	ble	5eb87c <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x228>
  5eb6a0:	e5d32015 	ldrb	r2, [r3, #21]
  5eb6a4:	e3a01000 	mov	r1, #0	; 0x0
  5eb6a8:	e5d33014 	ldrb	r3, [r3, #20]
  5eb6ac:	e590c02c 	ldr	ip, [r0, #44]
  5eb6b0:	e1833402 	orr	r3, r3, r2, lsl #8
  5eb6b4:	e5900020 	ldr	r0, [r0, #32]
  5eb6b8:	e59d2008 	ldr	r2, [sp, #8]
  5eb6bc:	e6bf3073 	sxth	r3, r3
  5eb6c0:	e58d3010 	str	r3, [sp, #16]
  5eb6c4:	e082c00c 	add	ip, r2, ip
  5eb6c8:	e0820000 	add	r0, r2, r0
  5eb6cc:	e1a03183 	lsl	r3, r3, #3
  5eb6d0:	e08c7003 	add	r7, ip, r3
  5eb6d4:	e7dc2003 	ldrb	r2, [ip, r3]
  5eb6d8:	e2833008 	add	r3, r3, #8	; 0x8
  5eb6dc:	e5d74001 	ldrb	r4, [r7, #1]
  5eb6e0:	e1822404 	orr	r2, r2, r4, lsl #8
  5eb6e4:	e0822102 	add	r2, r2, r2, lsl #2
  5eb6e8:	e7d04082 	ldrb	r4, [r0, r2, lsl #1]
  5eb6ec:	e0802082 	add	r2, r0, r2, lsl #1
  5eb6f0:	e3540000 	cmp	r4, #0	; 0x0
  5eb6f4:	1a00005d 	bne	5eb870 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x21c>
  5eb6f8:	e5d76003 	ldrb	r6, [r7, #3]
  5eb6fc:	e5d74002 	ldrb	r4, [r7, #2]
  5eb700:	e59db004 	ldr	fp, [sp, #4]
  5eb704:	e1844406 	orr	r4, r4, r6, lsl #8
  5eb708:	e5d78005 	ldrb	r8, [r7, #5]
  5eb70c:	e5d29007 	ldrb	r9, [r2, #7]
  5eb710:	e5d26009 	ldrb	r6, [r2, #9]
  5eb714:	e6bf4074 	sxth	r4, r4
  5eb718:	e5d2a006 	ldrb	sl, [r2, #6]
  5eb71c:	e154000b 	cmp	r4, fp
  5eb720:	e5d77004 	ldrb	r7, [r7, #4]
  5eb724:	e5d2b008 	ldrb	fp, [r2, #8]
  5eb728:	e18aa409 	orr	sl, sl, r9, lsl #8
  5eb72c:	e1877408 	orr	r7, r7, r8, lsl #8
  5eb730:	e18b6406 	orr	r6, fp, r6, lsl #8
  5eb734:	ca00004d 	bgt	5eb870 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x21c>
  5eb738:	e59d800c 	ldr	r8, [sp, #12]
  5eb73c:	e6bf7077 	sxth	r7, r7
  5eb740:	e6b4a07a 	sxtah	sl, r4, sl
  5eb744:	e1570008 	cmp	r7, r8
  5eb748:	ca000048 	bgt	5eb870 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x21c>
  5eb74c:	e59db004 	ldr	fp, [sp, #4]
  5eb750:	e6b76076 	sxtah	r6, r7, r6
  5eb754:	e15a000b 	cmp	sl, fp
  5eb758:	ba000044 	blt	5eb870 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x21c>
  5eb75c:	e1560008 	cmp	r6, r8
  5eb760:	ba000042 	blt	5eb870 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x21c>
  5eb764:	e59d3008 	ldr	r3, [sp, #8]
  5eb768:	e5d2c001 	ldrb	ip, [r2, #1]
  5eb76c:	e59d0010 	ldr	r0, [sp, #16]
  5eb770:	e0801001 	add	r1, r0, r1
  5eb774:	e58d1010 	str	r1, [sp, #16]
  5eb778:	e593101c 	ldr	r1, [r3, #28]
  5eb77c:	e08cc10c 	add	ip, ip, ip, lsl #2
  5eb780:	e5d25005 	ldrb	r5, [r2, #5]
  5eb784:	e3a00001 	mov	r0, #1	; 0x1
  5eb788:	e0831001 	add	r1, r3, r1
  5eb78c:	e5d26004 	ldrb	r6, [r2, #4]
  5eb790:	e081310c 	add	r3, r1, ip, lsl #2
  5eb794:	e5d2b003 	ldrb	fp, [r2, #3]
  5eb798:	e7d1910c 	ldrb	r9, [r1, ip, lsl #2]
  5eb79c:	e186a405 	orr	sl, r6, r5, lsl #8
  5eb7a0:	e5d31011 	ldrb	r1, [r3, #17]
  5eb7a4:	e6b8a07a 	sxtah	sl, r8, sl
  5eb7a8:	e5d36012 	ldrb	r6, [r3, #18]
  5eb7ac:	e067a00a 	rsb	sl, r7, sl
  5eb7b0:	e5d38010 	ldrb	r8, [r3, #16]
  5eb7b4:	e5d3c001 	ldrb	ip, [r3, #1]
  5eb7b8:	e5d35002 	ldrb	r5, [r3, #2]
  5eb7bc:	e1881401 	orr	r1, r8, r1, lsl #8
  5eb7c0:	e5d37013 	ldrb	r7, [r3, #19]
  5eb7c4:	e1816806 	orr	r6, r1, r6, lsl #16
  5eb7c8:	e189c40c 	orr	ip, r9, ip, lsl #8
  5eb7cc:	e5d31003 	ldrb	r1, [r3, #3]
  5eb7d0:	e18cc805 	orr	ip, ip, r5, lsl #16
  5eb7d4:	e59d5008 	ldr	r5, [sp, #8]
  5eb7d8:	e1866c07 	orr	r6, r6, r7, lsl #24
  5eb7dc:	e5d22002 	ldrb	r2, [r2, #2]
  5eb7e0:	e18ccc01 	orr	ip, ip, r1, lsl #24
  5eb7e4:	e0856006 	add	r6, r5, r6
  5eb7e8:	e59d8004 	ldr	r8, [sp, #4]
  5eb7ec:	e182240b 	orr	r2, r2, fp, lsl #8
  5eb7f0:	e02a6a9c 	mla	sl, ip, sl, r6
  5eb7f4:	e6b82072 	sxtah	r2, r8, r2
  5eb7f8:	e0644002 	rsb	r4, r4, r2
  5eb7fc:	e59db010 	ldr	fp, [sp, #16]
  5eb800:	e59d2038 	ldr	r2, [sp, #56]
  5eb804:	e7da1004 	ldrb	r1, [sl, r4]
  5eb808:	e582b000 	str	fp, [r2]
  5eb80c:	e5d3500d 	ldrb	r5, [r3, #13]
  5eb810:	e5d3200c 	ldrb	r2, [r3, #12]
  5eb814:	e5d3400e 	ldrb	r4, [r3, #14]
  5eb818:	e5d3c00f 	ldrb	ip, [r3, #15]
  5eb81c:	e1823405 	orr	r3, r2, r5, lsl #8
  5eb820:	e59d5014 	ldr	r5, [sp, #20]
  5eb824:	e1833804 	orr	r3, r3, r4, lsl #16
  5eb828:	e1833c0c 	orr	r3, r3, ip, lsl #24
  5eb82c:	e5952004 	ldr	r2, [r5, #4]
  5eb830:	e0823003 	add	r3, r2, r3
  5eb834:	e0821101 	add	r1, r2, r1, lsl #2
  5eb838:	e5d35005 	ldrb	r5, [r3, #5]
  5eb83c:	e5d3c006 	ldrb	ip, [r3, #6]
  5eb840:	e5d34004 	ldrb	r4, [r3, #4]
  5eb844:	e5d32007 	ldrb	r2, [r3, #7]
  5eb848:	e1843405 	orr	r3, r4, r5, lsl #8
  5eb84c:	e183380c 	orr	r3, r3, ip, lsl #16
  5eb850:	e1833c02 	orr	r3, r3, r2, lsl #24
  5eb854:	e7912003 	ldr	r2, [r1, r3]
  5eb858:	e59d303c 	ldr	r3, [sp, #60]
  5eb85c:	e3c224ff 	bic	r2, r2, #-16777216	; 0xff000000
  5eb860:	e5832000 	str	r2, [r3]
  5eb864:	e28dd018 	add	sp, sp, #24	; 0x18
  5eb868:	e8bd0ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp}
  5eb86c:	e12fff1e 	bx	lr
  5eb870:	e2811001 	add	r1, r1, #1	; 0x1
  5eb874:	e1510005 	cmp	r1, r5
  5eb878:	baffff94 	blt	5eb6d0 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x7c>
  5eb87c:	e3a00000 	mov	r0, #0	; 0x0
  5eb880:	eafffff7 	b	5eb864 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x210>

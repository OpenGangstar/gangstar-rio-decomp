/* _ZN11ASpriteData5Frame4SwapEv
 * ASpriteData::Frame::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12226
 * Address: 0x00521668  Size: 0x328
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12226
 * Status: analysis listing
 */

00521668 <_ZN11ASpriteData5Frame4SwapEv>:
  521668:	e3a03001 	mov	r3, #1	; 0x1
  52166c:	e92d0030 	push	{r4, r5}
  521670:	e3530000 	cmp	r3, #0	; 0x0
  521674:	e24dd008 	sub	sp, sp, #8	; 0x8
  521678:	e58d3004 	str	r3, [sp, #4]
  52167c:	1a000011 	bne	5216c8 <_ZN11ASpriteData5Frame4SwapEv+0x60>
  521680:	e0802003 	add	r2, r0, r3
  521684:	e1a03000 	mov	r3, r0
  521688:	e5d3c001 	ldrb	ip, [r3, #1]
  52168c:	e1530002 	cmp	r3, r2
  521690:	e5521001 	ldrb	r1, [r2, #-1]
  521694:	e1a04002 	mov	r4, r2
  521698:	e1a05003 	mov	r5, r3
  52169c:	e02c1001 	eor	r1, ip, r1
  5216a0:	e5421001 	strb	r1, [r2, #-1]
  5216a4:	e5d3c001 	ldrb	ip, [r3, #1]
  5216a8:	e021100c 	eor	r1, r1, ip
  5216ac:	e5c31001 	strb	r1, [r3, #1]
  5216b0:	e552c001 	ldrb	ip, [r2, #-1]
  5216b4:	e2433001 	sub	r3, r3, #1	; 0x1
  5216b8:	e021100c 	eor	r1, r1, ip
  5216bc:	e5421001 	strb	r1, [r2, #-1]
  5216c0:	e2822001 	add	r2, r2, #1	; 0x1
  5216c4:	8affffef 	bhi	521688 <_ZN11ASpriteData5Frame4SwapEv+0x20>
  5216c8:	e3a03001 	mov	r3, #1	; 0x1
  5216cc:	e58d3004 	str	r3, [sp, #4]
  5216d0:	e3530000 	cmp	r3, #0	; 0x0
  5216d4:	1a000011 	bne	521720 <_ZN11ASpriteData5Frame4SwapEv+0xb8>
  5216d8:	e2802003 	add	r2, r0, #3	; 0x3
  5216dc:	e2803002 	add	r3, r0, #2	; 0x2
  5216e0:	e5d3c001 	ldrb	ip, [r3, #1]
  5216e4:	e1530002 	cmp	r3, r2
  5216e8:	e5521001 	ldrb	r1, [r2, #-1]
  5216ec:	e1a04002 	mov	r4, r2
  5216f0:	e1a05003 	mov	r5, r3
  5216f4:	e02c1001 	eor	r1, ip, r1
  5216f8:	e5421001 	strb	r1, [r2, #-1]
  5216fc:	e5d3c001 	ldrb	ip, [r3, #1]
  521700:	e021100c 	eor	r1, r1, ip
  521704:	e5c31001 	strb	r1, [r3, #1]
  521708:	e552c001 	ldrb	ip, [r2, #-1]
  52170c:	e2433001 	sub	r3, r3, #1	; 0x1
  521710:	e021100c 	eor	r1, r1, ip
  521714:	e5421001 	strb	r1, [r2, #-1]
  521718:	e2822001 	add	r2, r2, #1	; 0x1
  52171c:	8affffef 	bhi	5216e0 <_ZN11ASpriteData5Frame4SwapEv+0x78>
  521720:	e3a03001 	mov	r3, #1	; 0x1
  521724:	e58d3004 	str	r3, [sp, #4]
  521728:	e3530000 	cmp	r3, #0	; 0x0
  52172c:	1a000011 	bne	521778 <_ZN11ASpriteData5Frame4SwapEv+0x110>
  521730:	e2802005 	add	r2, r0, #5	; 0x5
  521734:	e2803006 	add	r3, r0, #6	; 0x6
  521738:	e5d3c001 	ldrb	ip, [r3, #1]
  52173c:	e1530002 	cmp	r3, r2
  521740:	e5521001 	ldrb	r1, [r2, #-1]
  521744:	e1a04002 	mov	r4, r2
  521748:	e1a05003 	mov	r5, r3
  52174c:	e02c1001 	eor	r1, ip, r1
  521750:	e5421001 	strb	r1, [r2, #-1]
  521754:	e5d3c001 	ldrb	ip, [r3, #1]
  521758:	e021100c 	eor	r1, r1, ip
  52175c:	e5c31001 	strb	r1, [r3, #1]
  521760:	e552c001 	ldrb	ip, [r2, #-1]
  521764:	e2433001 	sub	r3, r3, #1	; 0x1
  521768:	e021100c 	eor	r1, r1, ip
  52176c:	e5421001 	strb	r1, [r2, #-1]
  521770:	e2822001 	add	r2, r2, #1	; 0x1
  521774:	8affffef 	bhi	521738 <_ZN11ASpriteData5Frame4SwapEv+0xd0>
  521778:	e3a03001 	mov	r3, #1	; 0x1
  52177c:	e58d3004 	str	r3, [sp, #4]
  521780:	e3530000 	cmp	r3, #0	; 0x0
  521784:	1a000011 	bne	5217d0 <_ZN11ASpriteData5Frame4SwapEv+0x168>
  521788:	e2802009 	add	r2, r0, #9	; 0x9
  52178c:	e280300a 	add	r3, r0, #10	; 0xa
  521790:	e5d3c001 	ldrb	ip, [r3, #1]
  521794:	e1530002 	cmp	r3, r2
  521798:	e5521001 	ldrb	r1, [r2, #-1]
  52179c:	e1a04002 	mov	r4, r2
  5217a0:	e1a05003 	mov	r5, r3
  5217a4:	e02c1001 	eor	r1, ip, r1
  5217a8:	e5421001 	strb	r1, [r2, #-1]
  5217ac:	e5d3c001 	ldrb	ip, [r3, #1]
  5217b0:	e021100c 	eor	r1, r1, ip
  5217b4:	e5c31001 	strb	r1, [r3, #1]
  5217b8:	e552c001 	ldrb	ip, [r2, #-1]
  5217bc:	e2433001 	sub	r3, r3, #1	; 0x1
  5217c0:	e021100c 	eor	r1, r1, ip
  5217c4:	e5421001 	strb	r1, [r2, #-1]
  5217c8:	e2822001 	add	r2, r2, #1	; 0x1
  5217cc:	8affffef 	bhi	521790 <_ZN11ASpriteData5Frame4SwapEv+0x128>
  5217d0:	e3a03001 	mov	r3, #1	; 0x1
  5217d4:	e58d3004 	str	r3, [sp, #4]
  5217d8:	e3530000 	cmp	r3, #0	; 0x0
  5217dc:	1a000011 	bne	521828 <_ZN11ASpriteData5Frame4SwapEv+0x1c0>
  5217e0:	e280200d 	add	r2, r0, #13	; 0xd
  5217e4:	e280300e 	add	r3, r0, #14	; 0xe
  5217e8:	e5d3c001 	ldrb	ip, [r3, #1]
  5217ec:	e1530002 	cmp	r3, r2
  5217f0:	e5521001 	ldrb	r1, [r2, #-1]
  5217f4:	e1a04002 	mov	r4, r2
  5217f8:	e1a05003 	mov	r5, r3
  5217fc:	e02c1001 	eor	r1, ip, r1
  521800:	e5421001 	strb	r1, [r2, #-1]
  521804:	e5d3c001 	ldrb	ip, [r3, #1]
  521808:	e021100c 	eor	r1, r1, ip
  52180c:	e5c31001 	strb	r1, [r3, #1]
  521810:	e552c001 	ldrb	ip, [r2, #-1]
  521814:	e2433001 	sub	r3, r3, #1	; 0x1
  521818:	e021100c 	eor	r1, r1, ip
  52181c:	e5421001 	strb	r1, [r2, #-1]
  521820:	e2822001 	add	r2, r2, #1	; 0x1
  521824:	8affffef 	bhi	5217e8 <_ZN11ASpriteData5Frame4SwapEv+0x180>
  521828:	e3a03001 	mov	r3, #1	; 0x1
  52182c:	e58d3004 	str	r3, [sp, #4]
  521830:	e3530000 	cmp	r3, #0	; 0x0
  521834:	1a000011 	bne	521880 <_ZN11ASpriteData5Frame4SwapEv+0x218>
  521838:	e2802011 	add	r2, r0, #17	; 0x11
  52183c:	e2803012 	add	r3, r0, #18	; 0x12
  521840:	e5d3c001 	ldrb	ip, [r3, #1]
  521844:	e1530002 	cmp	r3, r2
  521848:	e5521001 	ldrb	r1, [r2, #-1]
  52184c:	e1a04002 	mov	r4, r2
  521850:	e1a05003 	mov	r5, r3
  521854:	e02c1001 	eor	r1, ip, r1
  521858:	e5421001 	strb	r1, [r2, #-1]
  52185c:	e5d3c001 	ldrb	ip, [r3, #1]
  521860:	e021100c 	eor	r1, r1, ip
  521864:	e5c31001 	strb	r1, [r3, #1]
  521868:	e552c001 	ldrb	ip, [r2, #-1]
  52186c:	e2433001 	sub	r3, r3, #1	; 0x1
  521870:	e021100c 	eor	r1, r1, ip
  521874:	e5421001 	strb	r1, [r2, #-1]
  521878:	e2822001 	add	r2, r2, #1	; 0x1
  52187c:	8affffef 	bhi	521840 <_ZN11ASpriteData5Frame4SwapEv+0x1d8>
  521880:	e3a03001 	mov	r3, #1	; 0x1
  521884:	e58d3004 	str	r3, [sp, #4]
  521888:	e3530000 	cmp	r3, #0	; 0x0
  52188c:	1a000011 	bne	5218d8 <_ZN11ASpriteData5Frame4SwapEv+0x270>
  521890:	e2802015 	add	r2, r0, #21	; 0x15
  521894:	e2803014 	add	r3, r0, #20	; 0x14
  521898:	e5d3c001 	ldrb	ip, [r3, #1]
  52189c:	e1530002 	cmp	r3, r2
  5218a0:	e5521001 	ldrb	r1, [r2, #-1]
  5218a4:	e1a04002 	mov	r4, r2
  5218a8:	e1a05003 	mov	r5, r3
  5218ac:	e02c1001 	eor	r1, ip, r1
  5218b0:	e5421001 	strb	r1, [r2, #-1]
  5218b4:	e5d3c001 	ldrb	ip, [r3, #1]
  5218b8:	e021100c 	eor	r1, r1, ip
  5218bc:	e5c31001 	strb	r1, [r3, #1]
  5218c0:	e552c001 	ldrb	ip, [r2, #-1]
  5218c4:	e2433001 	sub	r3, r3, #1	; 0x1
  5218c8:	e021100c 	eor	r1, r1, ip
  5218cc:	e5421001 	strb	r1, [r2, #-1]
  5218d0:	e2822001 	add	r2, r2, #1	; 0x1
  5218d4:	8affffef 	bhi	521898 <_ZN11ASpriteData5Frame4SwapEv+0x230>
  5218d8:	e3a03001 	mov	r3, #1	; 0x1
  5218dc:	e58d3004 	str	r3, [sp, #4]
  5218e0:	e3530000 	cmp	r3, #0	; 0x0
  5218e4:	1a000011 	bne	521930 <_ZN11ASpriteData5Frame4SwapEv+0x2c8>
  5218e8:	e2802017 	add	r2, r0, #23	; 0x17
  5218ec:	e2801016 	add	r1, r0, #22	; 0x16
  5218f0:	e5d1c001 	ldrb	ip, [r1, #1]
  5218f4:	e1510002 	cmp	r1, r2
  5218f8:	e5523001 	ldrb	r3, [r2, #-1]
  5218fc:	e1a04002 	mov	r4, r2
  521900:	e1a05001 	mov	r5, r1
  521904:	e02c3003 	eor	r3, ip, r3
  521908:	e5423001 	strb	r3, [r2, #-1]
  52190c:	e5d1c001 	ldrb	ip, [r1, #1]
  521910:	e023300c 	eor	r3, r3, ip
  521914:	e5c13001 	strb	r3, [r1, #1]
  521918:	e552c001 	ldrb	ip, [r2, #-1]
  52191c:	e2411001 	sub	r1, r1, #1	; 0x1
  521920:	e023300c 	eor	r3, r3, ip
  521924:	e5423001 	strb	r3, [r2, #-1]
  521928:	e2822001 	add	r2, r2, #1	; 0x1
  52192c:	8affffef 	bhi	5218f0 <_ZN11ASpriteData5Frame4SwapEv+0x288>
  521930:	e3a03001 	mov	r3, #1	; 0x1
  521934:	e58d3004 	str	r3, [sp, #4]
  521938:	e3530000 	cmp	r3, #0	; 0x0
  52193c:	1a000010 	bne	521984 <_ZN11ASpriteData5Frame4SwapEv+0x31c>
  521940:	e280201a 	add	r2, r0, #26	; 0x1a
  521944:	e2803019 	add	r3, r0, #25	; 0x19
  521948:	e5d20001 	ldrb	r0, [r2, #1]
  52194c:	e1520003 	cmp	r2, r3
  521950:	e5531001 	ldrb	r1, [r3, #-1]
  521954:	e1a04002 	mov	r4, r2
  521958:	e0201001 	eor	r1, r0, r1
  52195c:	e5431001 	strb	r1, [r3, #-1]
  521960:	e5d20001 	ldrb	r0, [r2, #1]
  521964:	e0211000 	eor	r1, r1, r0
  521968:	e5c21001 	strb	r1, [r2, #1]
  52196c:	e5530001 	ldrb	r0, [r3, #-1]
  521970:	e2422001 	sub	r2, r2, #1	; 0x1
  521974:	e0211000 	eor	r1, r1, r0
  521978:	e5431001 	strb	r1, [r3, #-1]
  52197c:	e2833001 	add	r3, r3, #1	; 0x1
  521980:	8afffff0 	bhi	521948 <_ZN11ASpriteData5Frame4SwapEv+0x2e0>
  521984:	e28dd008 	add	sp, sp, #8	; 0x8
  521988:	e8bd0030 	pop	{r4, r5}
  52198c:	e12fff1e 	bx	lr

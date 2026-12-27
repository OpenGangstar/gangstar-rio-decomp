/* _ZN13GSMoviePlayerD1Ev
 * GSMoviePlayer::~GSMoviePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28856
 * Address: 0x005d87fc  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28856
 * Status: analysis listing
 */

005d87fc <_ZN13GSMoviePlayerD1Ev>:
  5d87fc:	e59f3064 	ldr	r3, [pc, #100]	; 5d8868 <_ZN13GSMoviePlayerD1Ev+0x6c>
  5d8800:	e59f1064 	ldr	r1, [pc, #100]	; 5d886c <_ZN13GSMoviePlayerD1Ev+0x70>
  5d8804:	e08f3003 	add	r3, pc, r3
  5d8808:	e59f2060 	ldr	r2, [pc, #96]	; 5d8870 <_ZN13GSMoviePlayerD1Ev+0x74>
  5d880c:	e92d4030 	push	{r4, r5, lr}
  5d8810:	e5905004 	ldr	r5, [r0, #4]
  5d8814:	e7931001 	ldr	r1, [r3, r1]
  5d8818:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5d881c:	e245500c 	sub	r5, r5, #12	; 0xc
  5d8820:	e7932002 	ldr	r2, [r3, r2]
  5d8824:	e1550001 	cmp	r5, r1
  5d8828:	e1a04000 	mov	r4, r0
  5d882c:	e2822008 	add	r2, r2, #8	; 0x8
  5d8830:	e5802000 	str	r2, [r0]
  5d8834:	1a000002 	bne	5d8844 <_ZN13GSMoviePlayerD1Ev+0x48>
  5d8838:	e1a00004 	mov	r0, r4
  5d883c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5d8840:	e8bd8030 	pop	{r4, r5, pc}
  5d8844:	e2850008 	add	r0, r5, #8	; 0x8
  5d8848:	e3e01000 	mvn	r1, #0	; 0x0
  5d884c:	eb1aada3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5d8850:	e3500000 	cmp	r0, #0	; 0x0
  5d8854:	cafffff7 	bgt	5d8838 <_ZN13GSMoviePlayerD1Ev+0x3c>
  5d8858:	e1a00005 	mov	r0, r5
  5d885c:	e28d1004 	add	r1, sp, #4	; 0x4
  5d8860:	eb1a55c3 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5d8864:	eafffff3 	b	5d8838 <_ZN13GSMoviePlayerD1Ev+0x3c>
  5d8868:	008acca0 	.word	0x008acca0
  5d886c:	00004b4c 	.word	0x00004b4c
  5d8870:	00000c4c 	.word	0x00000c4c

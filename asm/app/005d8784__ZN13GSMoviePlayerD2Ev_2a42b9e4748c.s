/* _ZN13GSMoviePlayerD2Ev
 * GSMoviePlayer::~GSMoviePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15046
 * Address: 0x005d8784  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15046
 * Status: analysis listing
 */

005d8784 <_ZN13GSMoviePlayerD2Ev>:
  5d8784:	e59f3064 	ldr	r3, [pc, #100]	; 5d87f0 <_ZN13GSMoviePlayerD2Ev+0x6c>
  5d8788:	e59f1064 	ldr	r1, [pc, #100]	; 5d87f4 <_ZN13GSMoviePlayerD2Ev+0x70>
  5d878c:	e08f3003 	add	r3, pc, r3
  5d8790:	e59f2060 	ldr	r2, [pc, #96]	; 5d87f8 <_ZN13GSMoviePlayerD2Ev+0x74>
  5d8794:	e92d4030 	push	{r4, r5, lr}
  5d8798:	e5905004 	ldr	r5, [r0, #4]
  5d879c:	e7931001 	ldr	r1, [r3, r1]
  5d87a0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5d87a4:	e245500c 	sub	r5, r5, #12	; 0xc
  5d87a8:	e7932002 	ldr	r2, [r3, r2]
  5d87ac:	e1550001 	cmp	r5, r1
  5d87b0:	e1a04000 	mov	r4, r0
  5d87b4:	e2822008 	add	r2, r2, #8	; 0x8
  5d87b8:	e5802000 	str	r2, [r0]
  5d87bc:	1a000002 	bne	5d87cc <_ZN13GSMoviePlayerD2Ev+0x48>
  5d87c0:	e1a00004 	mov	r0, r4
  5d87c4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5d87c8:	e8bd8030 	pop	{r4, r5, pc}
  5d87cc:	e2850008 	add	r0, r5, #8	; 0x8
  5d87d0:	e3e01000 	mvn	r1, #0	; 0x0
  5d87d4:	eb1aadc1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5d87d8:	e3500000 	cmp	r0, #0	; 0x0
  5d87dc:	cafffff7 	bgt	5d87c0 <_ZN13GSMoviePlayerD2Ev+0x3c>
  5d87e0:	e1a00005 	mov	r0, r5
  5d87e4:	e28d1004 	add	r1, sp, #4	; 0x4
  5d87e8:	eb1a55e1 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5d87ec:	eafffff3 	b	5d87c0 <_ZN13GSMoviePlayerD2Ev+0x3c>
  5d87f0:	008acd18 	.word	0x008acd18
  5d87f4:	00004b4c 	.word	0x00004b4c
  5d87f8:	00000c4c 	.word	0x00000c4c

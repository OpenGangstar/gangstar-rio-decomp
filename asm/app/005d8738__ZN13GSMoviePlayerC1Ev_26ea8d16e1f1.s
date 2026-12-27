/* _ZN13GSMoviePlayerC1Ev
 * GSMoviePlayer::GSMoviePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14299
 * Address: 0x005d8738  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14299
 * Status: analysis listing
 */

005d8738 <_ZN13GSMoviePlayerC1Ev>:
  5d8738:	e59f2038 	ldr	r2, [pc, #56]	; 5d8778 <_ZN13GSMoviePlayerC1Ev+0x40>
  5d873c:	e3a01000 	mov	r1, #0	; 0x0
  5d8740:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5d8744:	e59fc030 	ldr	ip, [pc, #48]	; 5d877c <_ZN13GSMoviePlayerC1Ev+0x44>
  5d8748:	e59f4030 	ldr	r4, [pc, #48]	; 5d8780 <_ZN13GSMoviePlayerC1Ev+0x48>
  5d874c:	e08f2002 	add	r2, pc, r2
  5d8750:	e5801010 	str	r1, [r0, #16]
  5d8754:	e792c00c 	ldr	ip, [r2, ip]
  5d8758:	e7924004 	ldr	r4, [r2, r4]
  5d875c:	e28cc00c 	add	ip, ip, #12	; 0xc
  5d8760:	e5801008 	str	r1, [r0, #8]
  5d8764:	e2844008 	add	r4, r4, #8	; 0x8
  5d8768:	e8801010 	stm	r0, {r4, ip}
  5d876c:	e5c0100c 	strb	r1, [r0, #12]
  5d8770:	e8bd0010 	pop	{r4}
  5d8774:	e12fff1e 	bx	lr
  5d8778:	008acd58 	.word	0x008acd58
  5d877c:	00004b4c 	.word	0x00004b4c
  5d8780:	00000c4c 	.word	0x00000c4c

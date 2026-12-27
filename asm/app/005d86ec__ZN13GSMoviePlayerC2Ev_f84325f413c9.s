/* _ZN13GSMoviePlayerC2Ev
 * GSMoviePlayer::GSMoviePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10523
 * Address: 0x005d86ec  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10523
 * Status: analysis listing
 */

005d86ec <_ZN13GSMoviePlayerC2Ev>:
  5d86ec:	e59f2038 	ldr	r2, [pc, #56]	; 5d872c <_ZN13GSMoviePlayerC2Ev+0x40>
  5d86f0:	e3a01000 	mov	r1, #0	; 0x0
  5d86f4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5d86f8:	e59fc030 	ldr	ip, [pc, #48]	; 5d8730 <_ZN13GSMoviePlayerC2Ev+0x44>
  5d86fc:	e59f4030 	ldr	r4, [pc, #48]	; 5d8734 <_ZN13GSMoviePlayerC2Ev+0x48>
  5d8700:	e08f2002 	add	r2, pc, r2
  5d8704:	e5801010 	str	r1, [r0, #16]
  5d8708:	e792c00c 	ldr	ip, [r2, ip]
  5d870c:	e7924004 	ldr	r4, [r2, r4]
  5d8710:	e28cc00c 	add	ip, ip, #12	; 0xc
  5d8714:	e5801008 	str	r1, [r0, #8]
  5d8718:	e2844008 	add	r4, r4, #8	; 0x8
  5d871c:	e8801010 	stm	r0, {r4, ip}
  5d8720:	e5c0100c 	strb	r1, [r0, #12]
  5d8724:	e8bd0010 	pop	{r4}
  5d8728:	e12fff1e 	bx	lr
  5d872c:	008acda4 	.word	0x008acda4
  5d8730:	00004b4c 	.word	0x00004b4c
  5d8734:	00000c4c 	.word	0x00000c4c

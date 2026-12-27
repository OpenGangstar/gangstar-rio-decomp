/* _Z23NativePopupReviewShowedRKN7gameswf12FunctionCallE
 * NativePopupReviewShowed(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2399
 * Address: 0x0059e66c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2399
 * Status: analysis listing
 */

0059e66c <_Z23NativePopupReviewShowedRKN7gameswf12FunctionCallE>:
  59e66c:	e92d4010 	push	{r4, lr}
  59e670:	e24dd018 	sub	sp, sp, #24	; 0x18
  59e674:	e5902000 	ldr	r2, [r0]
  59e678:	e3a00002 	mov	r0, #2	; 0x2
  59e67c:	e5cd0004 	strb	r0, [sp, #4]
  59e680:	e28d1010 	add	r1, sp, #16	; 0x10
  59e684:	e59f0040 	ldr	r0, [pc, #64]	; 59e6cc <_Z23NativePopupReviewShowedRKN7gameswf12FunctionCallE+0x60>
  59e688:	e28d4004 	add	r4, sp, #4	; 0x4
  59e68c:	e2843004 	add	r3, r4, #4	; 0x4
  59e690:	e79f0000 	ldr	r0, [pc, r0]
  59e694:	ed907a00 	flds	s14, [r0]
  59e698:	eeb87bc7 	fsitod	d7, s14
  59e69c:	e3a00000 	mov	r0, #0	; 0x0
  59e6a0:	e5cd0005 	strb	r0, [sp, #5]
  59e6a4:	ed8d7b04 	vstr	d7, [sp, #16]
  59e6a8:	e8910003 	ldm	r1, {r0, r1}
  59e6ac:	e8830003 	stm	r3, {r0, r1}
  59e6b0:	e1a00002 	mov	r0, r2
  59e6b4:	e1a01004 	mov	r1, r4
  59e6b8:	eb11e7a7 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59e6bc:	e1a00004 	mov	r0, r4
  59e6c0:	eb11e880 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e6c4:	e28dd018 	add	sp, sp, #24	; 0x18
  59e6c8:	e8bd8010 	pop	{r4, pc}
  59e6cc:	008e9cd4 	.word	0x008e9cd4

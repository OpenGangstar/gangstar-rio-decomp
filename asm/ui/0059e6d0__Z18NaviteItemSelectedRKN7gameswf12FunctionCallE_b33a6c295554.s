/* _Z18NaviteItemSelectedRKN7gameswf12FunctionCallE
 * NaviteItemSelected(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32888
 * Address: 0x0059e6d0  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32888
 * Status: analysis listing
 */

0059e6d0 <_Z18NaviteItemSelectedRKN7gameswf12FunctionCallE>:
  59e6d0:	e92d4010 	push	{r4, lr}
  59e6d4:	e24dd018 	sub	sp, sp, #24	; 0x18
  59e6d8:	e5902000 	ldr	r2, [r0]
  59e6dc:	e3a00002 	mov	r0, #2	; 0x2
  59e6e0:	e5cd0004 	strb	r0, [sp, #4]
  59e6e4:	e28d1010 	add	r1, sp, #16	; 0x10
  59e6e8:	e59f0040 	ldr	r0, [pc, #64]	; 59e730 <_Z18NaviteItemSelectedRKN7gameswf12FunctionCallE+0x60>
  59e6ec:	e28d4004 	add	r4, sp, #4	; 0x4
  59e6f0:	e2843004 	add	r3, r4, #4	; 0x4
  59e6f4:	e79f0000 	ldr	r0, [pc, r0]
  59e6f8:	ed907a00 	flds	s14, [r0]
  59e6fc:	eeb87bc7 	fsitod	d7, s14
  59e700:	e3a00000 	mov	r0, #0	; 0x0
  59e704:	e5cd0005 	strb	r0, [sp, #5]
  59e708:	ed8d7b04 	vstr	d7, [sp, #16]
  59e70c:	e8910003 	ldm	r1, {r0, r1}
  59e710:	e8830003 	stm	r3, {r0, r1}
  59e714:	e1a00002 	mov	r0, r2
  59e718:	e1a01004 	mov	r1, r4
  59e71c:	eb11e78e 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59e720:	e1a00004 	mov	r0, r4
  59e724:	eb11e867 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e728:	e28dd018 	add	sp, sp, #24	; 0x18
  59e72c:	e8bd8010 	pop	{r4, pc}
  59e730:	008ea960 	.word	0x008ea960

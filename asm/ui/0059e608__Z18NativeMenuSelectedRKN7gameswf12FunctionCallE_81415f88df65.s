/* _Z18NativeMenuSelectedRKN7gameswf12FunctionCallE
 * NativeMenuSelected(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16018
 * Address: 0x0059e608  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16018
 * Status: analysis listing
 */

0059e608 <_Z18NativeMenuSelectedRKN7gameswf12FunctionCallE>:
  59e608:	e92d4010 	push	{r4, lr}
  59e60c:	e24dd018 	sub	sp, sp, #24	; 0x18
  59e610:	e5902000 	ldr	r2, [r0]
  59e614:	e3a00002 	mov	r0, #2	; 0x2
  59e618:	e5cd0004 	strb	r0, [sp, #4]
  59e61c:	e28d1010 	add	r1, sp, #16	; 0x10
  59e620:	e59f0040 	ldr	r0, [pc, #64]	; 59e668 <_Z18NativeMenuSelectedRKN7gameswf12FunctionCallE+0x60>
  59e624:	e28d4004 	add	r4, sp, #4	; 0x4
  59e628:	e2843004 	add	r3, r4, #4	; 0x4
  59e62c:	e79f0000 	ldr	r0, [pc, r0]
  59e630:	ed907a00 	flds	s14, [r0]
  59e634:	eeb87bc7 	fsitod	d7, s14
  59e638:	e3a00000 	mov	r0, #0	; 0x0
  59e63c:	e5cd0005 	strb	r0, [sp, #5]
  59e640:	ed8d7b04 	vstr	d7, [sp, #16]
  59e644:	e8910003 	ldm	r1, {r0, r1}
  59e648:	e8830003 	stm	r3, {r0, r1}
  59e64c:	e1a00002 	mov	r0, r2
  59e650:	e1a01004 	mov	r1, r4
  59e654:	eb11e7c0 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59e658:	e1a00004 	mov	r0, r4
  59e65c:	eb11e899 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e660:	e28dd018 	add	sp, sp, #24	; 0x18
  59e664:	e8bd8010 	pop	{r4, pc}
  59e668:	008e7f04 	.word	0x008e7f04

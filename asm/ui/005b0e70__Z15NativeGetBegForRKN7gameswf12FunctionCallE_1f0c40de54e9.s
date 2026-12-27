/* _Z15NativeGetBegForRKN7gameswf12FunctionCallE
 * NativeGetBegFor(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33514
 * Address: 0x005b0e70  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33514
 * Status: analysis listing
 */

005b0e70 <_Z15NativeGetBegForRKN7gameswf12FunctionCallE>:
  5b0e70:	e92d4010 	push	{r4, lr}
  5b0e74:	e24dd018 	sub	sp, sp, #24	; 0x18
  5b0e78:	e5902000 	ldr	r2, [r0]
  5b0e7c:	e3a00002 	mov	r0, #2	; 0x2
  5b0e80:	e5cd0004 	strb	r0, [sp, #4]
  5b0e84:	e28d1010 	add	r1, sp, #16	; 0x10
  5b0e88:	e59f0040 	ldr	r0, [pc, #64]	; 5b0ed0 <_Z15NativeGetBegForRKN7gameswf12FunctionCallE+0x60>
  5b0e8c:	e28d4004 	add	r4, sp, #4	; 0x4
  5b0e90:	e2843004 	add	r3, r4, #4	; 0x4
  5b0e94:	e79f0000 	ldr	r0, [pc, r0]
  5b0e98:	ed907a00 	flds	s14, [r0]
  5b0e9c:	eeb87bc7 	fsitod	d7, s14
  5b0ea0:	e3a00000 	mov	r0, #0	; 0x0
  5b0ea4:	e5cd0005 	strb	r0, [sp, #5]
  5b0ea8:	ed8d7b04 	vstr	d7, [sp, #16]
  5b0eac:	e8910003 	ldm	r1, {r0, r1}
  5b0eb0:	e8830003 	stm	r3, {r0, r1}
  5b0eb4:	e1a00002 	mov	r0, r2
  5b0eb8:	e1a01004 	mov	r1, r4
  5b0ebc:	eb119da6 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b0ec0:	e1a00004 	mov	r0, r4
  5b0ec4:	eb119e7f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b0ec8:	e28dd018 	add	sp, sp, #24	; 0x18
  5b0ecc:	e8bd8010 	pop	{r4, pc}
  5b0ed0:	008d6cfc 	.word	0x008d6cfc

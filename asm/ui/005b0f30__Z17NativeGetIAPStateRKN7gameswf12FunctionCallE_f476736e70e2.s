/* _Z17NativeGetIAPStateRKN7gameswf12FunctionCallE
 * NativeGetIAPState(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24553
 * Address: 0x005b0f30  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24553
 * Status: analysis listing
 */

005b0f30 <_Z17NativeGetIAPStateRKN7gameswf12FunctionCallE>:
  5b0f30:	e92d4010 	push	{r4, lr}
  5b0f34:	e24dd018 	sub	sp, sp, #24	; 0x18
  5b0f38:	e5902000 	ldr	r2, [r0]
  5b0f3c:	e3a00002 	mov	r0, #2	; 0x2
  5b0f40:	e5cd0004 	strb	r0, [sp, #4]
  5b0f44:	e28d1010 	add	r1, sp, #16	; 0x10
  5b0f48:	e59f0040 	ldr	r0, [pc, #64]	; 5b0f90 <_Z17NativeGetIAPStateRKN7gameswf12FunctionCallE+0x60>
  5b0f4c:	e28d4004 	add	r4, sp, #4	; 0x4
  5b0f50:	e2843004 	add	r3, r4, #4	; 0x4
  5b0f54:	e79f0000 	ldr	r0, [pc, r0]
  5b0f58:	ed907a00 	flds	s14, [r0]
  5b0f5c:	eeb87bc7 	fsitod	d7, s14
  5b0f60:	e3a00000 	mov	r0, #0	; 0x0
  5b0f64:	e5cd0005 	strb	r0, [sp, #5]
  5b0f68:	ed8d7b04 	vstr	d7, [sp, #16]
  5b0f6c:	e8910003 	ldm	r1, {r0, r1}
  5b0f70:	e8830003 	stm	r3, {r0, r1}
  5b0f74:	e1a00002 	mov	r0, r2
  5b0f78:	e1a01004 	mov	r1, r4
  5b0f7c:	eb119d76 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b0f80:	e1a00004 	mov	r0, r4
  5b0f84:	eb119e4f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b0f88:	e28dd018 	add	sp, sp, #24	; 0x18
  5b0f8c:	e8bd8010 	pop	{r4, pc}
  5b0f90:	008d5ecc 	.word	0x008d5ecc

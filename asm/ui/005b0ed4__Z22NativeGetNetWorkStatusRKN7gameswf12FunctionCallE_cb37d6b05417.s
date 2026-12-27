/* _Z22NativeGetNetWorkStatusRKN7gameswf12FunctionCallE
 * NativeGetNetWorkStatus(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7709
 * Address: 0x005b0ed4  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7709
 * Status: analysis listing
 */

005b0ed4 <_Z22NativeGetNetWorkStatusRKN7gameswf12FunctionCallE>:
  5b0ed4:	e92d4030 	push	{r4, r5, lr}
  5b0ed8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5b0edc:	e5905000 	ldr	r5, [r0]
  5b0ee0:	ebf7046c 	bl	372098 <_ZN3glf19AndroidGetWifiStateEv>
  5b0ee4:	e28d2010 	add	r2, sp, #16	; 0x10
  5b0ee8:	e28d4004 	add	r4, sp, #4	; 0x4
  5b0eec:	e3a01002 	mov	r1, #2	; 0x2
  5b0ef0:	e5cd1004 	strb	r1, [sp, #4]
  5b0ef4:	e3a01000 	mov	r1, #0	; 0x0
  5b0ef8:	e5cd1005 	strb	r1, [sp, #5]
  5b0efc:	e2843004 	add	r3, r4, #4	; 0x4
  5b0f00:	ee060a90 	fmsr	s13, r0
  5b0f04:	eeb87be6 	fsitod	d7, s13
  5b0f08:	ed8d7b04 	vstr	d7, [sp, #16]
  5b0f0c:	e8920003 	ldm	r2, {r0, r1}
  5b0f10:	e8830003 	stm	r3, {r0, r1}
  5b0f14:	e1a00005 	mov	r0, r5
  5b0f18:	e1a01004 	mov	r1, r4
  5b0f1c:	eb119d8e 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b0f20:	e1a00004 	mov	r0, r4
  5b0f24:	eb119e67 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b0f28:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5b0f2c:	e8bd8030 	pop	{r4, r5, pc}

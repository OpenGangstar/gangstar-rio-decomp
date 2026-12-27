/* _Z18NativeShowPlaylistRKN7gameswf12FunctionCallE
 * NativeShowPlaylist(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35966
 * Address: 0x005b1618  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35966
 * Status: analysis listing
 */

005b1618 <_Z18NativeShowPlaylistRKN7gameswf12FunctionCallE>:
  5b1618:	e92d4010 	push	{r4, lr}
  5b161c:	e24dd010 	sub	sp, sp, #16	; 0x10
  5b1620:	e28d4004 	add	r4, sp, #4	; 0x4
  5b1624:	e5900000 	ldr	r0, [r0]
  5b1628:	e1a01004 	mov	r1, r4
  5b162c:	e3a03000 	mov	r3, #0	; 0x0
  5b1630:	e5cd3008 	strb	r3, [sp, #8]
  5b1634:	e5cd3005 	strb	r3, [sp, #5]
  5b1638:	e3a03001 	mov	r3, #1	; 0x1
  5b163c:	e5cd3004 	strb	r3, [sp, #4]
  5b1640:	eb119bc5 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b1644:	e1a00004 	mov	r0, r4
  5b1648:	eb119c9e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b164c:	e28dd010 	add	sp, sp, #16	; 0x10
  5b1650:	e8bd8010 	pop	{r4, pc}

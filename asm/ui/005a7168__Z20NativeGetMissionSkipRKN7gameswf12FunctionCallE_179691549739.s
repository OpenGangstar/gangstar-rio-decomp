/* _Z20NativeGetMissionSkipRKN7gameswf12FunctionCallE
 * NativeGetMissionSkip(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4786
 * Address: 0x005a7168  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4786
 * Status: analysis listing
 */

005a7168 <_Z20NativeGetMissionSkipRKN7gameswf12FunctionCallE>:
  5a7168:	e92d4070 	push	{r4, r5, r6, lr}
  5a716c:	e24dd018 	sub	sp, sp, #24	; 0x18
  5a7170:	e5905000 	ldr	r5, [r0]
  5a7174:	ebfae748 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a7178:	e28d4004 	add	r4, sp, #4	; 0x4
  5a717c:	e5906004 	ldr	r6, [r0, #4]
  5a7180:	e1a00006 	mov	r0, r6
  5a7184:	ebf7a608 	bl	3909ac <_ZN7Mission6decodeEv>
  5a7188:	ed967a0e 	flds	s14, [r6, #56]
  5a718c:	eeb87bc7 	fsitod	d7, s14
  5a7190:	e28d2010 	add	r2, sp, #16	; 0x10
  5a7194:	e3a01002 	mov	r1, #2	; 0x2
  5a7198:	e5cd1004 	strb	r1, [sp, #4]
  5a719c:	e3a01000 	mov	r1, #0	; 0x0
  5a71a0:	e5cd1005 	strb	r1, [sp, #5]
  5a71a4:	e2843004 	add	r3, r4, #4	; 0x4
  5a71a8:	ed8d7b04 	vstr	d7, [sp, #16]
  5a71ac:	e8920003 	ldm	r2, {r0, r1}
  5a71b0:	e8830003 	stm	r3, {r0, r1}
  5a71b4:	e1a00005 	mov	r0, r5
  5a71b8:	e1a01004 	mov	r1, r4
  5a71bc:	eb11c4e6 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a71c0:	e1a00004 	mov	r0, r4
  5a71c4:	eb11c5bf 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a71c8:	e28dd018 	add	sp, sp, #24	; 0x18
  5a71cc:	e8bd8070 	pop	{r4, r5, r6, pc}

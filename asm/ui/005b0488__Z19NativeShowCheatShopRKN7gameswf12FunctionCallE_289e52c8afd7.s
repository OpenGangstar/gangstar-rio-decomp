/* _Z19NativeShowCheatShopRKN7gameswf12FunctionCallE
 * NativeShowCheatShop(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29394
 * Address: 0x005b0488  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29394
 * Status: analysis listing
 */

005b0488 <_Z19NativeShowCheatShopRKN7gameswf12FunctionCallE>:
  5b0488:	e92d4030 	push	{r4, r5, lr}
  5b048c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5b0490:	e5905000 	ldr	r5, [r0]
  5b0494:	ebf7815c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b0498:	e28d4004 	add	r4, sp, #4	; 0x4
  5b049c:	e3a02001 	mov	r2, #1	; 0x1
  5b04a0:	e1a01004 	mov	r1, r4
  5b04a4:	e59030e4 	ldr	r3, [r0, #228]
  5b04a8:	e1a00005 	mov	r0, r5
  5b04ac:	e5cd2004 	strb	r2, [sp, #4]
  5b04b0:	e3a02000 	mov	r2, #0	; 0x0
  5b04b4:	e3530004 	cmp	r3, #4	; 0x4
  5b04b8:	13a03000 	movne	r3, #0	; 0x0
  5b04bc:	03a03001 	moveq	r3, #1	; 0x1
  5b04c0:	e5cd2005 	strb	r2, [sp, #5]
  5b04c4:	e5cd3008 	strb	r3, [sp, #8]
  5b04c8:	eb11a023 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b04cc:	e1a00004 	mov	r0, r4
  5b04d0:	eb11a0fc 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b04d4:	e28dd014 	add	sp, sp, #20	; 0x14
  5b04d8:	e8bd8030 	pop	{r4, r5, pc}

/* _Z17NativeIsPopupShowRKN7gameswf12FunctionCallE
 * NativeIsPopupShow(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36248
 * Address: 0x005a0028  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36248
 * Status: analysis listing
 */

005a0028 <_Z17NativeIsPopupShowRKN7gameswf12FunctionCallE>:
  5a0028:	e92d4010 	push	{r4, lr}
  5a002c:	e24dd010 	sub	sp, sp, #16	; 0x10
  5a0030:	e5900000 	ldr	r0, [r0]
  5a0034:	e3a03001 	mov	r3, #1	; 0x1
  5a0038:	e5cd3004 	strb	r3, [sp, #4]
  5a003c:	e28d4004 	add	r4, sp, #4	; 0x4
  5a0040:	e59f3028 	ldr	r3, [pc, #40]	; 5a0070 <_Z17NativeIsPopupShowRKN7gameswf12FunctionCallE+0x48>
  5a0044:	e1a01004 	mov	r1, r4
  5a0048:	e3a02000 	mov	r2, #0	; 0x0
  5a004c:	e5cd2005 	strb	r2, [sp, #5]
  5a0050:	e79f3003 	ldr	r3, [pc, r3]
  5a0054:	e5d33000 	ldrb	r3, [r3]
  5a0058:	e5cd3008 	strb	r3, [sp, #8]
  5a005c:	eb11e13e 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a0060:	e1a00004 	mov	r0, r4
  5a0064:	eb11e217 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a0068:	e28dd010 	add	sp, sp, #16	; 0x10
  5a006c:	e8bd8010 	pop	{r4, pc}
  5a0070:	008e9654 	.word	0x008e9654

/* _Z30NativeIsGangster4ButtonEnabledRKN7gameswf12FunctionCallE
 * NativeIsGangster4ButtonEnabled(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5063
 * Address: 0x0059f0a4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5063
 * Status: analysis listing
 */

0059f0a4 <_Z30NativeIsGangster4ButtonEnabledRKN7gameswf12FunctionCallE>:
  59f0a4:	e59f3048 	ldr	r3, [pc, #72]	; 59f0f4 <_Z30NativeIsGangster4ButtonEnabledRKN7gameswf12FunctionCallE+0x50>
  59f0a8:	e92d4030 	push	{r4, r5, lr}
  59f0ac:	e79f3003 	ldr	r3, [pc, r3]
  59f0b0:	e24dd014 	sub	sp, sp, #20	; 0x14
  59f0b4:	e5905000 	ldr	r5, [r0]
  59f0b8:	e5930000 	ldr	r0, [r3]
  59f0bc:	e28d4004 	add	r4, sp, #4	; 0x4
  59f0c0:	ebf7ca24 	bl	391958 <_ZN11Application25getGangster4ButtonEnabledEv>
  59f0c4:	e1a01004 	mov	r1, r4
  59f0c8:	e3a03001 	mov	r3, #1	; 0x1
  59f0cc:	e5cd3004 	strb	r3, [sp, #4]
  59f0d0:	e3a03000 	mov	r3, #0	; 0x0
  59f0d4:	e5cd3005 	strb	r3, [sp, #5]
  59f0d8:	e5cd0008 	strb	r0, [sp, #8]
  59f0dc:	e1a00005 	mov	r0, r5
  59f0e0:	eb11e51d 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59f0e4:	e1a00004 	mov	r0, r4
  59f0e8:	eb11e5f6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59f0ec:	e28dd014 	add	sp, sp, #20	; 0x14
  59f0f0:	e8bd8030 	pop	{r4, r5, pc}
  59f0f4:	008eabd8 	.word	0x008eabd8

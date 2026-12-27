/* _Z32NativeInGameMenuAccessToDevCheatRKN7gameswf12FunctionCallE
 * NativeInGameMenuAccessToDevCheat(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33381
 * Address: 0x005a4600  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33381
 * Status: analysis listing
 */

005a4600 <_Z32NativeInGameMenuAccessToDevCheatRKN7gameswf12FunctionCallE>:
  5a4600:	e92d4010 	push	{r4, lr}
  5a4604:	e24dd010 	sub	sp, sp, #16	; 0x10
  5a4608:	e5900000 	ldr	r0, [r0]
  5a460c:	e3a03001 	mov	r3, #1	; 0x1
  5a4610:	e5cd3004 	strb	r3, [sp, #4]
  5a4614:	e28d4004 	add	r4, sp, #4	; 0x4
  5a4618:	e59f3028 	ldr	r3, [pc, #40]	; 5a4648 <_Z32NativeInGameMenuAccessToDevCheatRKN7gameswf12FunctionCallE+0x48>
  5a461c:	e1a01004 	mov	r1, r4
  5a4620:	e3a02000 	mov	r2, #0	; 0x0
  5a4624:	e5cd2005 	strb	r2, [sp, #5]
  5a4628:	e79f3003 	ldr	r3, [pc, r3]
  5a462c:	e5d33000 	ldrb	r3, [r3]
  5a4630:	e5cd3008 	strb	r3, [sp, #8]
  5a4634:	eb11cfc8 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a4638:	e1a00004 	mov	r0, r4
  5a463c:	eb11d0a1 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a4640:	e28dd010 	add	sp, sp, #16	; 0x10
  5a4644:	e8bd8010 	pop	{r4, pc}
  5a4648:	008e4a1c 	.word	0x008e4a1c

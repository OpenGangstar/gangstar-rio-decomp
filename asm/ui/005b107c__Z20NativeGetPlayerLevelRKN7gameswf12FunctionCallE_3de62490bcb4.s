/* _Z20NativeGetPlayerLevelRKN7gameswf12FunctionCallE
 * NativeGetPlayerLevel(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30101
 * Address: 0x005b107c  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30101
 * Status: analysis listing
 */

005b107c <_Z20NativeGetPlayerLevelRKN7gameswf12FunctionCallE>:
  5b107c:	e92d4010 	push	{r4, lr}
  5b1080:	e5902000 	ldr	r2, [r0]
  5b1084:	e59f0058 	ldr	r0, [pc, #88]	; 5b10e4 <_Z20NativeGetPlayerLevelRKN7gameswf12FunctionCallE+0x68>
  5b1088:	e24dd018 	sub	sp, sp, #24	; 0x18
  5b108c:	e28d1010 	add	r1, sp, #16	; 0x10
  5b1090:	e28d4004 	add	r4, sp, #4	; 0x4
  5b1094:	e79f0000 	ldr	r0, [pc, r0]
  5b1098:	e2843004 	add	r3, r4, #4	; 0x4
  5b109c:	e5900000 	ldr	r0, [r0]
  5b10a0:	e590067c 	ldr	r0, [r0, #1660]
  5b10a4:	ee070a10 	fmsr	s14, r0
  5b10a8:	eeb87bc7 	fsitod	d7, s14
  5b10ac:	e3a00002 	mov	r0, #2	; 0x2
  5b10b0:	e5cd0004 	strb	r0, [sp, #4]
  5b10b4:	e3a00000 	mov	r0, #0	; 0x0
  5b10b8:	e5cd0005 	strb	r0, [sp, #5]
  5b10bc:	ed8d7b04 	vstr	d7, [sp, #16]
  5b10c0:	e8910003 	ldm	r1, {r0, r1}
  5b10c4:	e8830003 	stm	r3, {r0, r1}
  5b10c8:	e1a00002 	mov	r0, r2
  5b10cc:	e1a01004 	mov	r1, r4
  5b10d0:	eb119d21 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b10d4:	e1a00004 	mov	r0, r4
  5b10d8:	eb119dfa 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b10dc:	e28dd018 	add	sp, sp, #24	; 0x18
  5b10e0:	e8bd8010 	pop	{r4, pc}
  5b10e4:	008d7b58 	.word	0x008d7b58

/* _Z17NativeShowLevelUpRKN7gameswf12FunctionCallE
 * NativeShowLevelUp(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13901
 * Address: 0x005aabf0  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13901
 * Status: analysis listing
 */

005aabf0 <_Z17NativeShowLevelUpRKN7gameswf12FunctionCallE>:
  5aabf0:	e59f304c 	ldr	r3, [pc, #76]	; 5aac44 <_Z17NativeShowLevelUpRKN7gameswf12FunctionCallE+0x54>
  5aabf4:	e3a02001 	mov	r2, #1	; 0x1
  5aabf8:	e92d4070 	push	{r4, r5, r6, lr}
  5aabfc:	e79f5003 	ldr	r5, [pc, r3]
  5aac00:	e24dd010 	sub	sp, sp, #16	; 0x10
  5aac04:	e5900000 	ldr	r0, [r0]
  5aac08:	e5953000 	ldr	r3, [r5]
  5aac0c:	e28d6004 	add	r6, sp, #4	; 0x4
  5aac10:	e1a01006 	mov	r1, r6
  5aac14:	e3a04000 	mov	r4, #0	; 0x0
  5aac18:	e5d33bb0 	ldrb	r3, [r3, #2992]
  5aac1c:	e5cd2004 	strb	r2, [sp, #4]
  5aac20:	e5cd4005 	strb	r4, [sp, #5]
  5aac24:	e5cd3008 	strb	r3, [sp, #8]
  5aac28:	eb11b64b 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5aac2c:	e1a00006 	mov	r0, r6
  5aac30:	eb11b724 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aac34:	e5953000 	ldr	r3, [r5]
  5aac38:	e5c34bb0 	strb	r4, [r3, #2992]
  5aac3c:	e28dd010 	add	sp, sp, #16	; 0x10
  5aac40:	e8bd8070 	pop	{r4, r5, r6, pc}
  5aac44:	008ddff0 	.word	0x008ddff0

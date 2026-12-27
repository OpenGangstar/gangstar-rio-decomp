/* _Z22NativeGetCurrentWeaponRKN7gameswf12FunctionCallE
 * NativeGetCurrentWeapon(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22753
 * Address: 0x005ac4c4  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22753
 * Status: analysis listing
 */

005ac4c4 <_Z22NativeGetCurrentWeaponRKN7gameswf12FunctionCallE>:
  5ac4c4:	e59f3074 	ldr	r3, [pc, #116]	; 5ac540 <_Z22NativeGetCurrentWeaponRKN7gameswf12FunctionCallE+0x7c>
  5ac4c8:	e92d4030 	push	{r4, r5, lr}
  5ac4cc:	e79f3003 	ldr	r3, [pc, r3]
  5ac4d0:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5ac4d4:	e1a05000 	mov	r5, r0
  5ac4d8:	e5933000 	ldr	r3, [r3]
  5ac4dc:	e28d4004 	add	r4, sp, #4	; 0x4
  5ac4e0:	e1a00003 	mov	r0, r3
  5ac4e4:	e5933000 	ldr	r3, [r3]
  5ac4e8:	e1a0e00f 	mov	lr, pc
  5ac4ec:	e593f164 	ldr	pc, [r3, #356]
  5ac4f0:	ebfa7609 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  5ac4f4:	e28d1010 	add	r1, sp, #16	; 0x10
  5ac4f8:	e5952000 	ldr	r2, [r5]
  5ac4fc:	e3a0c002 	mov	ip, #2	; 0x2
  5ac500:	e5cdc004 	strb	ip, [sp, #4]
  5ac504:	e3a0c000 	mov	ip, #0	; 0x0
  5ac508:	e5cdc005 	strb	ip, [sp, #5]
  5ac50c:	e2843004 	add	r3, r4, #4	; 0x4
  5ac510:	ee060a90 	fmsr	s13, r0
  5ac514:	eeb87be6 	fsitod	d7, s13
  5ac518:	ed8d7b04 	vstr	d7, [sp, #16]
  5ac51c:	e8910003 	ldm	r1, {r0, r1}
  5ac520:	e8830003 	stm	r3, {r0, r1}
  5ac524:	e1a00002 	mov	r0, r2
  5ac528:	e1a01004 	mov	r1, r4
  5ac52c:	eb11b00a 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5ac530:	e1a00004 	mov	r0, r4
  5ac534:	eb11b0e3 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ac538:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5ac53c:	e8bd8030 	pop	{r4, r5, pc}
  5ac540:	008dc720 	.word	0x008dc720

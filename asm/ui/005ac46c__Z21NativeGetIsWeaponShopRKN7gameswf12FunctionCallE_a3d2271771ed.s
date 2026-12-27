/* _Z21NativeGetIsWeaponShopRKN7gameswf12FunctionCallE
 * NativeGetIsWeaponShop(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19829
 * Address: 0x005ac46c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19829
 * Status: analysis listing
 */

005ac46c <_Z21NativeGetIsWeaponShopRKN7gameswf12FunctionCallE>:
  5ac46c:	e92d4030 	push	{r4, r5, lr}
  5ac470:	e24dd014 	sub	sp, sp, #20	; 0x14
  5ac474:	e1a05000 	mov	r5, r0
  5ac478:	ebf79297 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5ac47c:	eb001a2f 	bl	5b2d40 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v>
  5ac480:	e3a02001 	mov	r2, #1	; 0x1
  5ac484:	e1a04000 	mov	r4, r0
  5ac488:	e5950000 	ldr	r0, [r5]
  5ac48c:	e28d5004 	add	r5, sp, #4	; 0x4
  5ac490:	e5d4300c 	ldrb	r3, [r4, #12]
  5ac494:	e1a01005 	mov	r1, r5
  5ac498:	e5cd2004 	strb	r2, [sp, #4]
  5ac49c:	e5cd3008 	strb	r3, [sp, #8]
  5ac4a0:	e3a03000 	mov	r3, #0	; 0x0
  5ac4a4:	e5cd3005 	strb	r3, [sp, #5]
  5ac4a8:	eb11b02b 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5ac4ac:	e1a00005 	mov	r0, r5
  5ac4b0:	eb11b104 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ac4b4:	e1a00004 	mov	r0, r4
  5ac4b8:	ebf8724e 	bl	3c8df8 <_ZN16GSWeaponShopMenu17clearSelectedItemEv>
  5ac4bc:	e28dd014 	add	sp, sp, #20	; 0x14
  5ac4c0:	e8bd8030 	pop	{r4, r5, pc}

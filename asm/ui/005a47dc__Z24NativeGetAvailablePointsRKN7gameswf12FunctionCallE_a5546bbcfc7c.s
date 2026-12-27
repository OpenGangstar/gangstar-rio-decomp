/* _Z24NativeGetAvailablePointsRKN7gameswf12FunctionCallE
 * NativeGetAvailablePoints(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32307
 * Address: 0x005a47dc  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32307
 * Status: analysis listing
 */

005a47dc <_Z24NativeGetAvailablePointsRKN7gameswf12FunctionCallE>:
  5a47dc:	e59f3068 	ldr	r3, [pc, #104]	; 5a484c <_Z24NativeGetAvailablePointsRKN7gameswf12FunctionCallE+0x70>
  5a47e0:	e92d4030 	push	{r4, r5, lr}
  5a47e4:	e79f3003 	ldr	r3, [pc, r3]
  5a47e8:	e5905000 	ldr	r5, [r0]
  5a47ec:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5a47f0:	e5930000 	ldr	r0, [r3]
  5a47f4:	e28d4004 	add	r4, sp, #4	; 0x4
  5a47f8:	e3500000 	cmp	r0, #0	; 0x0
  5a47fc:	12800eb1 	addne	r0, r0, #2832	; 0xb10
  5a4800:	ebfc95b7 	bl	4c9ee4 <_ZN6Skills23GetAvailableSkillPointsEv>
  5a4804:	e28d2010 	add	r2, sp, #16	; 0x10
  5a4808:	e3a01002 	mov	r1, #2	; 0x2
  5a480c:	e5cd1004 	strb	r1, [sp, #4]
  5a4810:	e3a01000 	mov	r1, #0	; 0x0
  5a4814:	e5cd1005 	strb	r1, [sp, #5]
  5a4818:	e2843004 	add	r3, r4, #4	; 0x4
  5a481c:	ee060a90 	fmsr	s13, r0
  5a4820:	eeb87be6 	fsitod	d7, s13
  5a4824:	ed8d7b04 	vstr	d7, [sp, #16]
  5a4828:	e8920003 	ldm	r2, {r0, r1}
  5a482c:	e8830003 	stm	r3, {r0, r1}
  5a4830:	e1a00005 	mov	r0, r5
  5a4834:	e1a01004 	mov	r1, r4
  5a4838:	eb11cf47 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a483c:	e1a00004 	mov	r0, r4
  5a4840:	eb11d020 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a4844:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5a4848:	e8bd8030 	pop	{r4, r5, pc}
  5a484c:	008e4408 	.word	0x008e4408

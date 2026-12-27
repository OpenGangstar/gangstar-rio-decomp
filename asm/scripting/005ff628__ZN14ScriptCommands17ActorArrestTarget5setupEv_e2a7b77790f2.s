/* _ZN14ScriptCommands17ActorArrestTarget5setupEv
 * ScriptCommands::ActorArrestTarget::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13041
 * Address: 0x005ff628  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13041
 * Status: analysis listing
 */

005ff628 <_ZN14ScriptCommands17ActorArrestTarget5setupEv>:
  5ff628:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  5ff62c:	e2801010 	add	r1, r0, #16	; 0x10
  5ff630:	e5900004 	ldr	r0, [r0, #4]
  5ff634:	ebfa0d10 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5ff638:	e2504000 	subs	r4, r0, #0	; 0x0
  5ff63c:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  5ff640:	e5943960 	ldr	r3, [r4, #2400]
  5ff644:	e3530000 	cmp	r3, #0	; 0x0
  5ff648:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  5ff64c:	e593204c 	ldr	r2, [r3, #76]
  5ff650:	e3a06002 	mov	r6, #2	; 0x2
  5ff654:	e3a07000 	mov	r7, #0	; 0x0
  5ff658:	e1c281d8 	ldrd	r8, [r2, #24]
  5ff65c:	e0080006 	and	r0, r8, r6
  5ff660:	e0091007 	and	r1, r9, r7
  5ff664:	e1902001 	orrs	r2, r0, r1
  5ff668:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  5ff66c:	e1a00003 	mov	r0, r3
  5ff670:	e3a01001 	mov	r1, #1	; 0x1
  5ff674:	e5933000 	ldr	r3, [r3]
  5ff678:	e1a0e00f 	mov	lr, pc
  5ff67c:	e593f204 	ldr	pc, [r3, #516]
  5ff680:	e1a00004 	mov	r0, r4
  5ff684:	e5943000 	ldr	r3, [r4]
  5ff688:	e3a0100e 	mov	r1, #14	; 0xe
  5ff68c:	e1a0e00f 	mov	lr, pc
  5ff690:	e593f0d8 	ldr	pc, [r3, #216]
  5ff694:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}

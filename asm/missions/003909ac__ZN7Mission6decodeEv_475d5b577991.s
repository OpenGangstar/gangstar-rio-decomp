/* _ZN7Mission6decodeEv
 * Mission::decode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9946
 * Address: 0x003909ac  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 9946
 * Status: analysis listing
 */

003909ac <_ZN7Mission6decodeEv>:
  3909ac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3909b0:	e5905004 	ldr	r5, [r0, #4]
  3909b4:	e1a04000 	mov	r4, r0
  3909b8:	e5900008 	ldr	r0, [r0, #8]
  3909bc:	e1a01005 	mov	r1, r5
  3909c0:	ebffc2da 	bl	381530 <__aeabi_idiv>
  3909c4:	e1a01005 	mov	r1, r5
  3909c8:	e1a07000 	mov	r7, r0
  3909cc:	e594000c 	ldr	r0, [r4, #12]
  3909d0:	ebffc2d6 	bl	381530 <__aeabi_idiv>
  3909d4:	e1a01005 	mov	r1, r5
  3909d8:	e1a06000 	mov	r6, r0
  3909dc:	e5940010 	ldr	r0, [r4, #16]
  3909e0:	ebffc2d2 	bl	381530 <__aeabi_idiv>
  3909e4:	e594302c 	ldr	r3, [r4, #44]
  3909e8:	e1530007 	cmp	r3, r7
  3909ec:	e5943034 	ldr	r3, [r4, #52]
  3909f0:	1584702c 	strne	r7, [r4, #44]
  3909f4:	e1530006 	cmp	r3, r6
  3909f8:	e5943038 	ldr	r3, [r4, #56]
  3909fc:	15846034 	strne	r6, [r4, #52]
  390a00:	e1530000 	cmp	r3, r0
  390a04:	15840038 	strne	r0, [r4, #56]
  390a08:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

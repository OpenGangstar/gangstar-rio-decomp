/* _ZN6Player6decodeEv
 * Player::decode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35171
 * Address: 0x004b53d4  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 35171
 * Status: analysis listing
 */

004b53d4 <_ZN6Player6decodeEv>:
  4b53d4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b53d8:	e5905b74 	ldr	r5, [r0, #2932]
  4b53dc:	e1a04000 	mov	r4, r0
  4b53e0:	e5900b78 	ldr	r0, [r0, #2936]
  4b53e4:	e1a01005 	mov	r1, r5
  4b53e8:	ebfb3050 	bl	381530 <__aeabi_idiv>
  4b53ec:	e1a01005 	mov	r1, r5
  4b53f0:	e1a07000 	mov	r7, r0
  4b53f4:	e5940b7c 	ldr	r0, [r4, #2940]
  4b53f8:	ebfb304c 	bl	381530 <__aeabi_idiv>
  4b53fc:	e1a01005 	mov	r1, r5
  4b5400:	e1a06000 	mov	r6, r0
  4b5404:	e5940b80 	ldr	r0, [r4, #2944]
  4b5408:	ebfb3048 	bl	381530 <__aeabi_idiv>
  4b540c:	e5943c10 	ldr	r3, [r4, #3088]
  4b5410:	e1530007 	cmp	r3, r7
  4b5414:	e5943c18 	ldr	r3, [r4, #3096]
  4b5418:	15847c10 	strne	r7, [r4, #3088]
  4b541c:	e1530006 	cmp	r3, r6
  4b5420:	e5943b3c 	ldr	r3, [r4, #2876]
  4b5424:	15846c18 	strne	r6, [r4, #3096]
  4b5428:	e1530000 	cmp	r3, r0
  4b542c:	15840b3c 	strne	r0, [r4, #2876]
  4b5430:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

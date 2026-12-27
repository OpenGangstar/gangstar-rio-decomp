/* _ZN20NPCRoundRobinManager6RemoveEP9Character
 * NPCRoundRobinManager::Remove(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20593
 * Address: 0x004ab7b0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCRoundRobinManager; source candidate from embedded path
 * Source file candidate: NPCRoundRobinManager.cpp
 * Section: .text
 * Alias symbol indices: 20593
 * Status: analysis listing
 */

004ab7b0 <_ZN20NPCRoundRobinManager6RemoveEP9Character>:
  4ab7b0:	e92d4010 	push	{r4, lr}
  4ab7b4:	e5904000 	ldr	r4, [r0]
  4ab7b8:	ea000003 	b	4ab7cc <_ZN20NPCRoundRobinManager6RemoveEP9Character+0x1c>
  4ab7bc:	e5943008 	ldr	r3, [r4, #8]
  4ab7c0:	e1530001 	cmp	r3, r1
  4ab7c4:	0a000003 	beq	4ab7d8 <_ZN20NPCRoundRobinManager6RemoveEP9Character+0x28>
  4ab7c8:	e5944000 	ldr	r4, [r4]
  4ab7cc:	e1500004 	cmp	r0, r4
  4ab7d0:	1afffff9 	bne	4ab7bc <_ZN20NPCRoundRobinManager6RemoveEP9Character+0xc>
  4ab7d4:	e8bd8010 	pop	{r4, pc}
  4ab7d8:	e5903008 	ldr	r3, [r0, #8]
  4ab7dc:	e1530004 	cmp	r3, r4
  4ab7e0:	05943000 	ldreq	r3, [r4]
  4ab7e4:	05803008 	streq	r3, [r0, #8]
  4ab7e8:	e1a00004 	mov	r0, r4
  4ab7ec:	eb1e3f11 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  4ab7f0:	e1a00004 	mov	r0, r4
  4ab7f4:	e8bd4010 	pop	{r4, lr}
  4ab7f8:	eafb8399 	b	38c664 <_ZdlPv>

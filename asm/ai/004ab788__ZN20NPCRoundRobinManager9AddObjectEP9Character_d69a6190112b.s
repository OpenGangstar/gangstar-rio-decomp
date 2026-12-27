/* _ZN20NPCRoundRobinManager9AddObjectEP9Character
 * NPCRoundRobinManager::AddObject(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7498
 * Address: 0x004ab788  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCRoundRobinManager; source candidate from embedded path
 * Source file candidate: NPCRoundRobinManager.cpp
 * Section: .text
 * Alias symbol indices: 7498
 * Status: analysis listing
 */

004ab788 <_ZN20NPCRoundRobinManager9AddObjectEP9Character>:
  4ab788:	e92d4070 	push	{r4, r5, r6, lr}
  4ab78c:	e1a04000 	mov	r4, r0
  4ab790:	e3a0000c 	mov	r0, #12	; 0xc
  4ab794:	e1a05001 	mov	r5, r1
  4ab798:	ebfb83af 	bl	38c65c <_Znwj>
  4ab79c:	e1a01004 	mov	r1, r4
  4ab7a0:	e3700008 	cmn	r0, #8	; 0x8
  4ab7a4:	15805008 	strne	r5, [r0, #8]
  4ab7a8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4ab7ac:	ea1e3f1b 	b	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>

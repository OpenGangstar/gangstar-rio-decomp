/* _ZN20NPCRoundRobinManagerC2Ev
 * NPCRoundRobinManager::NPCRoundRobinManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1509
 * Address: 0x004ab65c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCRoundRobinManager; source candidate from embedded path
 * Source file candidate: NPCRoundRobinManager.cpp
 * Section: .text
 * Alias symbol indices: 1509
 * Status: analysis listing
 */

004ab65c <_ZN20NPCRoundRobinManagerC2Ev>:
  4ab65c:	e92d4010 	push	{r4, lr}
  4ab660:	e1a04000 	mov	r4, r0
  4ab664:	e5840000 	str	r0, [r4]
  4ab668:	e5840004 	str	r0, [r4, #4]
  4ab66c:	e5840008 	str	r0, [r4, #8]
  4ab670:	eb000061 	bl	4ab7fc <_ZN20NPCRoundRobinManager16UpdatePropertiesEv>
  4ab674:	e1a00004 	mov	r0, r4
  4ab678:	e8bd8010 	pop	{r4, pc}

/* _ZN20NPCRoundRobinManagerC1Ev
 * NPCRoundRobinManager::NPCRoundRobinManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26556
 * Address: 0x004ab67c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCRoundRobinManager; source candidate from embedded path
 * Source file candidate: NPCRoundRobinManager.cpp
 * Section: .text
 * Alias symbol indices: 26556
 * Status: analysis listing
 */

004ab67c <_ZN20NPCRoundRobinManagerC1Ev>:
  4ab67c:	e92d4010 	push	{r4, lr}
  4ab680:	e1a04000 	mov	r4, r0
  4ab684:	e5840000 	str	r0, [r4]
  4ab688:	e5840004 	str	r0, [r4, #4]
  4ab68c:	e5840008 	str	r0, [r4, #8]
  4ab690:	eb000059 	bl	4ab7fc <_ZN20NPCRoundRobinManager16UpdatePropertiesEv>
  4ab694:	e1a00004 	mov	r0, r4
  4ab698:	e8bd8010 	pop	{r4, pc}

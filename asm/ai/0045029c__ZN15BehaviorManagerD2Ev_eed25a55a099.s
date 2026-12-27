/* _ZN15BehaviorManagerD2Ev
 * BehaviorManager::~BehaviorManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12
 * Address: 0x0045029c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager; source candidate from embedded path
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Alias symbol indices: 12
 * Status: analysis listing
 */

0045029c <_ZN15BehaviorManagerD2Ev>:
  45029c:	e92d4010 	push	{r4, lr}
  4502a0:	e1a04000 	mov	r4, r0
  4502a4:	eb000095 	bl	450500 <_ZN15BehaviorManager6unloadEv>
  4502a8:	e1a00004 	mov	r0, r4
  4502ac:	e8bd8010 	pop	{r4, pc}

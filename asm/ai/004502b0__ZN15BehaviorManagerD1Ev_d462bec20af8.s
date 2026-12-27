/* _ZN15BehaviorManagerD1Ev
 * BehaviorManager::~BehaviorManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1808
 * Address: 0x004502b0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager; source candidate from embedded path
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Alias symbol indices: 1808
 * Status: analysis listing
 */

004502b0 <_ZN15BehaviorManagerD1Ev>:
  4502b0:	e92d4010 	push	{r4, lr}
  4502b4:	e1a04000 	mov	r4, r0
  4502b8:	eb000090 	bl	450500 <_ZN15BehaviorManager6unloadEv>
  4502bc:	e1a00004 	mov	r0, r4
  4502c0:	e8bd8010 	pop	{r4, pc}

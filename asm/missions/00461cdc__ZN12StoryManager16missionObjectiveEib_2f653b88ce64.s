/* _ZN12StoryManager16missionObjectiveEib
 * StoryManager::missionObjective(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25162
 * Address: 0x00461cdc  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 25162
 * Status: analysis listing
 */

00461cdc <_ZN12StoryManager16missionObjectiveEib>:
  461cdc:	e5900004 	ldr	r0, [r0, #4]
  461ce0:	e3500000 	cmp	r0, #0	; 0x0
  461ce4:	012fff1e 	bxeq	lr
  461ce8:	ea05a745 	b	5cba04 <_ZN7Mission9objectiveEib>

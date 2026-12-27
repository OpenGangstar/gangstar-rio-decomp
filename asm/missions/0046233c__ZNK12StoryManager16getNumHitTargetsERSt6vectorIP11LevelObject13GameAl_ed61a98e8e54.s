/* _ZNK12StoryManager16getNumHitTargetsERSt6vectorIP11LevelObject13GameAllocatorIS2_EE
 * StoryManager::getNumHitTargets(std::vector<LevelObject*, GameAllocator<LevelObject*> >&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23283
 * Address: 0x0046233c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 23283
 * Status: analysis listing
 */

0046233c <_ZNK12StoryManager16getNumHitTargetsERSt6vectorIP11LevelObject13GameAllocatorIS2_EE>:
  46233c:	e5913000 	ldr	r3, [r1]
  462340:	e5910004 	ldr	r0, [r1, #4]
  462344:	e0630000 	rsb	r0, r3, r0
  462348:	e1a00140 	asr	r0, r0, #2
  46234c:	e12fff1e 	bx	lr

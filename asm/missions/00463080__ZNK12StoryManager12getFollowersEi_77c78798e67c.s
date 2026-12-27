/* _ZNK12StoryManager12getFollowersEi
 * StoryManager::getFollowers(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10069
 * Address: 0x00463080  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 10069
 * Status: analysis listing
 */

00463080 <_ZNK12StoryManager12getFollowersEi>:
  463080:	e92d4010 	push	{r4, lr}
  463084:	e0822082 	add	r2, r2, r2, lsl #1
  463088:	e5911030 	ldr	r1, [r1, #48]
  46308c:	e1a04000 	mov	r4, r0
  463090:	e0811102 	add	r1, r1, r2, lsl #2
  463094:	ebfe4993 	bl	3f56e8 <_ZNSt6vectorIi13GameAllocatorIiEEC1ERKS2_>
  463098:	e1a00004 	mov	r0, r4
  46309c:	e8bd8010 	pop	{r4, pc}

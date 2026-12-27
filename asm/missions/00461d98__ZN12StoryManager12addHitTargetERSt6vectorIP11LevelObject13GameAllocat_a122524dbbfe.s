/* _ZN12StoryManager12addHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_
 * StoryManager::addHitTarget(std::vector<LevelObject*, GameAllocator<LevelObject*> >&, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36145
 * Address: 0x00461d98  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 36145
 * Status: analysis listing
 */

00461d98 <_ZN12StoryManager12addHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_>:
  461d98:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  461d9c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  461da0:	e28d3008 	add	r3, sp, #8	; 0x8
  461da4:	e1a00001 	mov	r0, r1
  461da8:	e5232004 	str	r2, [r3, #-4]!
  461dac:	e1a01003 	mov	r1, r3
  461db0:	eb00abab 	bl	48cc64 <_ZNSt6vectorIP11LevelObject13GameAllocatorIS1_EE9push_backERKS1_>
  461db4:	e28dd00c 	add	sp, sp, #12	; 0xc
  461db8:	e8bd8000 	pop	{pc}

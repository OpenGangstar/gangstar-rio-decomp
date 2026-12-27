/* _ZN12StoryManager16addProtectTargetEP11LevelObjecti
 * StoryManager::addProtectTarget(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18901
 * Address: 0x00462350  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 18901
 * Status: analysis listing
 */

00462350 <_ZN12StoryManager16addProtectTargetEP11LevelObjecti>:
  462350:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  462354:	e24dd00c 	sub	sp, sp, #12	; 0xc
  462358:	e2800018 	add	r0, r0, #24	; 0x18
  46235c:	e58d1000 	str	r1, [sp]
  462360:	e1a0100d 	mov	r1, sp
  462364:	e58d2004 	str	r2, [sp, #4]
  462368:	eb00a9be 	bl	48ca68 <_ZNSt6vectorISt4pairIP11LevelObjectiE13GameAllocatorIS3_EE9push_backERKS3_>
  46236c:	e28dd00c 	add	sp, sp, #12	; 0xc
  462370:	e8bd8000 	pop	{pc}

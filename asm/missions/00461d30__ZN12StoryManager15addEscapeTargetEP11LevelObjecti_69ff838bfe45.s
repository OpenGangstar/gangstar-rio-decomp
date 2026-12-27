/* _ZN12StoryManager15addEscapeTargetEP11LevelObjecti
 * StoryManager::addEscapeTarget(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8654
 * Address: 0x00461d30  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 8654
 * Status: analysis listing
 */

00461d30 <_ZN12StoryManager15addEscapeTargetEP11LevelObjecti>:
  461d30:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  461d34:	e24dd00c 	sub	sp, sp, #12	; 0xc
  461d38:	e280000c 	add	r0, r0, #12	; 0xc
  461d3c:	e58d1000 	str	r1, [sp]
  461d40:	e1a0100d 	mov	r1, sp
  461d44:	e58d2004 	str	r2, [sp, #4]
  461d48:	eb00ab46 	bl	48ca68 <_ZNSt6vectorISt4pairIP11LevelObjectiE13GameAllocatorIS3_EE9push_backERKS3_>
  461d4c:	e28dd00c 	add	sp, sp, #12	; 0xc
  461d50:	e8bd8000 	pop	{pc}

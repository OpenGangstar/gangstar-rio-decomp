/* _ZN12StoryManager19removeProtectTargetEP11LevelObject
 * StoryManager::removeProtectTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31810
 * Address: 0x00462374  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 31810
 * Status: analysis listing
 */

00462374 <_ZN12StoryManager19removeProtectTargetEP11LevelObject>:
  462374:	e590c01c 	ldr	ip, [r0, #28]
  462378:	e5903018 	ldr	r3, [r0, #24]
  46237c:	ea000002 	b	46238c <_ZN12StoryManager19removeProtectTargetEP11LevelObject+0x18>
  462380:	e4932008 	ldr	r2, [r3], #8
  462384:	e1520001 	cmp	r2, r1
  462388:	0a000002 	beq	462398 <_ZN12StoryManager19removeProtectTargetEP11LevelObject+0x24>
  46238c:	e15c0003 	cmp	ip, r3
  462390:	1afffffa 	bne	462380 <_ZN12StoryManager19removeProtectTargetEP11LevelObject+0xc>
  462394:	e12fff1e 	bx	lr
  462398:	e2800018 	add	r0, r0, #24	; 0x18
  46239c:	e2431008 	sub	r1, r3, #8	; 0x8
  4623a0:	ea00aa17 	b	48cc04 <_ZNSt6vectorISt4pairIP11LevelObjectiE13GameAllocatorIS3_EE5eraseEN9__gnu_cxx17__normal_iteratorIPS3_S6_EE>

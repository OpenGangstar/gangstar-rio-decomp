/* _ZN12StoryManager18removeEscapeTargetEPK11LevelObject
 * StoryManager::removeEscapeTarget(LevelObject const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10616
 * Address: 0x00461d54  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 10616
 * Status: analysis listing
 */

00461d54 <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject>:
  461d54:	e590c010 	ldr	ip, [r0, #16]
  461d58:	e590300c 	ldr	r3, [r0, #12]
  461d5c:	ea000002 	b	461d6c <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject+0x18>
  461d60:	e4932008 	ldr	r2, [r3], #8
  461d64:	e1520001 	cmp	r2, r1
  461d68:	0a000002 	beq	461d78 <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject+0x24>
  461d6c:	e15c0003 	cmp	ip, r3
  461d70:	1afffffa 	bne	461d60 <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject+0xc>
  461d74:	e12fff1e 	bx	lr
  461d78:	e280000c 	add	r0, r0, #12	; 0xc
  461d7c:	e2431008 	sub	r1, r3, #8	; 0x8
  461d80:	ea00ab9f 	b	48cc04 <_ZNSt6vectorISt4pairIP11LevelObjectiE13GameAllocatorIS3_EE5eraseEN9__gnu_cxx17__normal_iteratorIPS3_S6_EE>

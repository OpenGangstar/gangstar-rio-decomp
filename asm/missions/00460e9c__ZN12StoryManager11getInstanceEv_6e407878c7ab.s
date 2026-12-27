/* _ZN12StoryManager11getInstanceEv
 * StoryManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23332
 * Address: 0x00460e9c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 23332
 * Status: analysis listing
 */

00460e9c <_ZN12StoryManager11getInstanceEv>:
  460e9c:	e59f3008 	ldr	r3, [pc, #8]	; 460eac <_ZN12StoryManager11getInstanceEv+0x10>
  460ea0:	e79f3003 	ldr	r3, [pc, r3]
  460ea4:	e5930000 	ldr	r0, [r3]
  460ea8:	e12fff1e 	bx	lr
  460eac:	00a27e6c 	.word	0x00a27e6c

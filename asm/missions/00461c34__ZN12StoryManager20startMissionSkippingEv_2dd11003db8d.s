/* _ZN12StoryManager20startMissionSkippingEv
 * StoryManager::startMissionSkipping()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20397
 * Address: 0x00461c34  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 20397
 * Status: analysis listing
 */

00461c34 <_ZN12StoryManager20startMissionSkippingEv>:
  461c34:	e3a03001 	mov	r3, #1	; 0x1
  461c38:	e5c0308f 	strb	r3, [r0, #143]
  461c3c:	e12fff1e 	bx	lr

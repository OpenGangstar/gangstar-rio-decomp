/* _ZN15BehaviorManager11getInstanceEv
 * BehaviorManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6333
 * Address: 0x004502c4  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager; source candidate from embedded path
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Alias symbol indices: 6333
 * Status: analysis listing
 */

004502c4 <_ZN15BehaviorManager11getInstanceEv>:
  4502c4:	e59f3008 	ldr	r3, [pc, #8]	; 4502d4 <_ZN15BehaviorManager11getInstanceEv+0x10>
  4502c8:	e79f3003 	ldr	r3, [pc, r3]
  4502cc:	e5930000 	ldr	r0, [r3]
  4502d0:	e12fff1e 	bx	lr
  4502d4:	00a38b20 	.word	0x00a38b20

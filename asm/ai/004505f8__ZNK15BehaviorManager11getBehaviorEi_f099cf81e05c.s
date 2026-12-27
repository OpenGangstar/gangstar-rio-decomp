/* _ZNK15BehaviorManager11getBehaviorEi
 * BehaviorManager::getBehavior(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14053
 * Address: 0x004505f8  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager; source candidate from embedded path
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Alias symbol indices: 14053
 * Status: analysis listing
 */

004505f8 <_ZNK15BehaviorManager11getBehaviorEi>:
  4505f8:	e5903004 	ldr	r3, [r0, #4]
  4505fc:	e2732001 	rsbs	r2, r3, #1	; 0x1
  450600:	33a02000 	movcc	r2, #0	; 0x0
  450604:	e1922fa1 	orrs	r2, r2, r1, lsr #31
  450608:	0a000001 	beq	450614 <_ZNK15BehaviorManager11getBehaviorEi+0x1c>
  45060c:	e3a00000 	mov	r0, #0	; 0x0
  450610:	e12fff1e 	bx	lr
  450614:	e5902000 	ldr	r2, [r0]
  450618:	e1510002 	cmp	r1, r2
  45061c:	b7930101 	ldrlt	r0, [r3, r1, lsl #2]
  450620:	b12fff1e 	bxlt	lr
  450624:	eafffff8 	b	45060c <_ZNK15BehaviorManager11getBehaviorEi+0x14>

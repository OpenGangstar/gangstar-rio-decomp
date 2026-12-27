/* _ZNK4Race13getCheckpointEv
 * Race::getCheckpoint() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35829
 * Address: 0x00480970  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35829
 * Status: analysis listing
 */

00480970 <_ZNK4Race13getCheckpointEv>:
  480970:	e5903004 	ldr	r3, [r0, #4]
  480974:	e3530000 	cmp	r3, #0	; 0x0
  480978:	05903008 	ldreq	r3, [r0, #8]
  48097c:	e1a00003 	mov	r0, r3
  480980:	e12fff1e 	bx	lr

/* _ZN3NPC15isTaggedForKillEv
 * NPC::isTaggedForKill()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19821
 * Address: 0x004a6b28  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19821
 * Status: analysis listing
 */

004a6b28 <_ZN3NPC15isTaggedForKillEv>:
  4a6b28:	e5900b0c 	ldr	r0, [r0, #2828]
  4a6b2c:	e7e00ad0 	ubfx	r0, r0, #21, #1
  4a6b30:	e12fff1e 	bx	lr

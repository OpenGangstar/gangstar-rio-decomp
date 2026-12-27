/* _ZNK6Weapon20getMeleeSnapDistanceEv
 * Weapon::getMeleeSnapDistance() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26122
 * Address: 0x00449eec  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26122
 * Status: analysis listing
 */

00449eec <_ZNK6Weapon20getMeleeSnapDistanceEv>:
  449eec:	e59000f0 	ldr	r0, [r0, #240]
  449ef0:	e3700001 	cmn	r0, #1	; 0x1
  449ef4:	03a0007d 	moveq	r0, #125	; 0x7d
  449ef8:	e12fff1e 	bx	lr

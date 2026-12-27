/* _ZN6Weapon12registerShotEv
 * Weapon::registerShot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4289
 * Address: 0x004457d8  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4289
 * Status: analysis listing
 */

004457d8 <_ZN6Weapon12registerShotEv>:
  4457d8:	e3a03001 	mov	r3, #1	; 0x1
  4457dc:	e5c030bc 	strb	r3, [r0, #188]
  4457e0:	e12fff1e 	bx	lr

/* _ZN6Weapon15cleanShootSoundEv
 * Weapon::cleanShootSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29507
 * Address: 0x00447250  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29507
 * Status: analysis listing
 */

00447250 <_ZN6Weapon15cleanShootSoundEv>:
  447250:	e3a03001 	mov	r3, #1	; 0x1
  447254:	e5c03158 	strb	r3, [r0, #344]
  447258:	e12fff1e 	bx	lr

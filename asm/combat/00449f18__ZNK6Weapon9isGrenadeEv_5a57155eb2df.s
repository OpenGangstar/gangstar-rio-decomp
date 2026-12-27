/* _ZNK6Weapon9isGrenadeEv
 * Weapon::isGrenade() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30962
 * Address: 0x00449f18  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30962
 * Status: analysis listing
 */

00449f18 <_ZNK6Weapon9isGrenadeEv>:
  449f18:	e5900080 	ldr	r0, [r0, #128]
  449f1c:	e240001c 	sub	r0, r0, #28	; 0x1c
  449f20:	e3500002 	cmp	r0, #2	; 0x2
  449f24:	83a00000 	movhi	r0, #0	; 0x0
  449f28:	93a00001 	movls	r0, #1	; 0x1
  449f2c:	e12fff1e 	bx	lr

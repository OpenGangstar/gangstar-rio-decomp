/* _ZNK6Weapon11hasMeleeAOEEv
 * Weapon::hasMeleeAOE() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27171
 * Address: 0x00449efc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27171
 * Status: analysis listing
 */

00449efc <_ZNK6Weapon11hasMeleeAOEEv>:
  449efc:	e5903080 	ldr	r3, [r0, #128]
  449f00:	e2430002 	sub	r0, r3, #2	; 0x2
  449f04:	e3530005 	cmp	r3, #5	; 0x5
  449f08:	13500001 	cmpne	r0, #1	; 0x1
  449f0c:	83a00000 	movhi	r0, #0	; 0x0
  449f10:	93a00001 	movls	r0, #1	; 0x1
  449f14:	e12fff1e 	bx	lr

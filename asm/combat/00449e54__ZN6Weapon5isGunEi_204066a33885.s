/* _ZN6Weapon5isGunEi
 * Weapon::isGun(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29038
 * Address: 0x00449e54  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29038
 * Status: analysis listing
 */

00449e54 <_ZN6Weapon5isGunEi>:
  449e54:	e2400008 	sub	r0, r0, #8	; 0x8
  449e58:	e350001b 	cmp	r0, #27	; 0x1b
  449e5c:	8a000007 	bhi	449e80 <_ZN6Weapon5isGunEi+0x2c>
  449e60:	e3a03001 	mov	r3, #1	; 0x1
  449e64:	e1a00013 	lsl	r0, r3, r0
  449e68:	e3c0020f 	bic	r0, r0, #-268435456	; 0xf0000000
  449e6c:	e3c00607 	bic	r0, r0, #7340032	; 0x700000
  449e70:	e3500000 	cmp	r0, #0	; 0x0
  449e74:	0a000001 	beq	449e80 <_ZN6Weapon5isGunEi+0x2c>
  449e78:	e1a00003 	mov	r0, r3
  449e7c:	e12fff1e 	bx	lr
  449e80:	e3a00000 	mov	r0, #0	; 0x0
  449e84:	e12fff1e 	bx	lr

/* _ZNK14WeaponSelector19translateWeaponTypeEi
 * WeaponSelector::translateWeaponType(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6109
 * Address: 0x0043ce18  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6109
 * Status: analysis listing
 */

0043ce18 <_ZNK14WeaponSelector19translateWeaponTypeEi>:
  43ce18:	e2411001 	sub	r1, r1, #1	; 0x1
  43ce1c:	e351002a 	cmp	r1, #42	; 0x2a
  43ce20:	83e00000 	mvnhi	r0, #0	; 0x0
  43ce24:	812fff1e 	bxhi	lr
  43ce28:	e59f3008 	ldr	r3, [pc, #8]	; 43ce38 <_ZNK14WeaponSelector19translateWeaponTypeEi+0x20>
  43ce2c:	e08f3003 	add	r3, pc, r3
  43ce30:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  43ce34:	e12fff1e 	bx	lr
  43ce38:	008fa4ac 	.word	0x008fa4ac

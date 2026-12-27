/* _ZNK14WeaponSelector20translateWeaponFrameEi
 * WeaponSelector::translateWeaponFrame(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24400
 * Address: 0x0043ce3c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24400
 * Status: analysis listing
 */

0043ce3c <_ZNK14WeaponSelector20translateWeaponFrameEi>:
  43ce3c:	e241107d 	sub	r1, r1, #125	; 0x7d
  43ce40:	e3510043 	cmp	r1, #67	; 0x43
  43ce44:	83e00000 	mvnhi	r0, #0	; 0x0
  43ce48:	812fff1e 	bxhi	lr
  43ce4c:	e59f3008 	ldr	r3, [pc, #8]	; 43ce5c <_ZNK14WeaponSelector20translateWeaponFrameEi+0x20>
  43ce50:	e08f3003 	add	r3, pc, r3
  43ce54:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  43ce58:	e12fff1e 	bx	lr
  43ce5c:	008fa534 	.word	0x008fa534

/* _ZNK13WeaponManager11getWeaponIDERK6Weapon
 * WeaponManager::getWeaponID(Weapon const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16911
 * Address: 0x0044dd14  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 16911
 * Status: analysis listing
 */

0044dd14 <_ZNK13WeaponManager11getWeaponIDERK6Weapon>:
  44dd14:	e92d4010 	push	{r4, lr}
  44dd18:	e59f2030 	ldr	r2, [pc, #48]	; 44dd50 <_ZNK13WeaponManager11getWeaponIDERK6Weapon+0x3c>
  44dd1c:	e5913050 	ldr	r3, [r1, #80]
  44dd20:	e79f2002 	ldr	r2, [pc, r2]
  44dd24:	e1a01303 	lsl	r1, r3, #6
  44dd28:	e5922010 	ldr	r2, [r2, #16]
  44dd2c:	e0413183 	sub	r3, r1, r3, lsl #3
  44dd30:	e7924003 	ldr	r4, [r2, r3]
  44dd34:	e1a00004 	mov	r0, r4
  44dd38:	ebfc8a09 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  44dd3c:	e1a01004 	mov	r1, r4
  44dd40:	e1a02000 	mov	r2, r0
  44dd44:	e3a00000 	mov	r0, #0	; 0x0
  44dd48:	e8bd4010 	pop	{r4, lr}
  44dd4c:	eafc8dca 	b	37147c <_ZN3glf11GlobalsBaseD1Ev-0xcc>
  44dd50:	00a3ad84 	.word	0x00a3ad84

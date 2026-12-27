/* _ZN6Player12removeWeaponEv
 * Player::removeWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16486
 * Address: 0x004b6e80  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 16486
 * Status: analysis listing
 */

004b6e80 <_ZN6Player12removeWeaponEv>:
  4b6e80:	e92d4010 	push	{r4, lr}
  4b6e84:	e5903bac 	ldr	r3, [r0, #2988]
  4b6e88:	e1a04000 	mov	r4, r0
  4b6e8c:	e3730001 	cmn	r3, #1	; 0x1
  4b6e90:	0a000009 	beq	4b6ebc <_ZN6Player12removeWeaponEv+0x3c>
  4b6e94:	e5943000 	ldr	r3, [r4]
  4b6e98:	e1a00004 	mov	r0, r4
  4b6e9c:	e3a01001 	mov	r1, #1	; 0x1
  4b6ea0:	e1a0e00f 	mov	lr, pc
  4b6ea4:	e593f120 	ldr	pc, [r3, #288]
  4b6ea8:	e59f3024 	ldr	r3, [pc, #36]	; 4b6ed4 <_ZN6Player12removeWeaponEv+0x54>
  4b6eac:	e3a02001 	mov	r2, #1	; 0x1
  4b6eb0:	e79f3003 	ldr	r3, [pc, r3]
  4b6eb4:	e5c32000 	strb	r2, [r3]
  4b6eb8:	e8bd8010 	pop	{r4, pc}
  4b6ebc:	e5903000 	ldr	r3, [r0]
  4b6ec0:	e1a0e00f 	mov	lr, pc
  4b6ec4:	e593f164 	ldr	pc, [r3, #356]
  4b6ec8:	ebfe4b93 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b6ecc:	e5840bac 	str	r0, [r4, #2988]
  4b6ed0:	eaffffef 	b	4b6e94 <_ZN6Player12removeWeaponEv+0x14>
  4b6ed4:	009d0938 	.word	0x009d0938

/* _ZN18AchievementManager22recordKilledWithWeaponEi
 * AchievementManager::recordKilledWithWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12117
 * Address: 0x0046091c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12117
 * Status: analysis listing
 */

0046091c <_ZN18AchievementManager22recordKilledWithWeaponEi>:
  46091c:	e35100f8 	cmp	r1, #248	; 0xf8
  460920:	e1a02000 	mov	r2, r0
  460924:	0a000004 	beq	46093c <_ZN18AchievementManager22recordKilledWithWeaponEi+0x20>
  460928:	e3003135 	movw	r3, #309	; 0x135
  46092c:	e1510003 	cmp	r1, r3
  460930:	0a000005 	beq	46094c <_ZN18AchievementManager22recordKilledWithWeaponEi+0x30>
  460934:	e3510025 	cmp	r1, #37	; 0x25
  460938:	112fff1e 	bxne	lr
  46093c:	e1a00002 	mov	r0, r2
  460940:	e3a0100e 	mov	r1, #14	; 0xe
  460944:	e3a02001 	mov	r2, #1	; 0x1
  460948:	eafff88f 	b	45eb8c <_ZN18AchievementManager13incrementStatEii>
  46094c:	e3a0100d 	mov	r1, #13	; 0xd
  460950:	e3a02001 	mov	r2, #1	; 0x1
  460954:	eafff88c 	b	45eb8c <_ZN18AchievementManager13incrementStatEii>

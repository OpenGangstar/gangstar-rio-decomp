/* _ZN18AchievementManager12recordWeaponEib
 * AchievementManager::recordWeapon(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1979
 * Address: 0x004605e8  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1979
 * Status: analysis listing
 */

004605e8 <_ZN18AchievementManager12recordWeaponEib>:
  4605e8:	e3520000 	cmp	r2, #0	; 0x0
  4605ec:	e92d4070 	push	{r4, r5, r6, lr}
  4605f0:	e1a04000 	mov	r4, r0
  4605f4:	e1a05001 	mov	r5, r1
  4605f8:	0a00000d 	beq	460634 <_ZN18AchievementManager12recordWeaponEib+0x4c>
  4605fc:	e59f3064 	ldr	r3, [pc, #100]	; 460668 <_ZN18AchievementManager12recordWeaponEib+0x80>
  460600:	e3a01001 	mov	r1, #1	; 0x1
  460604:	e79f3003 	ldr	r3, [pc, r3]
  460608:	e5933000 	ldr	r3, [r3]
  46060c:	e2833e6e 	add	r3, r3, #1760	; 0x6e0
  460610:	e2833004 	add	r3, r3, #4	; 0x4
  460614:	e1a00003 	mov	r0, r3
  460618:	e5933014 	ldr	r3, [r3, #20]
  46061c:	e1c31511 	bic	r1, r3, r1, lsl r5
  460620:	ebfff4f1 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  460624:	e1a00004 	mov	r0, r4
  460628:	e3a01031 	mov	r1, #49	; 0x31
  46062c:	e8bd4070 	pop	{r4, r5, r6, lr}
  460630:	eafff978 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  460634:	e59f3030 	ldr	r3, [pc, #48]	; 46066c <_ZN18AchievementManager12recordWeaponEib+0x84>
  460638:	e79f6003 	ldr	r6, [pc, r3]
  46063c:	e5960000 	ldr	r0, [r6]
  460640:	e2800e6e 	add	r0, r0, #1760	; 0x6e0
  460644:	e2800004 	add	r0, r0, #4	; 0x4
  460648:	ebfff4e2 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  46064c:	e5963000 	ldr	r3, [r6]
  460650:	e3a01001 	mov	r1, #1	; 0x1
  460654:	e1801511 	orr	r1, r0, r1, lsl r5
  460658:	e2830e6e 	add	r0, r3, #1760	; 0x6e0
  46065c:	e2800004 	add	r0, r0, #4	; 0x4
  460660:	ebfff4e1 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  460664:	eaffffee 	b	460624 <_ZN18AchievementManager12recordWeaponEib+0x3c>
  460668:	00a273a4 	.word	0x00a273a4
  46066c:	00a27370 	.word	0x00a27370

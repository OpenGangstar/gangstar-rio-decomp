/* _ZN6Weapon4lockEv
 * Weapon::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1017
 * Address: 0x00449fbc  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1017
 * Status: analysis listing
 */

00449fbc <_ZN6Weapon4lockEv>:
  449fbc:	e92d4010 	push	{r4, lr}
  449fc0:	e1a04000 	mov	r4, r0
  449fc4:	ebffff54 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449fc8:	e59f301c 	ldr	r3, [pc, #28]	; 449fec <_ZN6Weapon4lockEv+0x30>
  449fcc:	e3a02001 	mov	r2, #1	; 0x1
  449fd0:	e1a01000 	mov	r1, r0
  449fd4:	e79f0003 	ldr	r0, [pc, r3]
  449fd8:	eb005982 	bl	4605e8 <_ZN18AchievementManager12recordWeaponEib>
  449fdc:	e59430d4 	ldr	r3, [r4, #212]
  449fe0:	e3833001 	orr	r3, r3, #1	; 0x1
  449fe4:	e58430d4 	str	r3, [r4, #212]
  449fe8:	e8bd8010 	pop	{r4, pc}
  449fec:	00a3cb40 	.word	0x00a3cb40

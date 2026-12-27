/* _ZN6Weapon6unlockEv
 * Weapon::unlock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16839
 * Address: 0x00449ff0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16839
 * Status: analysis listing
 */

00449ff0 <_ZN6Weapon6unlockEv>:
  449ff0:	e92d4070 	push	{r4, r5, r6, lr}
  449ff4:	e1a04000 	mov	r4, r0
  449ff8:	ebffffcc 	bl	449f30 <_ZNK6Weapon16isVehicleMountedEv>
  449ffc:	e2505000 	subs	r5, r0, #0	; 0x0
  44a000:	18bd8070 	popne	{r4, r5, r6, pc}
  44a004:	e1a00004 	mov	r0, r4
  44a008:	ebffff43 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44a00c:	e59f301c 	ldr	r3, [pc, #28]	; 44a030 <_ZN6Weapon6unlockEv+0x40>
  44a010:	e1a02005 	mov	r2, r5
  44a014:	e1a01000 	mov	r1, r0
  44a018:	e79f0003 	ldr	r0, [pc, r3]
  44a01c:	eb005971 	bl	4605e8 <_ZN18AchievementManager12recordWeaponEib>
  44a020:	e59430d4 	ldr	r3, [r4, #212]
  44a024:	e3c33001 	bic	r3, r3, #1	; 0x1
  44a028:	e58430d4 	str	r3, [r4, #212]
  44a02c:	e8bd8070 	pop	{r4, r5, r6, pc}
  44a030:	00a3cafc 	.word	0x00a3cafc

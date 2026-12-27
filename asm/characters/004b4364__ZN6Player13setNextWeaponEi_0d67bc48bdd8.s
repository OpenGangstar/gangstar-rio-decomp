/* _ZN6Player13setNextWeaponEi
 * Player::setNextWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16248
 * Address: 0x004b4364  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 16248
 * Status: analysis listing
 */

004b4364 <_ZN6Player13setNextWeaponEi>:
  4b4364:	e92d4010 	push	{r4, lr}
  4b4368:	e1a04000 	mov	r4, r0
  4b436c:	ebffffe4 	bl	4b4304 <_ZN6Player17getNextWeaponTypeEi>
  4b4370:	e3700001 	cmn	r0, #1	; 0x1
  4b4374:	e1a01000 	mov	r1, r0
  4b4378:	0a000004 	beq	4b4390 <_ZN6Player13setNextWeaponEi+0x2c>
  4b437c:	e1a00004 	mov	r0, r4
  4b4380:	e5943000 	ldr	r3, [r4]
  4b4384:	e1a0e00f 	mov	lr, pc
  4b4388:	e593f120 	ldr	pc, [r3, #288]
  4b438c:	e8bd8010 	pop	{r4, pc}
  4b4390:	e5943000 	ldr	r3, [r4]
  4b4394:	e1a00004 	mov	r0, r4
  4b4398:	e1a0e00f 	mov	lr, pc
  4b439c:	e593f164 	ldr	pc, [r3, #356]
  4b43a0:	e3500000 	cmp	r0, #0	; 0x0
  4b43a4:	18bd8010 	popne	{r4, pc}
  4b43a8:	e1a00004 	mov	r0, r4
  4b43ac:	e5943000 	ldr	r3, [r4]
  4b43b0:	e3a01001 	mov	r1, #1	; 0x1
  4b43b4:	e1a0e00f 	mov	lr, pc
  4b43b8:	e593f120 	ldr	pc, [r3, #288]
  4b43bc:	e8bd8010 	pop	{r4, pc}

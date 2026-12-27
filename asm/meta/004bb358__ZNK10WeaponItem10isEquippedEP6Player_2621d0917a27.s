/* _ZNK10WeaponItem10isEquippedEP6Player
 * WeaponItem::isEquipped(Player*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25923
 * Address: 0x004bb358  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25923
 * Status: analysis listing
 */

004bb358 <_ZNK10WeaponItem10isEquippedEP6Player>:
  4bb358:	e92d4070 	push	{r4, r5, r6, lr}
  4bb35c:	e1a04000 	mov	r4, r0
  4bb360:	e1a05001 	mov	r5, r1
  4bb364:	ebfb56ae 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4bb368:	e5941048 	ldr	r1, [r4, #72]
  4bb36c:	ebfe47bd 	bl	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
  4bb370:	e1a04000 	mov	r4, r0
  4bb374:	e1a00005 	mov	r0, r5
  4bb378:	e1a01004 	mov	r1, r4
  4bb37c:	ebffe3e0 	bl	4b4304 <_ZN6Player17getNextWeaponTypeEi>
  4bb380:	e1a01000 	mov	r1, r0
  4bb384:	e1a00005 	mov	r0, r5
  4bb388:	ebffe3e9 	bl	4b4334 <_ZN6Player17getPrevWeaponTypeEi>
  4bb38c:	e1540000 	cmp	r4, r0
  4bb390:	13a00000 	movne	r0, #0	; 0x0
  4bb394:	03a00001 	moveq	r0, #1	; 0x1
  4bb398:	e8bd8070 	pop	{r4, r5, r6, pc}

/* _ZN19BloodlustConsumable3useEv
 * BloodlustConsumable::use()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11974
 * Address: 0x004b99a0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:BloodlustConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11974
 * Status: analysis listing
 */

004b99a0 <_ZN19BloodlustConsumable3useEv>:
  4b99a0:	e92d4010 	push	{r4, lr}
  4b99a4:	e1a04000 	mov	r4, r0
  4b99a8:	ebff351b 	bl	486e1c <_ZN14ConsumableItem7isEmptyEv>
  4b99ac:	e3500000 	cmp	r0, #0	; 0x0
  4b99b0:	18bd8010 	popne	{r4, pc}
  4b99b4:	e594000c 	ldr	r0, [r4, #12]
  4b99b8:	ebfffea5 	bl	4b9454 <_ZN6Player19resetBloodlustTimerEv>
  4b99bc:	e1a00004 	mov	r0, r4
  4b99c0:	e8bd4010 	pop	{r4, lr}
  4b99c4:	eaff34f5 	b	486da0 <_ZN14ConsumableItem6subOneEv>

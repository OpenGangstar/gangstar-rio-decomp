/* _ZN6Player16resetConsumablesEv
 * Player::resetConsumables()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1012
 * Address: 0x004b914c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 1012
 * Status: analysis listing
 */

004b914c <_ZN6Player16resetConsumablesEv>:
  4b914c:	e92d4010 	push	{r4, lr}
  4b9150:	e1a04000 	mov	r4, r0
  4b9154:	e3a01000 	mov	r1, #0	; 0x0
  4b9158:	e5900b54 	ldr	r0, [r0, #2900]
  4b915c:	ebff3726 	bl	486dfc <_ZN14ConsumableItem9setAmountEi>
  4b9160:	e5940b58 	ldr	r0, [r4, #2904]
  4b9164:	e3a01000 	mov	r1, #0	; 0x0
  4b9168:	ebff3723 	bl	486dfc <_ZN14ConsumableItem9setAmountEi>
  4b916c:	e5940b5c 	ldr	r0, [r4, #2908]
  4b9170:	e3a01000 	mov	r1, #0	; 0x0
  4b9174:	ebff3720 	bl	486dfc <_ZN14ConsumableItem9setAmountEi>
  4b9178:	e5940b60 	ldr	r0, [r4, #2912]
  4b917c:	e3a01000 	mov	r1, #0	; 0x0
  4b9180:	ebff371d 	bl	486dfc <_ZN14ConsumableItem9setAmountEi>
  4b9184:	e3a03000 	mov	r3, #0	; 0x0
  4b9188:	e5843b3c 	str	r3, [r4, #2876]
  4b918c:	e8bd8010 	pop	{r4, pc}

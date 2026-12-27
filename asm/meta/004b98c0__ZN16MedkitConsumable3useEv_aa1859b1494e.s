/* _ZN16MedkitConsumable3useEv
 * MedkitConsumable::use()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3337
 * Address: 0x004b98c0  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:MedkitConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3337
 * Status: analysis listing
 */

004b98c0 <_ZN16MedkitConsumable3useEv>:
  4b98c0:	e92d4070 	push	{r4, r5, r6, lr}
  4b98c4:	e1a04000 	mov	r4, r0
  4b98c8:	ebff3553 	bl	486e1c <_ZN14ConsumableItem7isEmptyEv>
  4b98cc:	e2505000 	subs	r5, r0, #0	; 0x0
  4b98d0:	18bd8070 	popne	{r4, r5, r6, pc}
  4b98d4:	e594300c 	ldr	r3, [r4, #12]
  4b98d8:	e1a00003 	mov	r0, r3
  4b98dc:	e5933000 	ldr	r3, [r3]
  4b98e0:	e1a0e00f 	mov	lr, pc
  4b98e4:	e593f094 	ldr	pc, [r3, #148]
  4b98e8:	e594300c 	ldr	r3, [r4, #12]
  4b98ec:	e1a06000 	mov	r6, r0
  4b98f0:	e1a00003 	mov	r0, r3
  4b98f4:	e5933000 	ldr	r3, [r3]
  4b98f8:	e1a0e00f 	mov	lr, pc
  4b98fc:	e593f090 	ldr	pc, [r3, #144]
  4b9900:	e1560000 	cmp	r6, r0
  4b9904:	a8bd8070 	popge	{r4, r5, r6, pc}
  4b9908:	e594300c 	ldr	r3, [r4, #12]
  4b990c:	e1a02005 	mov	r2, r5
  4b9910:	e3a01f4b 	mov	r1, #300	; 0x12c
  4b9914:	e1a00003 	mov	r0, r3
  4b9918:	e5933000 	ldr	r3, [r3]
  4b991c:	e1a0e00f 	mov	lr, pc
  4b9920:	e593f178 	ldr	pc, [r3, #376]
  4b9924:	e1a00004 	mov	r0, r4
  4b9928:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b992c:	eaff351b 	b	486da0 <_ZN14ConsumableItem6subOneEv>

/* _ZNK9Character18calculateBurstWaitEv
 * Character::calculateBurstWait() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31897
 * Address: 0x00579588  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 31897
 * Status: analysis listing
 */

00579588 <_ZNK9Character18calculateBurstWaitEv>:
  579588:	e92d4070 	push	{r4, r5, r6, lr}
  57958c:	e5903a18 	ldr	r3, [r0, #2584]
  579590:	e5905a1c 	ldr	r5, [r0, #2588]
  579594:	e1a04000 	mov	r4, r0
  579598:	e0635005 	rsb	r5, r3, r5
  57959c:	e3550000 	cmp	r5, #0	; 0x0
  5795a0:	d3a01000 	movle	r1, #0	; 0x0
  5795a4:	da000003 	ble	5795b8 <_ZNK9Character18calculateBurstWaitEv+0x30>
  5795a8:	ebf7dfce 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5795ac:	e1a01005 	mov	r1, r5
  5795b0:	ebf82015 	bl	38160c <__aeabi_idivmod>
  5795b4:	e5943a18 	ldr	r3, [r4, #2584]
  5795b8:	e0830001 	add	r0, r3, r1
  5795bc:	e8bd8070 	pop	{r4, r5, r6, pc}

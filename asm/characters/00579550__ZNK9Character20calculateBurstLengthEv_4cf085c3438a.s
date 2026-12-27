/* _ZNK9Character20calculateBurstLengthEv
 * Character::calculateBurstLength() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23430
 * Address: 0x00579550  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 23430
 * Status: analysis listing
 */

00579550 <_ZNK9Character20calculateBurstLengthEv>:
  579550:	e92d4070 	push	{r4, r5, r6, lr}
  579554:	e5903a10 	ldr	r3, [r0, #2576]
  579558:	e5905a14 	ldr	r5, [r0, #2580]
  57955c:	e1a04000 	mov	r4, r0
  579560:	e0635005 	rsb	r5, r3, r5
  579564:	e3550000 	cmp	r5, #0	; 0x0
  579568:	d3a01000 	movle	r1, #0	; 0x0
  57956c:	da000003 	ble	579580 <_ZNK9Character20calculateBurstLengthEv+0x30>
  579570:	ebf7dfdc 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  579574:	e1a01005 	mov	r1, r5
  579578:	ebf82023 	bl	38160c <__aeabi_idivmod>
  57957c:	e5943a10 	ldr	r3, [r4, #2576]
  579580:	e0830001 	add	r0, r3, r1
  579584:	e8bd8070 	pop	{r4, r5, r6, pc}

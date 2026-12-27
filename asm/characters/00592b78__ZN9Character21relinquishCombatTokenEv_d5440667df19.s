/* _ZN9Character21relinquishCombatTokenEv
 * Character::relinquishCombatToken()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28693
 * Address: 0x00592b78  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28693
 * Status: analysis listing
 */

00592b78 <_ZN9Character21relinquishCombatTokenEv>:
  592b78:	e92d4010 	push	{r4, lr}
  592b7c:	e5903ad0 	ldr	r3, [r0, #2768]
  592b80:	e3530000 	cmp	r3, #0	; 0x0
  592b84:	08bd8010 	popeq	{r4, pc}
  592b88:	e5934abc 	ldr	r4, [r3, #2748]
  592b8c:	e1540000 	cmp	r4, r0
  592b90:	18bd8010 	popne	{r4, pc}
  592b94:	e2830d2b 	add	r0, r3, #2752	; 0xac0
  592b98:	e2800004 	add	r0, r0, #4	; 0x4
  592b9c:	ebfe0545 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  592ba0:	e3500001 	cmp	r0, #1	; 0x1
  592ba4:	98bd8010 	popls	{r4, pc}
  592ba8:	e5940ad0 	ldr	r0, [r4, #2768]
  592bac:	e8bd4010 	pop	{r4, lr}
  592bb0:	eafffe03 	b	5923c4 <_ZN9Character16resetCombatTokenEv>

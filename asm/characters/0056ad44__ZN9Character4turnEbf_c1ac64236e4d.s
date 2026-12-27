/* _ZN9Character4turnEbf
 * Character::turn(bool, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5946
 * Address: 0x0056ad44  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 5946
 * Status: analysis listing
 */

0056ad44 <_ZN9Character4turnEbf>:
  56ad44:	e92d4010 	push	{r4, lr}
  56ad48:	e5903884 	ldr	r3, [r0, #2180]
  56ad4c:	e3530000 	cmp	r3, #0	; 0x0
  56ad50:	08bd8010 	popeq	{r4, pc}
  56ad54:	e1a00003 	mov	r0, r3
  56ad58:	e5933000 	ldr	r3, [r3]
  56ad5c:	e1a0e00f 	mov	lr, pc
  56ad60:	e593f128 	ldr	pc, [r3, #296]
  56ad64:	e8bd8010 	pop	{r4, pc}

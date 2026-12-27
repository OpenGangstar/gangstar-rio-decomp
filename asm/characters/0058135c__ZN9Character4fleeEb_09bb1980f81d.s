/* _ZN9Character4fleeEb
 * Character::flee(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33722
 * Address: 0x0058135c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33722
 * Status: analysis listing
 */

0058135c <_ZN9Character4fleeEb>:
  58135c:	e1a0c001 	mov	ip, r1
  581360:	e1a02001 	mov	r2, r1
  581364:	e92d4010 	push	{r4, lr}
  581368:	e3a010a0 	mov	r1, #160	; 0xa0
  58136c:	e5c0c61e 	strb	ip, [r0, #1566]
  581370:	e5903000 	ldr	r3, [r0]
  581374:	e1a0e00f 	mov	lr, pc
  581378:	e593f028 	ldr	pc, [r3, #40]
  58137c:	e8bd8010 	pop	{r4, pc}

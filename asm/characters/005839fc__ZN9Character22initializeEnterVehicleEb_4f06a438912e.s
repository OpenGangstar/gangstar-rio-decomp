/* _ZN9Character22initializeEnterVehicleEb
 * Character::initializeEnterVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13893
 * Address: 0x005839fc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 13893
 * Status: analysis listing
 */

005839fc <_ZN9Character22initializeEnterVehicleEb>:
  5839fc:	e30038b8 	movw	r3, #2232	; 0x8b8
  583a00:	e92d03f0 	push	{r4, r5, r6, r7, r8, r9}
  583a04:	e18080d3 	ldrd	r8, [r0, r3]
  583a08:	e3a06102 	mov	r6, #-2147483648	; 0x80000000
  583a0c:	e3a07000 	mov	r7, #0	; 0x0
  583a10:	e1884006 	orr	r4, r8, r6
  583a14:	e1895007 	orr	r5, r9, r7
  583a18:	e18040f3 	strd	r4, [r0, r3]
  583a1c:	e8bd03f0 	pop	{r4, r5, r6, r7, r8, r9}
  583a20:	e12fff1e 	bx	lr

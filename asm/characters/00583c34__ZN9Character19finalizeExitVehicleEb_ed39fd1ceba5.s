/* _ZN9Character19finalizeExitVehicleEb
 * Character::finalizeExitVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35028
 * Address: 0x00583c34  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 35028
 * Status: analysis listing
 */

00583c34 <_ZN9Character19finalizeExitVehicleEb>:
  583c34:	e30038b8 	movw	r3, #2232	; 0x8b8
  583c38:	e3e02000 	mvn	r2, #0	; 0x0
  583c3c:	e92d03f0 	push	{r4, r5, r6, r7, r8, r9}
  583c40:	e18080d3 	ldrd	r8, [r0, r3]
  583c44:	e3e06000 	mvn	r6, #0	; 0x0
  583c48:	e3e07001 	mvn	r7, #1	; 0x1
  583c4c:	e5802708 	str	r2, [r0, #1800]
  583c50:	e0084006 	and	r4, r8, r6
  583c54:	e0095007 	and	r5, r9, r7
  583c58:	e18040f3 	strd	r4, [r0, r3]
  583c5c:	e8bd03f0 	pop	{r4, r5, r6, r7, r8, r9}
  583c60:	e12fff1e 	bx	lr

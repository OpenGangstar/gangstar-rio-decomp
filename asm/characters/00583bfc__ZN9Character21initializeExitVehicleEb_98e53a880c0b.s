/* _ZN9Character21initializeExitVehicleEb
 * Character::initializeExitVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30407
 * Address: 0x00583bfc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30407
 * Status: analysis listing
 */

00583bfc <_ZN9Character21initializeExitVehicleEb>:
  583bfc:	e30038b8 	movw	r3, #2232	; 0x8b8
  583c00:	eddf7a0a 	flds	s15, [pc, #40]
  583c04:	e92d03f0 	push	{r4, r5, r6, r7, r8, r9}
  583c08:	ee172a90 	fmrs	r2, s15
  583c0c:	e18080d3 	ldrd	r8, [r0, r3]
  583c10:	e3a06000 	mov	r6, #0	; 0x0
  583c14:	e3a07001 	mov	r7, #1	; 0x1
  583c18:	e58026ac 	str	r2, [r0, #1708]
  583c1c:	e1884006 	orr	r4, r8, r6
  583c20:	e1895007 	orr	r5, r9, r7
  583c24:	e18040f3 	strd	r4, [r0, r3]
  583c28:	e8bd03f0 	pop	{r4, r5, r6, r7, r8, r9}
  583c2c:	e12fff1e 	bx	lr
  583c30:	00000000 	.word	0x00000000

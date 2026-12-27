/* _ZN9Character12allowCatchupEv
 * Character::allowCatchup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22954
 * Address: 0x00577104  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 22954
 * Status: analysis listing
 */

00577104 <_ZN9Character12allowCatchupEv>:
  577104:	e30038b8 	movw	r3, #2232	; 0x8b8
  577108:	e92d03f0 	push	{r4, r5, r6, r7, r8, r9}
  57710c:	e18080d3 	ldrd	r8, [r0, r3]
  577110:	e3a06080 	mov	r6, #128	; 0x80
  577114:	e3a07000 	mov	r7, #0	; 0x0
  577118:	e1884006 	orr	r4, r8, r6
  57711c:	e1895007 	orr	r5, r9, r7
  577120:	e18040f3 	strd	r4, [r0, r3]
  577124:	e8bd03f0 	pop	{r4, r5, r6, r7, r8, r9}
  577128:	e12fff1e 	bx	lr

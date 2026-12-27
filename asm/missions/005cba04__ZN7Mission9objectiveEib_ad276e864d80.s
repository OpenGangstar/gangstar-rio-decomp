/* _ZN7Mission9objectiveEib
 * Mission::objective(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35871
 * Address: 0x005cba04  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 35871
 * Status: analysis listing
 */

005cba04 <_ZN7Mission9objectiveEib>:
  5cba04:	e3520000 	cmp	r2, #0	; 0x0
  5cba08:	e92d4010 	push	{r4, lr}
  5cba0c:	e5801028 	str	r1, [r0, #40]
  5cba10:	1a000000 	bne	5cba18 <_ZN7Mission9objectiveEib+0x14>
  5cba14:	eb000001 	bl	5cba20 <_ZN7Mission7messageEi>
  5cba18:	e3a00001 	mov	r0, #1	; 0x1
  5cba1c:	e8bd8010 	pop	{r4, pc}

/* _ZNK16JetpackingCamera9getLookAtEv
 * JetpackingCamera::getLookAt() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29635
 * Address: 0x005086d8  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackingCamera; source candidate from embedded path
 * Source file candidate: JetpackingCamera.cpp
 * Section: .text
 * Alias symbol indices: 29635
 * Status: analysis listing
 */

005086d8 <_ZNK16JetpackingCamera9getLookAtEv>:
  5086d8:	e92d4010 	push	{r4, lr}
  5086dc:	e1a04000 	mov	r4, r0
  5086e0:	e5911040 	ldr	r1, [r1, #64]
  5086e4:	ebfa1fb2 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  5086e8:	e1a00004 	mov	r0, r4
  5086ec:	e8bd8010 	pop	{r4, pc}

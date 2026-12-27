/* _Z15UpdateMemValuesv
 * UpdateMemValues()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34531
 * Address: 0x0038c270  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:UpdateMemValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34531
 * Status: analysis listing
 */

0038c270 <_Z15UpdateMemValuesv>:
  38c270:	e92d4010 	push	{r4, lr}
  38c274:	ebffffcc 	bl	38c1ac <_Z9GetMemMgrv>
  38c278:	e3a03000 	mov	r3, #0	; 0x0
  38c27c:	e5803018 	str	r3, [r0, #24]
  38c280:	e5803014 	str	r3, [r0, #20]
  38c284:	e8bd8010 	pop	{r4, pc}

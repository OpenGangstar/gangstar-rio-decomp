/* _Z14GetCurrentDateRl
 * GetCurrentDate(long&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34372
 * Address: 0x0055bb08  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GetCurrentDate
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34372
 * Status: analysis listing
 */

0055bb08 <_Z14GetCurrentDateRl>:
  55bb08:	e92d4010 	push	{r4, lr}
  55bb0c:	e1a04000 	mov	r4, r0
  55bb10:	e3a00000 	mov	r0, #0	; 0x0
  55bb14:	ebf85460 	bl	370c9c <time@plt>
  55bb18:	e5840000 	str	r0, [r4]
  55bb1c:	e8bd8010 	pop	{r4, pc}

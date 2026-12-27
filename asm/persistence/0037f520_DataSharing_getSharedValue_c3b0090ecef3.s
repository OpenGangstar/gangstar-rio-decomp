/* DataSharing_getSharedValue
 * DataSharing_getSharedValue
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10994
 * Address: 0x0037f520  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: C interface of the DataSharing class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10994
 * Status: analysis listing
 */

0037f520 <DataSharing_getSharedValue>:
  37f520:	e92d4010 	push	{r4, lr}
  37f524:	e1a04000 	mov	r4, r0
  37f528:	eb0000c3 	bl	37f83c <_ZN11DataSharing14getSharedValueEPKc>
  37f52c:	e1a00004 	mov	r0, r4
  37f530:	e8bd8010 	pop	{r4, pc}

/* _ZN20OnFootControlHandler21handleTakeCoverButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleTakeCoverButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30439
 * Address: 0x00441eb4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30439
 * Status: analysis listing
 */

00441eb4 <_ZN20OnFootControlHandler21handleTakeCoverButtonEPK15EvVirtualButton>:
  441eb4:	e92d4010 	push	{r4, lr}
  441eb8:	e5913008 	ldr	r3, [r1, #8]
  441ebc:	e3530002 	cmp	r3, #2	; 0x2
  441ec0:	18bd8010 	popne	{r4, pc}
  441ec4:	e5903004 	ldr	r3, [r0, #4]
  441ec8:	e1a00003 	mov	r0, r3
  441ecc:	e5933000 	ldr	r3, [r3]
  441ed0:	e1a0e00f 	mov	lr, pc
  441ed4:	e593f20c 	ldr	pc, [r3, #524]
  441ed8:	e8bd8010 	pop	{r4, pc}

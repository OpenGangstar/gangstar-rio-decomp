/* _ZN20SniperControlHandler21handleTakeCoverButtonEPK15EvVirtualButton
 * SniperControlHandler::handleTakeCoverButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11090
 * Address: 0x00442a6c  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11090
 * Status: analysis listing
 */

00442a6c <_ZN20SniperControlHandler21handleTakeCoverButtonEPK15EvVirtualButton>:
  442a6c:	e92d4010 	push	{r4, lr}
  442a70:	e5913008 	ldr	r3, [r1, #8]
  442a74:	e3530002 	cmp	r3, #2	; 0x2
  442a78:	18bd8010 	popne	{r4, pc}
  442a7c:	e5903004 	ldr	r3, [r0, #4]
  442a80:	e1a00003 	mov	r0, r3
  442a84:	e5933000 	ldr	r3, [r3]
  442a88:	e1a0e00f 	mov	lr, pc
  442a8c:	e593f20c 	ldr	pc, [r3, #524]
  442a90:	e8bd8010 	pop	{r4, pc}

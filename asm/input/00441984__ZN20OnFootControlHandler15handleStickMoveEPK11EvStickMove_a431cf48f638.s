/* _ZN20OnFootControlHandler15handleStickMoveEPK11EvStickMove
 * OnFootControlHandler::handleStickMove(EvStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8723
 * Address: 0x00441984  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8723
 * Status: analysis listing
 */

00441984 <_ZN20OnFootControlHandler15handleStickMoveEPK11EvStickMove>:
  441984:	e92d4010 	push	{r4, lr}
  441988:	edd17a03 	flds	s15, [r1, #12]
  44198c:	eef57ac0 	fcmpezs	s15
  441990:	eef1fa10 	fmstat
  441994:	d8bd8010 	pople	{r4, pc}
  441998:	e5903004 	ldr	r3, [r0, #4]
  44199c:	ee172a90 	fmrs	r2, s15
  4419a0:	e5911008 	ldr	r1, [r1, #8]
  4419a4:	e1a00003 	mov	r0, r3
  4419a8:	e5933000 	ldr	r3, [r3]
  4419ac:	e1a0e00f 	mov	lr, pc
  4419b0:	e593f18c 	ldr	pc, [r3, #396]
  4419b4:	e8bd8010 	pop	{r4, pc}

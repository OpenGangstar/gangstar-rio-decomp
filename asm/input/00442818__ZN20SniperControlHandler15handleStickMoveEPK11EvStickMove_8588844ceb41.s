/* _ZN20SniperControlHandler15handleStickMoveEPK11EvStickMove
 * SniperControlHandler::handleStickMove(EvStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34176
 * Address: 0x00442818  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34176
 * Status: analysis listing
 */

00442818 <_ZN20SniperControlHandler15handleStickMoveEPK11EvStickMove>:
  442818:	e92d4010 	push	{r4, lr}
  44281c:	edd17a03 	flds	s15, [r1, #12]
  442820:	eef57ac0 	fcmpezs	s15
  442824:	eef1fa10 	fmstat
  442828:	d8bd8010 	pople	{r4, pc}
  44282c:	e5903004 	ldr	r3, [r0, #4]
  442830:	ee172a90 	fmrs	r2, s15
  442834:	e5911008 	ldr	r1, [r1, #8]
  442838:	e1a00003 	mov	r0, r3
  44283c:	e5933000 	ldr	r3, [r3]
  442840:	e1a0e00f 	mov	lr, pc
  442844:	e593f18c 	ldr	pc, [r3, #396]
  442848:	e8bd8010 	pop	{r4, pc}

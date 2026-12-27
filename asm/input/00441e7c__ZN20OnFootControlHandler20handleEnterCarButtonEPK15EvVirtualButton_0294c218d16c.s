/* _ZN20OnFootControlHandler20handleEnterCarButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleEnterCarButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27235
 * Address: 0x00441e7c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27235
 * Status: analysis listing
 */

00441e7c <_ZN20OnFootControlHandler20handleEnterCarButtonEPK15EvVirtualButton>:
  441e7c:	e92d4010 	push	{r4, lr}
  441e80:	e5913008 	ldr	r3, [r1, #8]
  441e84:	e2433001 	sub	r3, r3, #1	; 0x1
  441e88:	e3530002 	cmp	r3, #2	; 0x2
  441e8c:	98bd8010 	popls	{r4, pc}
  441e90:	e590c004 	ldr	ip, [r0, #4]
  441e94:	e3a01001 	mov	r1, #1	; 0x1
  441e98:	e3a02000 	mov	r2, #0	; 0x0
  441e9c:	e1a03001 	mov	r3, r1
  441ea0:	e1a0000c 	mov	r0, ip
  441ea4:	e59cc000 	ldr	ip, [ip]
  441ea8:	e1a0e00f 	mov	lr, pc
  441eac:	e59cf1e4 	ldr	pc, [ip, #484]
  441eb0:	e8bd8010 	pop	{r4, pc}

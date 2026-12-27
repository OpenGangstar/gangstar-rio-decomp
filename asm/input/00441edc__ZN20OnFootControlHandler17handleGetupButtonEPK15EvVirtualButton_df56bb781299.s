/* _ZN20OnFootControlHandler17handleGetupButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleGetupButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22095
 * Address: 0x00441edc  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22095
 * Status: analysis listing
 */

00441edc <_ZN20OnFootControlHandler17handleGetupButtonEPK15EvVirtualButton>:
  441edc:	e5913008 	ldr	r3, [r1, #8]
  441ee0:	e3530002 	cmp	r3, #2	; 0x2
  441ee4:	112fff1e 	bxne	lr
  441ee8:	e59f3014 	ldr	r3, [pc, #20]	; 441f04 <_ZN20OnFootControlHandler17handleGetupButtonEPK15EvVirtualButton+0x28>
  441eec:	e79f3003 	ldr	r3, [pc, r3]
  441ef0:	e5933000 	ldr	r3, [r3]
  441ef4:	e5932908 	ldr	r2, [r3, #2312]
  441ef8:	e2822f7d 	add	r2, r2, #500	; 0x1f4
  441efc:	e5832908 	str	r2, [r3, #2312]
  441f00:	e12fff1e 	bx	lr
  441f04:	00a46d00 	.word	0x00a46d00

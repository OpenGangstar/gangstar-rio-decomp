/* _ZN20OnFootControlHandler18handleSprintButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleSprintButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33432
 * Address: 0x00441f08  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33432
 * Status: analysis listing
 */

00441f08 <_ZN20OnFootControlHandler18handleSprintButtonEPK15EvVirtualButton>:
  441f08:	e5913008 	ldr	r3, [r1, #8]
  441f0c:	e3530001 	cmp	r3, #1	; 0x1
  441f10:	0a000004 	beq	441f28 <_ZN20OnFootControlHandler18handleSprintButtonEPK15EvVirtualButton+0x20>
  441f14:	b12fff1e 	bxlt	lr
  441f18:	e3530003 	cmp	r3, #3	; 0x3
  441f1c:	c12fff1e 	bxgt	lr
  441f20:	e5900004 	ldr	r0, [r0, #4]
  441f24:	ea04f8d3 	b	580278 <_ZN9Character13stopSprintingEv>
  441f28:	e5900004 	ldr	r0, [r0, #4]
  441f2c:	ea04f910 	b	580374 <_ZN9Character14startSprintingEv>

/* _ZN15TouchScreenBase6enableEv
 * TouchScreenBase::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5785
 * Address: 0x00531858  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5785
 * Status: analysis listing
 */

00531858 <_ZN15TouchScreenBase6enableEv>:
  531858:	e3a03001 	mov	r3, #1	; 0x1
  53185c:	e5c031d0 	strb	r3, [r0, #464]
  531860:	e12fff1e 	bx	lr

/* _ZN21JetpackControlHandler4exitEv
 * JetpackControlHandler::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33928
 * Address: 0x00440774  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33928
 * Status: analysis listing
 */

00440774 <_ZN21JetpackControlHandler4exitEv>:
  440774:	e59f3014 	ldr	r3, [pc, #20]	; 440790 <_ZN21JetpackControlHandler4exitEv+0x1c>
  440778:	e3a02000 	mov	r2, #0	; 0x0
  44077c:	e79f3003 	ldr	r3, [pc, r3]
  440780:	e5933000 	ldr	r3, [r3]
  440784:	e5c32aae 	strb	r2, [r3, #2734]
  440788:	e5c32aac 	strb	r2, [r3, #2732]
  44078c:	e12fff1e 	bx	lr
  440790:	00a48470 	.word	0x00a48470

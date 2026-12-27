/* _ZNK10TimedScope7getTimeEv
 * TimedScope::getTime() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4877
 * Address: 0x0039151c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4877
 * Status: analysis listing
 */

0039151c <_ZNK10TimedScope7getTimeEv>:
  39151c:	e92d4010 	push	{r4, lr}
  391520:	e1a04000 	mov	r4, r0
  391524:	eb00001f 	bl	3915a8 <_Z9GetDevicev>
  391528:	e590301c 	ldr	r3, [r0, #28]
  39152c:	e1a00003 	mov	r0, r3
  391530:	e5933000 	ldr	r3, [r3]
  391534:	e1a0e00f 	mov	lr, pc
  391538:	e593f00c 	ldr	pc, [r3, #12]
  39153c:	e5943008 	ldr	r3, [r4, #8]
  391540:	e0630000 	rsb	r0, r3, r0
  391544:	e8bd8010 	pop	{r4, pc}

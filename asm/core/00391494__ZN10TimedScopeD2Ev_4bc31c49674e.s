/* _ZN10TimedScopeD2Ev
 * TimedScope::~TimedScope()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1921
 * Address: 0x00391494  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1921
 * Status: analysis listing
 */

00391494 <_ZN10TimedScopeD2Ev>:
  391494:	e92d4010 	push	{r4, lr}
  391498:	e1a04000 	mov	r4, r0
  39149c:	eb000041 	bl	3915a8 <_Z9GetDevicev>
  3914a0:	e590301c 	ldr	r3, [r0, #28]
  3914a4:	e1a00003 	mov	r0, r3
  3914a8:	e5933000 	ldr	r3, [r3]
  3914ac:	e1a0e00f 	mov	lr, pc
  3914b0:	e593f00c 	ldr	pc, [r3, #12]
  3914b4:	e5942008 	ldr	r2, [r4, #8]
  3914b8:	e5941000 	ldr	r1, [r4]
  3914bc:	e0622000 	rsb	r2, r2, r0
  3914c0:	e59f000c 	ldr	r0, [pc, #12]	; 3914d4 <_ZN10TimedScopeD2Ev+0x40>
  3914c4:	e08f0000 	add	r0, pc, r0
  3914c8:	eb15ce8e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3914cc:	e1a00004 	mov	r0, r4
  3914d0:	e8bd8010 	pop	{r4, pc}
  3914d4:	00998af8 	.word	0x00998af8

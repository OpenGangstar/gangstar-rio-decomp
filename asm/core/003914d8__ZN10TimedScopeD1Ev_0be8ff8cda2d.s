/* _ZN10TimedScopeD1Ev
 * TimedScope::~TimedScope()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13250
 * Address: 0x003914d8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13250
 * Status: analysis listing
 */

003914d8 <_ZN10TimedScopeD1Ev>:
  3914d8:	e92d4010 	push	{r4, lr}
  3914dc:	e1a04000 	mov	r4, r0
  3914e0:	eb000030 	bl	3915a8 <_Z9GetDevicev>
  3914e4:	e590301c 	ldr	r3, [r0, #28]
  3914e8:	e1a00003 	mov	r0, r3
  3914ec:	e5933000 	ldr	r3, [r3]
  3914f0:	e1a0e00f 	mov	lr, pc
  3914f4:	e593f00c 	ldr	pc, [r3, #12]
  3914f8:	e5942008 	ldr	r2, [r4, #8]
  3914fc:	e5941000 	ldr	r1, [r4]
  391500:	e0622000 	rsb	r2, r2, r0
  391504:	e59f000c 	ldr	r0, [pc, #12]	; 391518 <_ZN10TimedScopeD1Ev+0x40>
  391508:	e08f0000 	add	r0, pc, r0
  39150c:	eb15ce7d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  391510:	e1a00004 	mov	r0, r4
  391514:	e8bd8010 	pop	{r4, pc}
  391518:	00998ab4 	.word	0x00998ab4

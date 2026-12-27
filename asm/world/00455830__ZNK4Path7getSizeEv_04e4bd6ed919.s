/* _ZNK4Path7getSizeEv
 * Path::getSize() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22323
 * Address: 0x00455830  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22323
 * Status: analysis listing
 */

00455830 <_ZNK4Path7getSizeEv>:
  455830:	e59030a4 	ldr	r3, [r0, #164]
  455834:	e59020a8 	ldr	r2, [r0, #168]
  455838:	e0633002 	rsb	r3, r3, r2
  45583c:	e1a03143 	asr	r3, r3, #2
  455840:	e0830103 	add	r0, r3, r3, lsl #2
  455844:	e0800200 	add	r0, r0, r0, lsl #4
  455848:	e0800400 	add	r0, r0, r0, lsl #8
  45584c:	e0800800 	add	r0, r0, r0, lsl #16
  455850:	e0830080 	add	r0, r3, r0, lsl #1
  455854:	e12fff1e 	bx	lr

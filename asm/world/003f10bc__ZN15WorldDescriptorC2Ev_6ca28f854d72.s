/* _ZN15WorldDescriptorC2Ev
 * WorldDescriptor::WorldDescriptor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32938
 * Address: 0x003f10bc  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32938
 * Status: analysis listing
 */

003f10bc <_ZN15WorldDescriptorC2Ev>:
  3f10bc:	e59f1020 	ldr	r1, [pc, #32]	; 3f10e4 <_ZN15WorldDescriptorC2Ev+0x28>
  3f10c0:	e59f2020 	ldr	r2, [pc, #32]	; 3f10e8 <_ZN15WorldDescriptorC2Ev+0x2c>
  3f10c4:	e08f1001 	add	r1, pc, r1
  3f10c8:	e7912002 	ldr	r2, [r1, r2]
  3f10cc:	e282200c 	add	r2, r2, #12	; 0xc
  3f10d0:	e5802014 	str	r2, [r0, #20]
  3f10d4:	e5802004 	str	r2, [r0, #4]
  3f10d8:	e5802008 	str	r2, [r0, #8]
  3f10dc:	e580200c 	str	r2, [r0, #12]
  3f10e0:	e12fff1e 	bx	lr
  3f10e4:	00a943e0 	.word	0x00a943e0
  3f10e8:	000041b8 	.word	0x000041b8

/* _ZN15WorldDescriptorC1Ev
 * WorldDescriptor::WorldDescriptor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26450
 * Address: 0x003f10ec  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26450
 * Status: analysis listing
 */

003f10ec <_ZN15WorldDescriptorC1Ev>:
  3f10ec:	e59f1020 	ldr	r1, [pc, #32]	; 3f1114 <_ZN15WorldDescriptorC1Ev+0x28>
  3f10f0:	e59f2020 	ldr	r2, [pc, #32]	; 3f1118 <_ZN15WorldDescriptorC1Ev+0x2c>
  3f10f4:	e08f1001 	add	r1, pc, r1
  3f10f8:	e7912002 	ldr	r2, [r1, r2]
  3f10fc:	e282200c 	add	r2, r2, #12	; 0xc
  3f1100:	e5802014 	str	r2, [r0, #20]
  3f1104:	e5802004 	str	r2, [r0, #4]
  3f1108:	e5802008 	str	r2, [r0, #8]
  3f110c:	e580200c 	str	r2, [r0, #12]
  3f1110:	e12fff1e 	bx	lr
  3f1114:	00a943b0 	.word	0x00a943b0
  3f1118:	000041b8 	.word	0x000041b8

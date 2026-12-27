/* _ZN13CLightFactoryC1Eb
 * CLightFactory::CLightFactory(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14428
 * Address: 0x0046c7f4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14428
 * Status: analysis listing
 */

0046c7f4 <_ZN13CLightFactoryC1Eb>:
  46c7f4:	e59f3018 	ldr	r3, [pc, #24]	; 46c814 <_ZN13CLightFactoryC1Eb+0x20>
  46c7f8:	e59f2018 	ldr	r2, [pc, #24]	; 46c818 <_ZN13CLightFactoryC1Eb+0x24>
  46c7fc:	e08f3003 	add	r3, pc, r3
  46c800:	e5c01004 	strb	r1, [r0, #4]
  46c804:	e7932002 	ldr	r2, [r3, r2]
  46c808:	e2822008 	add	r2, r2, #8	; 0x8
  46c80c:	e5802000 	str	r2, [r0]
  46c810:	e12fff1e 	bx	lr
  46c814:	00a18ca8 	.word	0x00a18ca8
  46c818:	00000e78 	.word	0x00000e78

/* _ZN13CLightFactoryC2Eb
 * CLightFactory::CLightFactory(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26197
 * Address: 0x0046c7cc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26197
 * Status: analysis listing
 */

0046c7cc <_ZN13CLightFactoryC2Eb>:
  46c7cc:	e59f3018 	ldr	r3, [pc, #24]	; 46c7ec <_ZN13CLightFactoryC2Eb+0x20>
  46c7d0:	e59f2018 	ldr	r2, [pc, #24]	; 46c7f0 <_ZN13CLightFactoryC2Eb+0x24>
  46c7d4:	e08f3003 	add	r3, pc, r3
  46c7d8:	e5c01004 	strb	r1, [r0, #4]
  46c7dc:	e7932002 	ldr	r2, [r3, r2]
  46c7e0:	e2822008 	add	r2, r2, #8	; 0x8
  46c7e4:	e5802000 	str	r2, [r0]
  46c7e8:	e12fff1e 	bx	lr
  46c7ec:	00a18cd0 	.word	0x00a18cd0
  46c7f0:	00000e78 	.word	0x00000e78

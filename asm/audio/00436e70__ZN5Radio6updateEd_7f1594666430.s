/* _ZN5Radio6updateEd
 * Radio::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24845
 * Address: 0x00436e70  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24845
 * Status: analysis listing
 */

00436e70 <_ZN5Radio6updateEd>:
  436e70:	e590c024 	ldr	ip, [r0, #36]
  436e74:	e31c0001 	tst	ip, #1	; 0x1
  436e78:	012fff1e 	bxeq	lr
  436e7c:	e59010c0 	ldr	r1, [r0, #192]
  436e80:	e3110c01 	tst	r1, #256	; 0x100
  436e84:	112fff1e 	bxne	lr
  436e88:	e31100c0 	tst	r1, #192	; 0xc0
  436e8c:	1a000000 	bne	436e94 <_ZN5Radio6updateEd+0x24>
  436e90:	ea000fde 	b	43ae10 <_ZN13SlideSelector6updateEd>
  436e94:	ea0001ea 	b	437644 <_ZN5Radio12animateSlideEd>

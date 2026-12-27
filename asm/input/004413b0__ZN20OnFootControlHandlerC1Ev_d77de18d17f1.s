/* _ZN20OnFootControlHandlerC1Ev
 * OnFootControlHandler::OnFootControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12949
 * Address: 0x004413b0  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12949
 * Status: analysis listing
 */

004413b0 <_ZN20OnFootControlHandlerC1Ev>:
  4413b0:	e59f3020 	ldr	r3, [pc, #32]	; 4413d8 <_ZN20OnFootControlHandlerC1Ev+0x28>
  4413b4:	eddf7a06 	flds	s15, [pc, #24]
  4413b8:	e59f201c 	ldr	r2, [pc, #28]	; 4413dc <_ZN20OnFootControlHandlerC1Ev+0x2c>
  4413bc:	edc07a02 	fsts	s15, [r0, #8]
  4413c0:	e08f3003 	add	r3, pc, r3
  4413c4:	e7932002 	ldr	r2, [r3, r2]
  4413c8:	e2822008 	add	r2, r2, #8	; 0x8
  4413cc:	e5802000 	str	r2, [r0]
  4413d0:	e12fff1e 	bx	lr
  4413d4:	00000000 	.word	0x00000000
  4413d8:	00a440e4 	.word	0x00a440e4
  4413dc:	00000c20 	.word	0x00000c20

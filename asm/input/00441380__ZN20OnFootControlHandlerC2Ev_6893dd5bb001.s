/* _ZN20OnFootControlHandlerC2Ev
 * OnFootControlHandler::OnFootControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5675
 * Address: 0x00441380  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5675
 * Status: analysis listing
 */

00441380 <_ZN20OnFootControlHandlerC2Ev>:
  441380:	e59f3020 	ldr	r3, [pc, #32]	; 4413a8 <_ZN20OnFootControlHandlerC2Ev+0x28>
  441384:	eddf7a06 	flds	s15, [pc, #24]
  441388:	e59f201c 	ldr	r2, [pc, #28]	; 4413ac <_ZN20OnFootControlHandlerC2Ev+0x2c>
  44138c:	edc07a02 	fsts	s15, [r0, #8]
  441390:	e08f3003 	add	r3, pc, r3
  441394:	e7932002 	ldr	r2, [r3, r2]
  441398:	e2822008 	add	r2, r2, #8	; 0x8
  44139c:	e5802000 	str	r2, [r0]
  4413a0:	e12fff1e 	bx	lr
  4413a4:	00000000 	.word	0x00000000
  4413a8:	00a44114 	.word	0x00a44114
  4413ac:	00000c20 	.word	0x00000c20

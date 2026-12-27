/* _ZN21JetpackControlHandlerC2Ev
 * JetpackControlHandler::JetpackControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32101
 * Address: 0x004405e8  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32101
 * Status: analysis listing
 */

004405e8 <_ZN21JetpackControlHandlerC2Ev>:
  4405e8:	e59f2038 	ldr	r2, [pc, #56]	; 440628 <_ZN21JetpackControlHandlerC2Ev+0x40>
  4405ec:	eddf7a0c 	flds	s15, [pc, #48]
  4405f0:	e59f1034 	ldr	r1, [pc, #52]	; 44062c <_ZN21JetpackControlHandlerC2Ev+0x44>
  4405f4:	edc07a09 	fsts	s15, [r0, #36]
  4405f8:	e08f2002 	add	r2, pc, r2
  4405fc:	edc07a02 	fsts	s15, [r0, #8]
  440600:	edc07a04 	fsts	s15, [r0, #16]
  440604:	edc07a05 	fsts	s15, [r0, #20]
  440608:	e7921001 	ldr	r1, [r2, r1]
  44060c:	edc07a06 	fsts	s15, [r0, #24]
  440610:	edc07a07 	fsts	s15, [r0, #28]
  440614:	edc07a08 	fsts	s15, [r0, #32]
  440618:	e2811008 	add	r1, r1, #8	; 0x8
  44061c:	e5801000 	str	r1, [r0]
  440620:	e12fff1e 	bx	lr
  440624:	00000000 	.word	0x00000000
  440628:	00a44eac 	.word	0x00a44eac
  44062c:	00001024 	.word	0x00001024

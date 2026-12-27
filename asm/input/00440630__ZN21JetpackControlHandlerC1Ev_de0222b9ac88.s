/* _ZN21JetpackControlHandlerC1Ev
 * JetpackControlHandler::JetpackControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21170
 * Address: 0x00440630  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21170
 * Status: analysis listing
 */

00440630 <_ZN21JetpackControlHandlerC1Ev>:
  440630:	e59f2038 	ldr	r2, [pc, #56]	; 440670 <_ZN21JetpackControlHandlerC1Ev+0x40>
  440634:	eddf7a0c 	flds	s15, [pc, #48]
  440638:	e59f1034 	ldr	r1, [pc, #52]	; 440674 <_ZN21JetpackControlHandlerC1Ev+0x44>
  44063c:	edc07a09 	fsts	s15, [r0, #36]
  440640:	e08f2002 	add	r2, pc, r2
  440644:	edc07a02 	fsts	s15, [r0, #8]
  440648:	edc07a04 	fsts	s15, [r0, #16]
  44064c:	edc07a05 	fsts	s15, [r0, #20]
  440650:	e7921001 	ldr	r1, [r2, r1]
  440654:	edc07a06 	fsts	s15, [r0, #24]
  440658:	edc07a07 	fsts	s15, [r0, #28]
  44065c:	edc07a08 	fsts	s15, [r0, #32]
  440660:	e2811008 	add	r1, r1, #8	; 0x8
  440664:	e5801000 	str	r1, [r0]
  440668:	e12fff1e 	bx	lr
  44066c:	00000000 	.word	0x00000000
  440670:	00a44e64 	.word	0x00a44e64
  440674:	00001024 	.word	0x00001024

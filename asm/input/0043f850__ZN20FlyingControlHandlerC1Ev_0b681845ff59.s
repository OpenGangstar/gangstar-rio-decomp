/* _ZN20FlyingControlHandlerC1Ev
 * FlyingControlHandler::FlyingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1800
 * Address: 0x0043f850  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1800
 * Status: analysis listing
 */

0043f850 <_ZN20FlyingControlHandlerC1Ev>:
  43f850:	e59f2034 	ldr	r2, [pc, #52]	; 43f88c <_ZN20FlyingControlHandlerC1Ev+0x3c>
  43f854:	eddf7a0b 	flds	s15, [pc, #44]
  43f858:	e59f1030 	ldr	r1, [pc, #48]	; 43f890 <_ZN20FlyingControlHandlerC1Ev+0x40>
  43f85c:	edc07a08 	fsts	s15, [r0, #32]
  43f860:	e08f2002 	add	r2, pc, r2
  43f864:	edc07a03 	fsts	s15, [r0, #12]
  43f868:	edc07a04 	fsts	s15, [r0, #16]
  43f86c:	edc07a05 	fsts	s15, [r0, #20]
  43f870:	e7921001 	ldr	r1, [r2, r1]
  43f874:	edc07a06 	fsts	s15, [r0, #24]
  43f878:	edc07a07 	fsts	s15, [r0, #28]
  43f87c:	e2811008 	add	r1, r1, #8	; 0x8
  43f880:	e5801000 	str	r1, [r0]
  43f884:	e12fff1e 	bx	lr
  43f888:	00000000 	.word	0x00000000
  43f88c:	00a45c44 	.word	0x00a45c44
  43f890:	00001970 	.word	0x00001970

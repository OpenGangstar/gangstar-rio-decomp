/* _ZN21DrivingControlHandlerC1Ev
 * DrivingControlHandler::DrivingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25905
 * Address: 0x0043e9a4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25905
 * Status: analysis listing
 */

0043e9a4 <_ZN21DrivingControlHandlerC1Ev>:
  43e9a4:	e59f2034 	ldr	r2, [pc, #52]	; 43e9e0 <_ZN21DrivingControlHandlerC1Ev+0x3c>
  43e9a8:	eddf7a0b 	flds	s15, [pc, #44]
  43e9ac:	e59f1030 	ldr	r1, [pc, #48]	; 43e9e4 <_ZN21DrivingControlHandlerC1Ev+0x40>
  43e9b0:	edc07a08 	fsts	s15, [r0, #32]
  43e9b4:	e08f2002 	add	r2, pc, r2
  43e9b8:	edc07a03 	fsts	s15, [r0, #12]
  43e9bc:	edc07a04 	fsts	s15, [r0, #16]
  43e9c0:	edc07a05 	fsts	s15, [r0, #20]
  43e9c4:	e7921001 	ldr	r1, [r2, r1]
  43e9c8:	edc07a06 	fsts	s15, [r0, #24]
  43e9cc:	edc07a07 	fsts	s15, [r0, #28]
  43e9d0:	e2811008 	add	r1, r1, #8	; 0x8
  43e9d4:	e5801000 	str	r1, [r0]
  43e9d8:	e12fff1e 	bx	lr
  43e9dc:	00000000 	.word	0x00000000
  43e9e0:	00a46af0 	.word	0x00a46af0
  43e9e4:	00003e1c 	.word	0x00003e1c

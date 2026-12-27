/* _ZN21DrivingControlHandlerC2Ev
 * DrivingControlHandler::DrivingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23285
 * Address: 0x0043e960  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23285
 * Status: analysis listing
 */

0043e960 <_ZN21DrivingControlHandlerC2Ev>:
  43e960:	e59f2034 	ldr	r2, [pc, #52]	; 43e99c <_ZN21DrivingControlHandlerC2Ev+0x3c>
  43e964:	eddf7a0b 	flds	s15, [pc, #44]
  43e968:	e59f1030 	ldr	r1, [pc, #48]	; 43e9a0 <_ZN21DrivingControlHandlerC2Ev+0x40>
  43e96c:	edc07a08 	fsts	s15, [r0, #32]
  43e970:	e08f2002 	add	r2, pc, r2
  43e974:	edc07a03 	fsts	s15, [r0, #12]
  43e978:	edc07a04 	fsts	s15, [r0, #16]
  43e97c:	edc07a05 	fsts	s15, [r0, #20]
  43e980:	e7921001 	ldr	r1, [r2, r1]
  43e984:	edc07a06 	fsts	s15, [r0, #24]
  43e988:	edc07a07 	fsts	s15, [r0, #28]
  43e98c:	e2811008 	add	r1, r1, #8	; 0x8
  43e990:	e5801000 	str	r1, [r0]
  43e994:	e12fff1e 	bx	lr
  43e998:	00000000 	.word	0x00000000
  43e99c:	00a46b34 	.word	0x00a46b34
  43e9a0:	00003e1c 	.word	0x00003e1c

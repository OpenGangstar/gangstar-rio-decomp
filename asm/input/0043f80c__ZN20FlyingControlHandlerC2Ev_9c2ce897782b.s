/* _ZN20FlyingControlHandlerC2Ev
 * FlyingControlHandler::FlyingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9389
 * Address: 0x0043f80c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9389
 * Status: analysis listing
 */

0043f80c <_ZN20FlyingControlHandlerC2Ev>:
  43f80c:	e59f2034 	ldr	r2, [pc, #52]	; 43f848 <_ZN20FlyingControlHandlerC2Ev+0x3c>
  43f810:	eddf7a0b 	flds	s15, [pc, #44]
  43f814:	e59f1030 	ldr	r1, [pc, #48]	; 43f84c <_ZN20FlyingControlHandlerC2Ev+0x40>
  43f818:	edc07a08 	fsts	s15, [r0, #32]
  43f81c:	e08f2002 	add	r2, pc, r2
  43f820:	edc07a03 	fsts	s15, [r0, #12]
  43f824:	edc07a04 	fsts	s15, [r0, #16]
  43f828:	edc07a05 	fsts	s15, [r0, #20]
  43f82c:	e7921001 	ldr	r1, [r2, r1]
  43f830:	edc07a06 	fsts	s15, [r0, #24]
  43f834:	edc07a07 	fsts	s15, [r0, #28]
  43f838:	e2811008 	add	r1, r1, #8	; 0x8
  43f83c:	e5801000 	str	r1, [r0]
  43f840:	e12fff1e 	bx	lr
  43f844:	00000000 	.word	0x00000000
  43f848:	00a45c88 	.word	0x00a45c88
  43f84c:	00001970 	.word	0x00001970

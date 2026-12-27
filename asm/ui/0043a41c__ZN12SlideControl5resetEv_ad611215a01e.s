/* _ZN12SlideControl5resetEv
 * SlideControl::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2704
 * Address: 0x0043a41c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2704
 * Status: analysis listing
 */

0043a41c <_ZN12SlideControl5resetEv>:
  43a41c:	e5903024 	ldr	r3, [r0, #36]
  43a420:	eddf7a05 	flds	s15, [pc, #20]
  43a424:	edc07a21 	fsts	s15, [r0, #132]
  43a428:	edc07a1f 	fsts	s15, [r0, #124]
  43a42c:	e3c33002 	bic	r3, r3, #2	; 0x2
  43a430:	edc07a20 	fsts	s15, [r0, #128]
  43a434:	e5803024 	str	r3, [r0, #36]
  43a438:	e12fff1e 	bx	lr
  43a43c:	00000000 	.word	0x00000000

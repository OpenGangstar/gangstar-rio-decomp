/* _ZN12GSInGameMenu12_replacementEv
 * GSInGameMenu::_replacement()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9035
 * Address: 0x003c2e7c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9035
 * Status: analysis listing
 */

003c2e7c <_ZN12GSInGameMenu12_replacementEv>:
  3c2e7c:	edd07a25 	flds	s15, [r0, #148]
  3c2e80:	ed907a26 	flds	s14, [r0, #152]
  3c2e84:	ee377a67 	fsubs	s14, s14, s15
  3c2e88:	eddf7a09 	flds	s15, [pc, #36]
  3c2e8c:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  3c2e90:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3c2e94:	e1a0100d 	mov	r1, sp
  3c2e98:	ee677a27 	fmuls	s15, s14, s15
  3c2e9c:	eefd7ae7 	ftosizs	s15, s15
  3c2ea0:	edcd7a01 	fsts	s15, [sp, #4]
  3c2ea4:	edcd7a00 	fsts	s15, [sp]
  3c2ea8:	ebfffe38 	bl	3c2790 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE>
  3c2eac:	e28dd00c 	add	sp, sp, #12	; 0xc
  3c2eb0:	e8bd8000 	pop	{pc}
  3c2eb4:	44000000 	.word	0x44000000

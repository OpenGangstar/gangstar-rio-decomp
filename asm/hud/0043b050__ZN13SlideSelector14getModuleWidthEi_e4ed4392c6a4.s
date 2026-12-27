/* _ZN13SlideSelector14getModuleWidthEi
 * SlideSelector::getModuleWidth(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11519
 * Address: 0x0043b050  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11519
 * Status: analysis listing
 */

0043b050 <_ZN13SlideSelector14getModuleWidthEi>:
  43b050:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  43b054:	eddf7a0f 	flds	s15, [pc, #60]
  43b058:	e24dd014 	sub	sp, sp, #20	; 0x14
  43b05c:	edcd7a03 	fsts	s15, [sp, #12]
  43b060:	e1a02001 	mov	r2, r1
  43b064:	e1a0100d 	mov	r1, sp
  43b068:	edcd7a00 	fsts	s15, [sp]
  43b06c:	edcd7a01 	fsts	s15, [sp, #4]
  43b070:	edcd7a02 	fsts	s15, [sp, #8]
  43b074:	ebffdd17 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  43b078:	eddd7a00 	flds	s15, [sp]
  43b07c:	ed9d7a02 	flds	s14, [sp, #8]
  43b080:	ee777a67 	fsubs	s15, s14, s15
  43b084:	eefd7ae7 	ftosizs	s15, s15
  43b088:	ee170a90 	fmrs	r0, s15
  43b08c:	e6bf0070 	sxth	r0, r0
  43b090:	e28dd014 	add	sp, sp, #20	; 0x14
  43b094:	e8bd8000 	pop	{pc}
  43b098:	00000000 	.word	0x00000000

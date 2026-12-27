/* _ZN12SkyBoxColorsC2Ev
 * SkyBoxColors::SkyBoxColors()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19020
 * Address: 0x0050cdf8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SkyBoxColors
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19020
 * Status: analysis listing
 */

0050cdf8 <_ZN12SkyBoxColorsC2Ev>:
  50cdf8:	e3a02000 	mov	r2, #0	; 0x0
  50cdfc:	eddf7a10 	flds	s15, [pc, #64]
  50ce00:	e5c02000 	strb	r2, [r0]
  50ce04:	edc07a0c 	fsts	s15, [r0, #48]
  50ce08:	e3e02000 	mvn	r2, #0	; 0x0
  50ce0c:	eddf7a0d 	flds	s15, [pc, #52]
  50ce10:	e5802004 	str	r2, [r0, #4]
  50ce14:	edc07a0d 	fsts	s15, [r0, #52]
  50ce18:	e5802008 	str	r2, [r0, #8]
  50ce1c:	e580200c 	str	r2, [r0, #12]
  50ce20:	e5802010 	str	r2, [r0, #16]
  50ce24:	e5802014 	str	r2, [r0, #20]
  50ce28:	e5802018 	str	r2, [r0, #24]
  50ce2c:	e580201c 	str	r2, [r0, #28]
  50ce30:	e5802020 	str	r2, [r0, #32]
  50ce34:	e5802024 	str	r2, [r0, #36]
  50ce38:	e5802028 	str	r2, [r0, #40]
  50ce3c:	e580202c 	str	r2, [r0, #44]
  50ce40:	e12fff1e 	bx	lr
  50ce44:	466a6000 	.word	0x466a6000
  50ce48:	47afc800 	.word	0x47afc800

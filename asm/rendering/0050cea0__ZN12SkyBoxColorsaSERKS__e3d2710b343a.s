/* _ZN12SkyBoxColorsaSERKS_
 * SkyBoxColors::operator=(SkyBoxColors const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16219
 * Address: 0x0050cea0  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SkyBoxColors
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16219
 * Status: analysis listing
 */

0050cea0 <_ZN12SkyBoxColorsaSERKS_>:
  50cea0:	e5d12000 	ldrb	r2, [r1]
  50cea4:	e5c02000 	strb	r2, [r0]
  50cea8:	e5912004 	ldr	r2, [r1, #4]
  50ceac:	e5802004 	str	r2, [r0, #4]
  50ceb0:	e5912008 	ldr	r2, [r1, #8]
  50ceb4:	e5802008 	str	r2, [r0, #8]
  50ceb8:	e591200c 	ldr	r2, [r1, #12]
  50cebc:	e580200c 	str	r2, [r0, #12]
  50cec0:	e5912010 	ldr	r2, [r1, #16]
  50cec4:	e5802010 	str	r2, [r0, #16]
  50cec8:	e5912014 	ldr	r2, [r1, #20]
  50cecc:	e5802014 	str	r2, [r0, #20]
  50ced0:	e5912018 	ldr	r2, [r1, #24]
  50ced4:	e5802018 	str	r2, [r0, #24]
  50ced8:	e591201c 	ldr	r2, [r1, #28]
  50cedc:	e580201c 	str	r2, [r0, #28]
  50cee0:	e5912020 	ldr	r2, [r1, #32]
  50cee4:	e5802020 	str	r2, [r0, #32]
  50cee8:	e5912024 	ldr	r2, [r1, #36]
  50ceec:	e5802024 	str	r2, [r0, #36]
  50cef0:	e5912028 	ldr	r2, [r1, #40]
  50cef4:	e5802028 	str	r2, [r0, #40]
  50cef8:	e591202c 	ldr	r2, [r1, #44]
  50cefc:	e580202c 	str	r2, [r0, #44]
  50cf00:	edd17a0c 	flds	s15, [r1, #48]
  50cf04:	edc07a0c 	fsts	s15, [r0, #48]
  50cf08:	edd17a0d 	flds	s15, [r1, #52]
  50cf0c:	edc07a0d 	fsts	s15, [r0, #52]
  50cf10:	e12fff1e 	bx	lr

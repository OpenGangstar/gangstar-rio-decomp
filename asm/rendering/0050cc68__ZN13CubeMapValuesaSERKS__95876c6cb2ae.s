/* _ZN13CubeMapValuesaSERKS_
 * CubeMapValues::operator=(CubeMapValues const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26255
 * Address: 0x0050cc68  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CubeMapValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26255
 * Status: analysis listing
 */

0050cc68 <_ZN13CubeMapValuesaSERKS_>:
  50cc68:	e5d12000 	ldrb	r2, [r1]
  50cc6c:	e5c02000 	strb	r2, [r0]
  50cc70:	e5912004 	ldr	r2, [r1, #4]
  50cc74:	e5802004 	str	r2, [r0, #4]
  50cc78:	e5912008 	ldr	r2, [r1, #8]
  50cc7c:	e5802008 	str	r2, [r0, #8]
  50cc80:	edd17a03 	flds	s15, [r1, #12]
  50cc84:	edc07a03 	fsts	s15, [r0, #12]
  50cc88:	edd17a04 	flds	s15, [r1, #16]
  50cc8c:	edc07a04 	fsts	s15, [r0, #16]
  50cc90:	e12fff1e 	bx	lr

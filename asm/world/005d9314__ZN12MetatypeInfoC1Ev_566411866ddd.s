/* _ZN12MetatypeInfoC1Ev
 * MetatypeInfo::MetatypeInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5902
 * Address: 0x005d9314  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetatypeInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5902
 * Status: analysis listing
 */

005d9314 <_ZN12MetatypeInfoC1Ev>:
  5d9314:	e3a02000 	mov	r2, #0	; 0x0
  5d9318:	e3e01000 	mvn	r1, #0	; 0x0
  5d931c:	e92d0030 	push	{r4, r5}
  5d9320:	e3a0c02b 	mov	ip, #43	; 0x2b
  5d9324:	e3a04000 	mov	r4, #0	; 0x0
  5d9328:	e3a05000 	mov	r5, #0	; 0x0
  5d932c:	e5c02032 	strb	r2, [r0, #50]
  5d9330:	e1c041f8 	strd	r4, [r0, #24]
  5d9334:	e580c010 	str	ip, [r0, #16]
  5d9338:	e5c01030 	strb	r1, [r0, #48]
  5d933c:	e5802024 	str	r2, [r0, #36]
  5d9340:	e5802028 	str	r2, [r0, #40]
  5d9344:	e580202c 	str	r2, [r0, #44]
  5d9348:	e5802000 	str	r2, [r0]
  5d934c:	e5802008 	str	r2, [r0, #8]
  5d9350:	e580100c 	str	r1, [r0, #12]
  5d9354:	e5c02031 	strb	r2, [r0, #49]
  5d9358:	e8bd0030 	pop	{r4, r5}
  5d935c:	e12fff1e 	bx	lr

/* _ZN12MetatypeInfoC2Ev
 * MetatypeInfo::MetatypeInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35889
 * Address: 0x005d92c8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetatypeInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35889
 * Status: analysis listing
 */

005d92c8 <_ZN12MetatypeInfoC2Ev>:
  5d92c8:	e3a02000 	mov	r2, #0	; 0x0
  5d92cc:	e3e01000 	mvn	r1, #0	; 0x0
  5d92d0:	e92d0030 	push	{r4, r5}
  5d92d4:	e3a0c02b 	mov	ip, #43	; 0x2b
  5d92d8:	e3a04000 	mov	r4, #0	; 0x0
  5d92dc:	e3a05000 	mov	r5, #0	; 0x0
  5d92e0:	e5c02032 	strb	r2, [r0, #50]
  5d92e4:	e1c041f8 	strd	r4, [r0, #24]
  5d92e8:	e580c010 	str	ip, [r0, #16]
  5d92ec:	e5c01030 	strb	r1, [r0, #48]
  5d92f0:	e5802024 	str	r2, [r0, #36]
  5d92f4:	e5802028 	str	r2, [r0, #40]
  5d92f8:	e580202c 	str	r2, [r0, #44]
  5d92fc:	e5802000 	str	r2, [r0]
  5d9300:	e5802008 	str	r2, [r0, #8]
  5d9304:	e580100c 	str	r1, [r0, #12]
  5d9308:	e5c02031 	strb	r2, [r0, #49]
  5d930c:	e8bd0030 	pop	{r4, r5}
  5d9310:	e12fff1e 	bx	lr

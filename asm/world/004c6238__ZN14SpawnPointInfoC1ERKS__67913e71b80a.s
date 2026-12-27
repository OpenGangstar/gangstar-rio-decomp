/* _ZN14SpawnPointInfoC1ERKS_
 * SpawnPointInfo::SpawnPointInfo(SpawnPointInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27417
 * Address: 0x004c6238  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPointInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27417
 * Status: analysis listing
 */

004c6238 <_ZN14SpawnPointInfoC1ERKS_>:
  4c6238:	e92d0030 	push	{r4, r5}
  4c623c:	e5d12000 	ldrb	r2, [r1]
  4c6240:	e2813010 	add	r3, r1, #16	; 0x10
  4c6244:	e1a0c000 	mov	ip, r0
  4c6248:	e1a04001 	mov	r4, r1
  4c624c:	e2805010 	add	r5, r0, #16	; 0x10
  4c6250:	e5c02000 	strb	r2, [r0]
  4c6254:	edd17a01 	flds	s15, [r1, #4]
  4c6258:	edc07a01 	fsts	s15, [r0, #4]
  4c625c:	edd17a02 	flds	s15, [r1, #8]
  4c6260:	edc07a02 	fsts	s15, [r0, #8]
  4c6264:	edd17a03 	flds	s15, [r1, #12]
  4c6268:	edc07a03 	fsts	s15, [r0, #12]
  4c626c:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  4c6270:	e885000f 	stm	r5, {r0, r1, r2, r3}
  4c6274:	e5943020 	ldr	r3, [r4, #32]
  4c6278:	e1a0000c 	mov	r0, ip
  4c627c:	e58c3020 	str	r3, [ip, #32]
  4c6280:	e5943024 	ldr	r3, [r4, #36]
  4c6284:	e58c3024 	str	r3, [ip, #36]
  4c6288:	edd47a0a 	flds	s15, [r4, #40]
  4c628c:	edcc7a0a 	fsts	s15, [ip, #40]
  4c6290:	e8bd0030 	pop	{r4, r5}
  4c6294:	e12fff1e 	bx	lr

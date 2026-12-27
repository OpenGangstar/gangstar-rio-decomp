/* _ZNK18SunOcclusionVolume8GetPointEiiii
 * SunOcclusionVolume::GetPoint(int, int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29497
 * Address: 0x00513b6c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionVolume; source candidate from embedded path
 * Source file candidate: SunOcclusionVolume.cpp
 * Section: .text
 * Alias symbol indices: 29497
 * Status: analysis listing
 */

00513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>:
  513b6c:	e92d0030 	push	{r4, r5}
  513b70:	e590c020 	ldr	ip, [r0, #32]
  513b74:	e5904024 	ldr	r4, [r0, #36]
  513b78:	e1c11fc1 	bic	r1, r1, r1, asr #31
  513b7c:	e5905028 	ldr	r5, [r0, #40]
  513b80:	e15c0001 	cmp	ip, r1
  513b84:	e1c22fc2 	bic	r2, r2, r2, asr #31
  513b88:	e1c33fc3 	bic	r3, r3, r3, asr #31
  513b8c:	d24c1001 	suble	r1, ip, #1	; 0x1
  513b90:	e1520004 	cmp	r2, r4
  513b94:	a2442001 	subge	r2, r4, #1	; 0x1
  513b98:	e1550003 	cmp	r5, r3
  513b9c:	d2453001 	suble	r3, r5, #1	; 0x1
  513ba0:	e590502c 	ldr	r5, [r0, #44]
  513ba4:	e5900000 	ldr	r0, [r0]
  513ba8:	e0222394 	mla	r2, r4, r3, r2
  513bac:	e59d3008 	ldr	r3, [sp, #8]
  513bb0:	e0211395 	mla	r1, r5, r3, r1
  513bb4:	e022129c 	mla	r2, ip, r2, r1
  513bb8:	e2821007 	add	r1, r2, #7	; 0x7
  513bbc:	e3520000 	cmp	r2, #0	; 0x0
  513bc0:	e2023007 	and	r3, r2, #7	; 0x7
  513bc4:	b1a02001 	movlt	r2, r1
  513bc8:	e7d021c2 	ldrb	r2, [r0, r2, asr #3]
  513bcc:	e1a03352 	asr	r3, r2, r3
  513bd0:	e2033001 	and	r3, r3, #1	; 0x1
  513bd4:	ee073a90 	fmsr	s15, r3
  513bd8:	eef87a67 	fuitos	s15, s15
  513bdc:	ee170a90 	fmrs	r0, s15
  513be0:	e8bd0030 	pop	{r4, r5}
  513be4:	e12fff1e 	bx	lr

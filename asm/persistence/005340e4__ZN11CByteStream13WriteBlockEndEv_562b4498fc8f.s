/* _ZN11CByteStream13WriteBlockEndEv
 * CByteStream::WriteBlockEnd()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19715
 * Address: 0x005340e4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19715
 * Status: analysis listing
 */

005340e4 <_ZN11CByteStream13WriteBlockEndEv>:
  5340e4:	e92d4070 	push	{r4, r5, r6, lr}
  5340e8:	e5903014 	ldr	r3, [r0, #20]
  5340ec:	e590500c 	ldr	r5, [r0, #12]
  5340f0:	e1a04000 	mov	r4, r0
  5340f4:	e2432004 	sub	r2, r3, #4	; 0x4
  5340f8:	e5133004 	ldr	r3, [r3, #-4]
  5340fc:	e2451002 	sub	r1, r5, #2	; 0x2
  534100:	e5802014 	str	r2, [r0, #20]
  534104:	e0631001 	rsb	r1, r3, r1
  534108:	e580300c 	str	r3, [r0, #12]
  53410c:	e6ff1071 	uxth	r1, r1
  534110:	ebfffc2d 	bl	5331cc <_ZN11CByteStream5WriteEt>
  534114:	e584500c 	str	r5, [r4, #12]
  534118:	e1a00004 	mov	r0, r4
  53411c:	e3a01055 	mov	r1, #85	; 0x55
  534120:	e8bd4070 	pop	{r4, r5, r6, lr}
  534124:	eafffb9f 	b	532fa8 <_ZN11CByteStream5WriteEc>

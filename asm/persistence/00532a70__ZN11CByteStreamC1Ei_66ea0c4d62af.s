/* _ZN11CByteStreamC1Ei
 * CByteStream::CByteStream(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28486
 * Address: 0x00532a70  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28486
 * Status: analysis listing
 */

00532a70 <_ZN11CByteStreamC1Ei>:
  532a70:	e92d4070 	push	{r4, r5, r6, lr}
  532a74:	e1a04000 	mov	r4, r0
  532a78:	e3a05000 	mov	r5, #0	; 0x0
  532a7c:	e1a00001 	mov	r0, r1
  532a80:	e5841004 	str	r1, [r4, #4]
  532a84:	e5845010 	str	r5, [r4, #16]
  532a88:	e5845014 	str	r5, [r4, #20]
  532a8c:	e5845018 	str	r5, [r4, #24]
  532a90:	e584501c 	str	r5, [r4, #28]
  532a94:	e5845020 	str	r5, [r4, #32]
  532a98:	e5845024 	str	r5, [r4, #36]
  532a9c:	e5845028 	str	r5, [r4, #40]
  532aa0:	e584502c 	str	r5, [r4, #44]
  532aa4:	e5845030 	str	r5, [r4, #48]
  532aa8:	e5845008 	str	r5, [r4, #8]
  532aac:	e584500c 	str	r5, [r4, #12]
  532ab0:	ebf966ea 	bl	38c660 <_Znaj>
  532ab4:	e3a03001 	mov	r3, #1	; 0x1
  532ab8:	e5c45034 	strb	r5, [r4, #52]
  532abc:	e5c43035 	strb	r3, [r4, #53]
  532ac0:	e5840000 	str	r0, [r4]
  532ac4:	e1a00004 	mov	r0, r4
  532ac8:	e8bd8070 	pop	{r4, r5, r6, pc}

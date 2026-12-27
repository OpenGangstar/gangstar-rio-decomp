/* _ZN11CByteStreamC2Ei
 * CByteStream::CByteStream(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12774
 * Address: 0x00532a14  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12774
 * Status: analysis listing
 */

00532a14 <_ZN11CByteStreamC2Ei>:
  532a14:	e92d4070 	push	{r4, r5, r6, lr}
  532a18:	e1a04000 	mov	r4, r0
  532a1c:	e3a05000 	mov	r5, #0	; 0x0
  532a20:	e1a00001 	mov	r0, r1
  532a24:	e5841004 	str	r1, [r4, #4]
  532a28:	e5845010 	str	r5, [r4, #16]
  532a2c:	e5845014 	str	r5, [r4, #20]
  532a30:	e5845018 	str	r5, [r4, #24]
  532a34:	e584501c 	str	r5, [r4, #28]
  532a38:	e5845020 	str	r5, [r4, #32]
  532a3c:	e5845024 	str	r5, [r4, #36]
  532a40:	e5845028 	str	r5, [r4, #40]
  532a44:	e584502c 	str	r5, [r4, #44]
  532a48:	e5845030 	str	r5, [r4, #48]
  532a4c:	e5845008 	str	r5, [r4, #8]
  532a50:	e584500c 	str	r5, [r4, #12]
  532a54:	ebf96701 	bl	38c660 <_Znaj>
  532a58:	e3a03001 	mov	r3, #1	; 0x1
  532a5c:	e5c45034 	strb	r5, [r4, #52]
  532a60:	e5c43035 	strb	r3, [r4, #53]
  532a64:	e5840000 	str	r0, [r4]
  532a68:	e1a00004 	mov	r0, r4
  532a6c:	e8bd8070 	pop	{r4, r5, r6, pc}

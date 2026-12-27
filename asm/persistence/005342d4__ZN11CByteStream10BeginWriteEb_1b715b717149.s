/* _ZN11CByteStream10BeginWriteEb
 * CByteStream::BeginWrite(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4195
 * Address: 0x005342d4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4195
 * Status: analysis listing
 */

005342d4 <_ZN11CByteStream10BeginWriteEb>:
  5342d4:	e92d4010 	push	{r4, lr}
  5342d8:	e5c01035 	strb	r1, [r0, #53]
  5342dc:	e3041354 	movw	r1, #17236	; 0x4354
  5342e0:	e1a04000 	mov	r4, r0
  5342e4:	e3441449 	movt	r1, #17481	; 0x4449
  5342e8:	e3a03001 	mov	r3, #1	; 0x1
  5342ec:	e5c03034 	strb	r3, [r0, #52]
  5342f0:	e3a03000 	mov	r3, #0	; 0x0
  5342f4:	e580300c 	str	r3, [r0, #12]
  5342f8:	ebfffbd8 	bl	533260 <_ZN11CByteStream8WriteIntEi>
  5342fc:	e1a00004 	mov	r0, r4
  534300:	e3e01000 	mvn	r1, #0	; 0x0
  534304:	ebfffbd5 	bl	533260 <_ZN11CByteStream8WriteIntEi>
  534308:	e1a00004 	mov	r0, r4
  53430c:	e5d41035 	ldrb	r1, [r4, #53]
  534310:	e8bd4010 	pop	{r4, lr}
  534314:	eafffada 	b	532e84 <_ZN11CByteStream9WriteBoolEb>

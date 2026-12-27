/* _ZN16CCustomPakReaderC2EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb
 * CCustomPakReader::CCustomPakReader(boost::intrusive_ptr<glitch::io::IReadFile>, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32398
 * Address: 0x004688c4  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomPakReader; source candidate from embedded path
 * Source file candidate: CCustomPakReader.cpp
 * Section: .text
 * Alias symbol indices: 32398
 * Status: analysis listing
 */

004688c4 <_ZN16CCustomPakReaderC2EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb>:
  4688c4:	e59fc098 	ldr	ip, [pc, #152]	; 468964 <_ZN16CCustomPakReaderC2EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb+0xa0>
  4688c8:	e92d4070 	push	{r4, r5, r6, lr}
  4688cc:	e1a04000 	mov	r4, r0
  4688d0:	e59f0090 	ldr	r0, [pc, #144]	; 468968 <_ZN16CCustomPakReaderC2EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb+0xa4>
  4688d4:	e08fc00c 	add	ip, pc, ip
  4688d8:	e3a05000 	mov	r5, #0	; 0x0
  4688dc:	e5845004 	str	r5, [r4, #4]
  4688e0:	e1a05002 	mov	r5, r2
  4688e4:	e1a06003 	mov	r6, r3
  4688e8:	e79c0000 	ldr	r0, [ip, r0]
  4688ec:	e2800008 	add	r0, r0, #8	; 0x8
  4688f0:	e5840000 	str	r0, [r4]
  4688f4:	e5910000 	ldr	r0, [r1]
  4688f8:	e3500000 	cmp	r0, #0	; 0x0
  4688fc:	e5840008 	str	r0, [r4, #8]
  468900:	0a000002 	beq	468910 <_ZN16CCustomPakReaderC2EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb+0x4c>
  468904:	e2800004 	add	r0, r0, #4	; 0x4
  468908:	e3a01001 	mov	r1, #1	; 0x1
  46890c:	ebfc78cb 	bl	386c40 <__aeabi_uwrite8+0x610>
  468910:	e5942008 	ldr	r2, [r4, #8]
  468914:	e3a03000 	mov	r3, #0	; 0x0
  468918:	e5c4502c 	strb	r5, [r4, #44]
  46891c:	e1520003 	cmp	r2, r3
  468920:	e5843028 	str	r3, [r4, #40]
  468924:	e5c4602d 	strb	r6, [r4, #45]
  468928:	e584301c 	str	r3, [r4, #28]
  46892c:	e5843020 	str	r3, [r4, #32]
  468930:	e5843024 	str	r3, [r4, #36]
  468934:	0a000008 	beq	46895c <_ZN16CCustomPakReaderC2EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb+0x98>
  468938:	e1a00004 	mov	r0, r4
  46893c:	eb00006b 	bl	468af0 <_ZN16CCustomPakReader15scanLocalHeaderEv>
  468940:	e5940020 	ldr	r0, [r4, #32]
  468944:	e5941024 	ldr	r1, [r4, #36]
  468948:	e0601001 	rsb	r1, r0, r1
  46894c:	e1a01241 	asr	r1, r1, #4
  468950:	e3510001 	cmp	r1, #1	; 0x1
  468954:	9a000000 	bls	46895c <_ZN16CCustomPakReaderC2EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb+0x98>
  468958:	eb00915a 	bl	48cec8 <_ZN6glitch4core8heapsortI19SCustomPakFileEntryEEvPT_i>
  46895c:	e1a00004 	mov	r0, r4
  468960:	e8bd8070 	pop	{r4, r5, r6, pc}
  468964:	00a1cbd0 	.word	0x00a1cbd0
  468968:	00001100 	.word	0x00001100

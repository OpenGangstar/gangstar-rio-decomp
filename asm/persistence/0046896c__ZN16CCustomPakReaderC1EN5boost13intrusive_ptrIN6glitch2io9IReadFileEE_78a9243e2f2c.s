/* _ZN16CCustomPakReaderC1EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb
 * CCustomPakReader::CCustomPakReader(boost::intrusive_ptr<glitch::io::IReadFile>, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15562
 * Address: 0x0046896c  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomPakReader; source candidate from embedded path
 * Source file candidate: CCustomPakReader.cpp
 * Section: .text
 * Alias symbol indices: 15562
 * Status: analysis listing
 */

0046896c <_ZN16CCustomPakReaderC1EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb>:
  46896c:	e59fc098 	ldr	ip, [pc, #152]	; 468a0c <_ZN16CCustomPakReaderC1EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb+0xa0>
  468970:	e92d4070 	push	{r4, r5, r6, lr}
  468974:	e1a04000 	mov	r4, r0
  468978:	e59f0090 	ldr	r0, [pc, #144]	; 468a10 <_ZN16CCustomPakReaderC1EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb+0xa4>
  46897c:	e08fc00c 	add	ip, pc, ip
  468980:	e3a05000 	mov	r5, #0	; 0x0
  468984:	e5845004 	str	r5, [r4, #4]
  468988:	e1a05002 	mov	r5, r2
  46898c:	e1a06003 	mov	r6, r3
  468990:	e79c0000 	ldr	r0, [ip, r0]
  468994:	e2800008 	add	r0, r0, #8	; 0x8
  468998:	e5840000 	str	r0, [r4]
  46899c:	e5910000 	ldr	r0, [r1]
  4689a0:	e3500000 	cmp	r0, #0	; 0x0
  4689a4:	e5840008 	str	r0, [r4, #8]
  4689a8:	0a000002 	beq	4689b8 <_ZN16CCustomPakReaderC1EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb+0x4c>
  4689ac:	e2800004 	add	r0, r0, #4	; 0x4
  4689b0:	e3a01001 	mov	r1, #1	; 0x1
  4689b4:	ebfc78a1 	bl	386c40 <__aeabi_uwrite8+0x610>
  4689b8:	e5942008 	ldr	r2, [r4, #8]
  4689bc:	e3a03000 	mov	r3, #0	; 0x0
  4689c0:	e5c4502c 	strb	r5, [r4, #44]
  4689c4:	e1520003 	cmp	r2, r3
  4689c8:	e5843028 	str	r3, [r4, #40]
  4689cc:	e5c4602d 	strb	r6, [r4, #45]
  4689d0:	e584301c 	str	r3, [r4, #28]
  4689d4:	e5843020 	str	r3, [r4, #32]
  4689d8:	e5843024 	str	r3, [r4, #36]
  4689dc:	0a000008 	beq	468a04 <_ZN16CCustomPakReaderC1EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb+0x98>
  4689e0:	e1a00004 	mov	r0, r4
  4689e4:	eb000041 	bl	468af0 <_ZN16CCustomPakReader15scanLocalHeaderEv>
  4689e8:	e5940020 	ldr	r0, [r4, #32]
  4689ec:	e5941024 	ldr	r1, [r4, #36]
  4689f0:	e0601001 	rsb	r1, r0, r1
  4689f4:	e1a01241 	asr	r1, r1, #4
  4689f8:	e3510001 	cmp	r1, #1	; 0x1
  4689fc:	9a000000 	bls	468a04 <_ZN16CCustomPakReaderC1EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb+0x98>
  468a00:	eb009130 	bl	48cec8 <_ZN6glitch4core8heapsortI19SCustomPakFileEntryEEvPT_i>
  468a04:	e1a00004 	mov	r0, r4
  468a08:	e8bd8070 	pop	{r4, r5, r6, pc}
  468a0c:	00a1cb28 	.word	0x00a1cb28
  468a10:	00001100 	.word	0x00001100

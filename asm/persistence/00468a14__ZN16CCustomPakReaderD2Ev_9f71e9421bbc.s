/* _ZN16CCustomPakReaderD2Ev
 * CCustomPakReader::~CCustomPakReader()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30880
 * Address: 0x00468a14  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomPakReader; source candidate from embedded path
 * Source file candidate: CCustomPakReader.cpp
 * Section: .text
 * Alias symbol indices: 30880
 * Status: analysis listing
 */

00468a14 <_ZN16CCustomPakReaderD2Ev>:
  468a14:	e59f3050 	ldr	r3, [pc, #80]	; 468a6c <_ZN16CCustomPakReaderD2Ev+0x58>
  468a18:	e59f2050 	ldr	r2, [pc, #80]	; 468a70 <_ZN16CCustomPakReaderD2Ev+0x5c>
  468a1c:	e92d4010 	push	{r4, lr}
  468a20:	e08f3003 	add	r3, pc, r3
  468a24:	e1a04000 	mov	r4, r0
  468a28:	e590001c 	ldr	r0, [r0, #28]
  468a2c:	e7932002 	ldr	r2, [r3, r2]
  468a30:	e3500000 	cmp	r0, #0	; 0x0
  468a34:	e2822008 	add	r2, r2, #8	; 0x8
  468a38:	e5842000 	str	r2, [r4]
  468a3c:	0a000000 	beq	468a44 <_ZN16CCustomPakReaderD2Ev+0x30>
  468a40:	ebfc8f09 	bl	38c66c <_ZdaPv>
  468a44:	e5940020 	ldr	r0, [r4, #32]
  468a48:	e3500000 	cmp	r0, #0	; 0x0
  468a4c:	0a000000 	beq	468a54 <_ZN16CCustomPakReaderD2Ev+0x40>
  468a50:	ebfc8ea9 	bl	38c4fc <_Z10GlitchFreePv>
  468a54:	e5940008 	ldr	r0, [r4, #8]
  468a58:	e3500000 	cmp	r0, #0	; 0x0
  468a5c:	0a000000 	beq	468a64 <_ZN16CCustomPakReaderD2Ev+0x50>
  468a60:	ebfc82dd 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  468a64:	e1a00004 	mov	r0, r4
  468a68:	e8bd8010 	pop	{r4, pc}
  468a6c:	00a1ca84 	.word	0x00a1ca84
  468a70:	00001100 	.word	0x00001100

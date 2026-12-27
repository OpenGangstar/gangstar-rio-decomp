/* _ZN16CCustomPakReaderD1Ev
 * CCustomPakReader::~CCustomPakReader()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5498
 * Address: 0x00468a74  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomPakReader; source candidate from embedded path
 * Source file candidate: CCustomPakReader.cpp
 * Section: .text
 * Alias symbol indices: 5498
 * Status: analysis listing
 */

00468a74 <_ZN16CCustomPakReaderD1Ev>:
  468a74:	e59f3050 	ldr	r3, [pc, #80]	; 468acc <_ZN16CCustomPakReaderD1Ev+0x58>
  468a78:	e59f2050 	ldr	r2, [pc, #80]	; 468ad0 <_ZN16CCustomPakReaderD1Ev+0x5c>
  468a7c:	e92d4010 	push	{r4, lr}
  468a80:	e08f3003 	add	r3, pc, r3
  468a84:	e1a04000 	mov	r4, r0
  468a88:	e590001c 	ldr	r0, [r0, #28]
  468a8c:	e7932002 	ldr	r2, [r3, r2]
  468a90:	e3500000 	cmp	r0, #0	; 0x0
  468a94:	e2822008 	add	r2, r2, #8	; 0x8
  468a98:	e5842000 	str	r2, [r4]
  468a9c:	0a000000 	beq	468aa4 <_ZN16CCustomPakReaderD1Ev+0x30>
  468aa0:	ebfc8ef1 	bl	38c66c <_ZdaPv>
  468aa4:	e5940020 	ldr	r0, [r4, #32]
  468aa8:	e3500000 	cmp	r0, #0	; 0x0
  468aac:	0a000000 	beq	468ab4 <_ZN16CCustomPakReaderD1Ev+0x40>
  468ab0:	ebfc8e91 	bl	38c4fc <_Z10GlitchFreePv>
  468ab4:	e5940008 	ldr	r0, [r4, #8]
  468ab8:	e3500000 	cmp	r0, #0	; 0x0
  468abc:	0a000000 	beq	468ac4 <_ZN16CCustomPakReaderD1Ev+0x50>
  468ac0:	ebfc82c5 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  468ac4:	e1a00004 	mov	r0, r4
  468ac8:	e8bd8010 	pop	{r4, pc}
  468acc:	00a1ca24 	.word	0x00a1ca24
  468ad0:	00001100 	.word	0x00001100

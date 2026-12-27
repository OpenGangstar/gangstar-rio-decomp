/* _Z21NativeSetShowTutorialRKN7gameswf12FunctionCallE
 * NativeSetShowTutorial(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7627
 * Address: 0x005a08a8  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7627
 * Status: analysis listing
 */

005a08a8 <_Z21NativeSetShowTutorialRKN7gameswf12FunctionCallE>:
  5a08a8:	e92d4030 	push	{r4, r5, lr}
  5a08ac:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5a08b0:	e1a05000 	mov	r5, r0
  5a08b4:	ebfb0178 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a08b8:	e595300c 	ldr	r3, [r5, #12]
  5a08bc:	e5933000 	ldr	r3, [r3]
  5a08c0:	e1a04000 	mov	r4, r0
  5a08c4:	e5950014 	ldr	r0, [r5, #20]
  5a08c8:	e0800080 	add	r0, r0, r0, lsl #1
  5a08cc:	e0830100 	add	r0, r3, r0, lsl #2
  5a08d0:	eb11dec0 	bl	a183d8 <_ZNK7gameswf7ASValue6toBoolEv>
  5a08d4:	e5943000 	ldr	r3, [r4]
  5a08d8:	e3500000 	cmp	r0, #0	; 0x0
  5a08dc:	e1a0000d 	mov	r0, sp
  5a08e0:	13833001 	orrne	r3, r3, #1	; 0x1
  5a08e4:	03c33001 	biceq	r3, r3, #1	; 0x1
  5a08e8:	e5843000 	str	r3, [r4]
  5a08ec:	e1a0400d 	mov	r4, sp
  5a08f0:	ebfad44a 	bl	455a20 <_ZN11PreferencesC1Ev>
  5a08f4:	ebfada73 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5a08f8:	e1a01000 	mov	r1, r0
  5a08fc:	e1a0000d 	mov	r0, sp
  5a0900:	ebfad474 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  5a0904:	e1a0000d 	mov	r0, sp
  5a0908:	ebfad45e 	bl	455a88 <_ZN11PreferencesD1Ev>
  5a090c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5a0910:	e8bd8030 	pop	{r4, r5, pc}

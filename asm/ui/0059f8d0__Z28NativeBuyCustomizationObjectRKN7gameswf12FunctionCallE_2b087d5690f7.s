/* _Z28NativeBuyCustomizationObjectRKN7gameswf12FunctionCallE
 * NativeBuyCustomizationObject(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23733
 * Address: 0x0059f8d0  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23733
 * Status: analysis listing
 */

0059f8d0 <_Z28NativeBuyCustomizationObjectRKN7gameswf12FunctionCallE>:
  59f8d0:	e59f108c 	ldr	r1, [pc, #140]	; 59f964 <_Z28NativeBuyCustomizationObjectRKN7gameswf12FunctionCallE+0x94>
  59f8d4:	e3073af0 	movw	r3, #31472	; 0x7af0
  59f8d8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  59f8dc:	e79f1001 	ldr	r1, [pc, r1]
  59f8e0:	e3403001 	movt	r3, #1	; 0x1
  59f8e4:	e5902014 	ldr	r2, [r0, #20]
  59f8e8:	e5911000 	ldr	r1, [r1]
  59f8ec:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  59f8f0:	e590000c 	ldr	r0, [r0, #12]
  59f8f4:	e1a0400d 	mov	r4, sp
  59f8f8:	e0822082 	add	r2, r2, r2, lsl #1
  59f8fc:	e59fc064 	ldr	ip, [pc, #100]	; 59f968 <_Z28NativeBuyCustomizationObjectRKN7gameswf12FunctionCallE+0x98>
  59f900:	e7911003 	ldr	r1, [r1, r3]
  59f904:	e5903000 	ldr	r3, [r0]
  59f908:	e79fc00c 	ldr	ip, [pc, ip]
  59f90c:	e5915010 	ldr	r5, [r1, #16]
  59f910:	e0830102 	add	r0, r3, r2, lsl #2
  59f914:	e59c7000 	ldr	r7, [ip]
  59f918:	e5953000 	ldr	r3, [r5]
  59f91c:	e5936008 	ldr	r6, [r3, #8]
  59f920:	eb11e264 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  59f924:	e1a02007 	mov	r2, r7
  59f928:	ec410b16 	vmov	d6, r0, r1
  59f92c:	eefd7bc6 	ftosizd	s15, d6
  59f930:	e1a00005 	mov	r0, r5
  59f934:	ee171a90 	fmrs	r1, s15
  59f938:	e12fff36 	blx	r6
  59f93c:	ebf7c4fb 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  59f940:	e59f2024 	ldr	r2, [pc, #36]	; 59f96c <_Z28NativeBuyCustomizationObjectRKN7gameswf12FunctionCallE+0x9c>
  59f944:	e08f2002 	add	r2, pc, r2
  59f948:	e1a01000 	mov	r1, r0
  59f94c:	e1a0000d 	mov	r0, sp
  59f950:	eb005868 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  59f954:	e1a0000d 	mov	r0, sp
  59f958:	eb0de3a6 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  59f95c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  59f960:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  59f964:	008ea3a8 	.word	0x008ea3a8
  59f968:	008e92e4 	.word	0x008e92e4
  59f96c:	007b033c 	.word	0x007b033c

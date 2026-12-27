/* _Z17NativeCloseMapTabRKN7gameswf12FunctionCallE
 * NativeCloseMapTab(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 596
 * Address: 0x005b0ddc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 596
 * Status: analysis listing
 */

005b0ddc <_Z17NativeCloseMapTabRKN7gameswf12FunctionCallE>:
  5b0ddc:	e92d4010 	push	{r4, lr}
  5b0de0:	e24dd028 	sub	sp, sp, #40	; 0x28
  5b0de4:	ebf77fd1 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5b0de8:	e59f2020 	ldr	r2, [pc, #32]	; 5b0e10 <_Z17NativeCloseMapTabRKN7gameswf12FunctionCallE+0x34>
  5b0dec:	e1a0400d 	mov	r4, sp
  5b0df0:	e08f2002 	add	r2, pc, r2
  5b0df4:	e1a01000 	mov	r1, r0
  5b0df8:	e1a0000d 	mov	r0, sp
  5b0dfc:	eb00133d 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5b0e00:	e1a0000d 	mov	r0, sp
  5b0e04:	eb0d9e7b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5b0e08:	e28dd028 	add	sp, sp, #40	; 0x28
  5b0e0c:	e8bd8010 	pop	{r4, pc}
  5b0e10:	0079f6c8 	.word	0x0079f6c8

/* _Z16NativeOpenMapTabRKN7gameswf12FunctionCallE
 * NativeOpenMapTab(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8422
 * Address: 0x005b0da4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8422
 * Status: analysis listing
 */

005b0da4 <_Z16NativeOpenMapTabRKN7gameswf12FunctionCallE>:
  5b0da4:	e92d4010 	push	{r4, lr}
  5b0da8:	e24dd028 	sub	sp, sp, #40	; 0x28
  5b0dac:	ebf77fdf 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5b0db0:	e59f2020 	ldr	r2, [pc, #32]	; 5b0dd8 <_Z16NativeOpenMapTabRKN7gameswf12FunctionCallE+0x34>
  5b0db4:	e1a0400d 	mov	r4, sp
  5b0db8:	e08f2002 	add	r2, pc, r2
  5b0dbc:	e1a01000 	mov	r1, r0
  5b0dc0:	e1a0000d 	mov	r0, sp
  5b0dc4:	eb00134b 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5b0dc8:	e1a0000d 	mov	r0, sp
  5b0dcc:	eb0d9e89 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5b0dd0:	e28dd028 	add	sp, sp, #40	; 0x28
  5b0dd4:	e8bd8010 	pop	{r4, pc}
  5b0dd8:	0079f6e8 	.word	0x0079f6e8

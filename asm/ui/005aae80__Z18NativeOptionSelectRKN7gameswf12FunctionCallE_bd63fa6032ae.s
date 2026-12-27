/* _Z18NativeOptionSelectRKN7gameswf12FunctionCallE
 * NativeOptionSelect(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28831
 * Address: 0x005aae80  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28831
 * Status: analysis listing
 */

005aae80 <_Z18NativeOptionSelectRKN7gameswf12FunctionCallE>:
  5aae80:	e92d4010 	push	{r4, lr}
  5aae84:	e24dd028 	sub	sp, sp, #40	; 0x28
  5aae88:	ebf797a8 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5aae8c:	e59f2020 	ldr	r2, [pc, #32]	; 5aaeb4 <_Z18NativeOptionSelectRKN7gameswf12FunctionCallE+0x34>
  5aae90:	e1a0400d 	mov	r4, sp
  5aae94:	e08f2002 	add	r2, pc, r2
  5aae98:	e1a01000 	mov	r1, r0
  5aae9c:	e1a0000d 	mov	r0, sp
  5aaea0:	eb002b14 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5aaea4:	e1a0000d 	mov	r0, sp
  5aaea8:	eb0db652 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5aaeac:	e28dd028 	add	sp, sp, #40	; 0x28
  5aaeb0:	e8bd8010 	pop	{r4, pc}
  5aaeb4:	007a4fac 	.word	0x007a4fac

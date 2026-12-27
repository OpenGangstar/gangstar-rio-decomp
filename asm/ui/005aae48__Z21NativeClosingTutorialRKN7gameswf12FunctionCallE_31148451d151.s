/* _Z21NativeClosingTutorialRKN7gameswf12FunctionCallE
 * NativeClosingTutorial(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19371
 * Address: 0x005aae48  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19371
 * Status: analysis listing
 */

005aae48 <_Z21NativeClosingTutorialRKN7gameswf12FunctionCallE>:
  5aae48:	e92d4010 	push	{r4, lr}
  5aae4c:	e24dd028 	sub	sp, sp, #40	; 0x28
  5aae50:	ebf797b6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5aae54:	e59f2020 	ldr	r2, [pc, #32]	; 5aae7c <_Z21NativeClosingTutorialRKN7gameswf12FunctionCallE+0x34>
  5aae58:	e1a0400d 	mov	r4, sp
  5aae5c:	e08f2002 	add	r2, pc, r2
  5aae60:	e1a01000 	mov	r1, r0
  5aae64:	e1a0000d 	mov	r0, sp
  5aae68:	eb002b22 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5aae6c:	e1a0000d 	mov	r0, sp
  5aae70:	eb0db660 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5aae74:	e28dd028 	add	sp, sp, #40	; 0x28
  5aae78:	e8bd8010 	pop	{r4, pc}
  5aae7c:	007a5204 	.word	0x007a5204

/* _Z17NativeSetIAPStateRKN7gameswf12FunctionCallE
 * NativeSetIAPState(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29293
 * Address: 0x005b0f94  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29293
 * Status: analysis listing
 */

005b0f94 <_Z17NativeSetIAPStateRKN7gameswf12FunctionCallE>:
  5b0f94:	e92d4010 	push	{r4, lr}
  5b0f98:	e5903014 	ldr	r3, [r0, #20]
  5b0f9c:	e590200c 	ldr	r2, [r0, #12]
  5b0fa0:	e0833083 	add	r3, r3, r3, lsl #1
  5b0fa4:	e5922000 	ldr	r2, [r2]
  5b0fa8:	e0820103 	add	r0, r2, r3, lsl #2
  5b0fac:	eb119cc1 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5b0fb0:	e59f3010 	ldr	r3, [pc, #16]	; 5b0fc8 <_Z17NativeSetIAPStateRKN7gameswf12FunctionCallE+0x34>
  5b0fb4:	e79f3003 	ldr	r3, [pc, r3]
  5b0fb8:	ec410b16 	vmov	d6, r0, r1
  5b0fbc:	eefd7bc6 	ftosizd	s15, d6
  5b0fc0:	edc37a00 	fsts	s15, [r3]
  5b0fc4:	e8bd8010 	pop	{r4, pc}
  5b0fc8:	008d5e6c 	.word	0x008d5e6c

/* _Z19NativeSkipCinematicRKN7gameswf12FunctionCallE
 * NativeSkipCinematic(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32115
 * Address: 0x005a2c58  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32115
 * Status: analysis listing
 */

005a2c58 <_Z19NativeSkipCinematicRKN7gameswf12FunctionCallE>:
  5a2c58:	e92d4010 	push	{r4, lr}
  5a2c5c:	e24dd028 	sub	sp, sp, #40	; 0x28
  5a2c60:	ebf7b7ee 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5a2c64:	ebfecf28 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  5a2c68:	e3500000 	cmp	r0, #0	; 0x0
  5a2c6c:	0a000016 	beq	5a2ccc <_Z19NativeSkipCinematicRKN7gameswf12FunctionCallE+0x74>
  5a2c70:	ebf7b7ea 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5a2c74:	e1a0400d 	mov	r4, sp
  5a2c78:	ebfec90b 	bl	5550ac <_ZN13ScriptManager12skipCutsceneEv>
  5a2c7c:	ebf7b7e7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5a2c80:	e3a03000 	mov	r3, #0	; 0x0
  5a2c84:	e3a01001 	mov	r1, #1	; 0x1
  5a2c88:	e5c03018 	strb	r3, [r0, #24]
  5a2c8c:	e59f3040 	ldr	r3, [pc, #64]	; 5a2cd4 <_Z19NativeSkipCinematicRKN7gameswf12FunctionCallE+0x7c>
  5a2c90:	e79f3003 	ldr	r3, [pc, r3]
  5a2c94:	e5930000 	ldr	r0, [r3]
  5a2c98:	ebf7d8ae 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  5a2c9c:	e59f3034 	ldr	r3, [pc, #52]	; 5a2cd8 <_Z19NativeSkipCinematicRKN7gameswf12FunctionCallE+0x80>
  5a2ca0:	e3a02001 	mov	r2, #1	; 0x1
  5a2ca4:	e79f3003 	ldr	r3, [pc, r3]
  5a2ca8:	e5c32000 	strb	r2, [r3]
  5a2cac:	ebf7b81f 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a2cb0:	e59f2024 	ldr	r2, [pc, #36]	; 5a2cdc <_Z19NativeSkipCinematicRKN7gameswf12FunctionCallE+0x84>
  5a2cb4:	e08f2002 	add	r2, pc, r2
  5a2cb8:	e1a01000 	mov	r1, r0
  5a2cbc:	e1a0000d 	mov	r0, sp
  5a2cc0:	eb004b8c 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5a2cc4:	e1a0000d 	mov	r0, sp
  5a2cc8:	eb0dd6ca 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5a2ccc:	e28dd028 	add	sp, sp, #40	; 0x28
  5a2cd0:	e8bd8010 	pop	{r4, pc}
  5a2cd4:	008e6ff4 	.word	0x008e6ff4
  5a2cd8:	008e71a4 	.word	0x008e71a4
  5a2cdc:	007a9128 	.word	0x007a9128

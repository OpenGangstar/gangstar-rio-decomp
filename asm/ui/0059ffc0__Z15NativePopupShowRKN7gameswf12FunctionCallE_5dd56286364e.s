/* _Z15NativePopupShowRKN7gameswf12FunctionCallE
 * NativePopupShow(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7784
 * Address: 0x0059ffc0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7784
 * Status: analysis listing
 */

0059ffc0 <_Z15NativePopupShowRKN7gameswf12FunctionCallE>:
  59ffc0:	e92d4010 	push	{r4, lr}
  59ffc4:	e590300c 	ldr	r3, [r0, #12]
  59ffc8:	e5902014 	ldr	r2, [r0, #20]
  59ffcc:	e1a04000 	mov	r4, r0
  59ffd0:	e5933000 	ldr	r3, [r3]
  59ffd4:	e0820082 	add	r0, r2, r2, lsl #1
  59ffd8:	e7d31100 	ldrb	r1, [r3, r0, lsl #2]
  59ffdc:	e0830100 	add	r0, r3, r0, lsl #2
  59ffe0:	e2411003 	sub	r1, r1, #3	; 0x3
  59ffe4:	e6ef1071 	uxtb	r1, r1
  59ffe8:	e3510001 	cmp	r1, #1	; 0x1
  59ffec:	9a000007 	bls	5a0010 <_Z15NativePopupShowRKN7gameswf12FunctionCallE+0x50>
  59fff0:	e2422001 	sub	r2, r2, #1	; 0x1
  59fff4:	e0822082 	add	r2, r2, r2, lsl #1
  59fff8:	e0830102 	add	r0, r3, r2, lsl #2
  59fffc:	eb11e0f5 	bl	a183d8 <_ZNK7gameswf7ASValue6toBoolEv>
  5a0000:	e59f301c 	ldr	r3, [pc, #28]	; 5a0024 <_Z15NativePopupShowRKN7gameswf12FunctionCallE+0x64>
  5a0004:	e79f3003 	ldr	r3, [pc, r3]
  5a0008:	e5c30000 	strb	r0, [r3]
  5a000c:	e8bd8010 	pop	{r4, pc}
  5a0010:	eb11df3f 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  5a0014:	e594300c 	ldr	r3, [r4, #12]
  5a0018:	e5942014 	ldr	r2, [r4, #20]
  5a001c:	e5933000 	ldr	r3, [r3]
  5a0020:	eafffff2 	b	59fff0 <_Z15NativePopupShowRKN7gameswf12FunctionCallE+0x30>
  5a0024:	008e96a0 	.word	0x008e96a0

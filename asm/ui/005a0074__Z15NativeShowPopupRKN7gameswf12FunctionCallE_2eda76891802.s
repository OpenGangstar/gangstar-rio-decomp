/* _Z15NativeShowPopupRKN7gameswf12FunctionCallE
 * NativeShowPopup(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14477
 * Address: 0x005a0074  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14477
 * Status: analysis listing
 */

005a0074 <_Z15NativeShowPopupRKN7gameswf12FunctionCallE>:
  5a0074:	e92d4010 	push	{r4, lr}
  5a0078:	e590300c 	ldr	r3, [r0, #12]
  5a007c:	e5900014 	ldr	r0, [r0, #20]
  5a0080:	e5933000 	ldr	r3, [r3]
  5a0084:	e0800080 	add	r0, r0, r0, lsl #1
  5a0088:	e7d32100 	ldrb	r2, [r3, r0, lsl #2]
  5a008c:	e0830100 	add	r0, r3, r0, lsl #2
  5a0090:	e2422003 	sub	r2, r2, #3	; 0x3
  5a0094:	e6ef2072 	uxtb	r2, r2
  5a0098:	e3520001 	cmp	r2, #1	; 0x1
  5a009c:	83a00000 	movhi	r0, #0	; 0x0
  5a00a0:	9a00000b 	bls	5a00d4 <_Z15NativeShowPopupRKN7gameswf12FunctionCallE+0x60>
  5a00a4:	e5d03000 	ldrb	r3, [r0]
  5a00a8:	e3530000 	cmp	r3, #0	; 0x0
  5a00ac:	0a000004 	beq	5a00c4 <_Z15NativeShowPopupRKN7gameswf12FunctionCallE+0x50>
  5a00b0:	e59f3024 	ldr	r3, [pc, #36]	; 5a00dc <_Z15NativeShowPopupRKN7gameswf12FunctionCallE+0x68>
  5a00b4:	e3a02001 	mov	r2, #1	; 0x1
  5a00b8:	e79f3003 	ldr	r3, [pc, r3]
  5a00bc:	e5c32000 	strb	r2, [r3]
  5a00c0:	e8bd8010 	pop	{r4, pc}
  5a00c4:	e59f2014 	ldr	r2, [pc, #20]	; 5a00e0 <_Z15NativeShowPopupRKN7gameswf12FunctionCallE+0x6c>
  5a00c8:	e79f2002 	ldr	r2, [pc, r2]
  5a00cc:	e5c23000 	strb	r3, [r2]
  5a00d0:	e8bd8010 	pop	{r4, pc}
  5a00d4:	eb11df0e 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  5a00d8:	eafffff1 	b	5a00a4 <_Z15NativeShowPopupRKN7gameswf12FunctionCallE+0x30>
  5a00dc:	008e95ec 	.word	0x008e95ec
  5a00e0:	008e95dc 	.word	0x008e95dc

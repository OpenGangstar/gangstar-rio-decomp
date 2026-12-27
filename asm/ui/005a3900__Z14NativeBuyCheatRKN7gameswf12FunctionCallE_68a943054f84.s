/* _Z14NativeBuyCheatRKN7gameswf12FunctionCallE
 * NativeBuyCheat(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34390
 * Address: 0x005a3900  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34390
 * Status: analysis listing
 */

005a3900 <_Z14NativeBuyCheatRKN7gameswf12FunctionCallE>:
  5a3900:	e92d4010 	push	{r4, lr}
  5a3904:	e5903014 	ldr	r3, [r0, #20]
  5a3908:	e590200c 	ldr	r2, [r0, #12]
  5a390c:	e0833083 	add	r3, r3, r3, lsl #1
  5a3910:	e5922000 	ldr	r2, [r2]
  5a3914:	e0820103 	add	r0, r2, r3, lsl #2
  5a3918:	eb11d266 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a391c:	e59f204c 	ldr	r2, [pc, #76]	; 5a3970 <_Z14NativeBuyCheatRKN7gameswf12FunctionCallE+0x70>
  5a3920:	e3073afc 	movw	r3, #31484	; 0x7afc
  5a3924:	e79f2002 	ldr	r2, [pc, r2]
  5a3928:	e3403001 	movt	r3, #1	; 0x1
  5a392c:	e5922000 	ldr	r2, [r2]
  5a3930:	ec410b17 	vmov	d7, r0, r1
  5a3934:	e7921003 	ldr	r1, [r2, r3]
  5a3938:	e3510000 	cmp	r1, #0	; 0x0
  5a393c:	08bd8010 	popeq	{r4, pc}
  5a3940:	eefd6bc7 	ftosizd	s13, d7
  5a3944:	e59f0028 	ldr	r0, [pc, #40]	; 5a3974 <_Z14NativeBuyCheatRKN7gameswf12FunctionCallE+0x74>
  5a3948:	e3a0c001 	mov	ip, #1	; 0x1
  5a394c:	e79f0000 	ldr	r0, [pc, r0]
  5a3950:	e5c0c000 	strb	ip, [r0]
  5a3954:	e7920003 	ldr	r0, [r2, r3]
  5a3958:	ee161a90 	fmrs	r1, s13
  5a395c:	ebfe8853 	bl	545ab0 <_ZN14InGameAppStore12PurchaseItemEj>
  5a3960:	e3500000 	cmp	r0, #0	; 0x0
  5a3964:	18bd8010 	popne	{r4, pc}
  5a3968:	e8bd4010 	pop	{r4, lr}
  5a396c:	eafe80bc 	b	543c64 <_Z22showTransactionSuccessb>
  5a3970:	008e6360 	.word	0x008e6360
  5a3974:	008e2f28 	.word	0x008e2f28

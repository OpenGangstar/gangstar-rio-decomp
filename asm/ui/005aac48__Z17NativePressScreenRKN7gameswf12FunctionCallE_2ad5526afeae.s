/* _Z17NativePressScreenRKN7gameswf12FunctionCallE
 * NativePressScreen(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7745
 * Address: 0x005aac48  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7745
 * Status: analysis listing
 */

005aac48 <_Z17NativePressScreenRKN7gameswf12FunctionCallE>:
  5aac48:	e92d4070 	push	{r4, r5, r6, lr}
  5aac4c:	e59f4088 	ldr	r4, [pc, #136]	; 5aacdc <_Z17NativePressScreenRKN7gameswf12FunctionCallE+0x94>
  5aac50:	e59f3088 	ldr	r3, [pc, #136]	; 5aace0 <_Z17NativePressScreenRKN7gameswf12FunctionCallE+0x98>
  5aac54:	e3a02000 	mov	r2, #0	; 0x0
  5aac58:	e08f4004 	add	r4, pc, r4
  5aac5c:	e7943003 	ldr	r3, [r4, r3]
  5aac60:	e5c32000 	strb	r2, [r3]
  5aac64:	ebf7989c 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5aac68:	e5902010 	ldr	r2, [r0, #16]
  5aac6c:	e5903014 	ldr	r3, [r0, #20]
  5aac70:	e0622003 	rsb	r2, r2, r3
  5aac74:	e1b02122 	lsrs	r2, r2, #2
  5aac78:	0a000013 	beq	5aaccc <_Z17NativePressScreenRKN7gameswf12FunctionCallE+0x84>
  5aac7c:	e5135004 	ldr	r5, [r3, #-4]
  5aac80:	e3550000 	cmp	r5, #0	; 0x0
  5aac84:	0a000010 	beq	5aaccc <_Z17NativePressScreenRKN7gameswf12FunctionCallE+0x84>
  5aac88:	e5953000 	ldr	r3, [r5]
  5aac8c:	e1a00005 	mov	r0, r5
  5aac90:	e1a0e00f 	mov	lr, pc
  5aac94:	e593f008 	ldr	pc, [r3, #8]
  5aac98:	e3500000 	cmp	r0, #0	; 0x0
  5aac9c:	0a00000a 	beq	5aaccc <_Z17NativePressScreenRKN7gameswf12FunctionCallE+0x84>
  5aaca0:	e59f203c 	ldr	r2, [pc, #60]	; 5aace4 <_Z17NativePressScreenRKN7gameswf12FunctionCallE+0x9c>
  5aaca4:	e7943002 	ldr	r3, [r4, r2]
  5aaca8:	e1500003 	cmp	r0, r3
  5aacac:	1a000003 	bne	5aacc0 <_Z17NativePressScreenRKN7gameswf12FunctionCallE+0x78>
  5aacb0:	ea000006 	b	5aacd0 <_Z17NativePressScreenRKN7gameswf12FunctionCallE+0x88>
  5aacb4:	e7943002 	ldr	r3, [r4, r2]
  5aacb8:	e1500003 	cmp	r0, r3
  5aacbc:	0a000003 	beq	5aacd0 <_Z17NativePressScreenRKN7gameswf12FunctionCallE+0x88>
  5aacc0:	e5900004 	ldr	r0, [r0, #4]
  5aacc4:	e3500000 	cmp	r0, #0	; 0x0
  5aacc8:	1afffff9 	bne	5aacb4 <_Z17NativePressScreenRKN7gameswf12FunctionCallE+0x6c>
  5aaccc:	e3a05000 	mov	r5, #0	; 0x0
  5aacd0:	e3a03001 	mov	r3, #1	; 0x1
  5aacd4:	e5c53011 	strb	r3, [r5, #17]
  5aacd8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5aacdc:	008da84c 	.word	0x008da84c
  5aace0:	00000bcc 	.word	0x00000bcc
  5aace4:	000007a0 	.word	0x000007a0

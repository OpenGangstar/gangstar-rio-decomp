/* _Z27NativeEndScreenAnimationEndRKN7gameswf12FunctionCallE
 * NativeEndScreenAnimationEnd(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30047
 * Address: 0x005aace8  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30047
 * Status: analysis listing
 */

005aace8 <_Z27NativeEndScreenAnimationEndRKN7gameswf12FunctionCallE>:
  5aace8:	e92d4070 	push	{r4, r5, r6, lr}
  5aacec:	ebf7987a 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5aacf0:	e59f4074 	ldr	r4, [pc, #116]	; 5aad6c <_Z27NativeEndScreenAnimationEndRKN7gameswf12FunctionCallE+0x84>
  5aacf4:	e08f4004 	add	r4, pc, r4
  5aacf8:	e5902010 	ldr	r2, [r0, #16]
  5aacfc:	e5903014 	ldr	r3, [r0, #20]
  5aad00:	e0622003 	rsb	r2, r2, r3
  5aad04:	e1b02122 	lsrs	r2, r2, #2
  5aad08:	0a000013 	beq	5aad5c <_Z27NativeEndScreenAnimationEndRKN7gameswf12FunctionCallE+0x74>
  5aad0c:	e5135004 	ldr	r5, [r3, #-4]
  5aad10:	e3550000 	cmp	r5, #0	; 0x0
  5aad14:	0a000010 	beq	5aad5c <_Z27NativeEndScreenAnimationEndRKN7gameswf12FunctionCallE+0x74>
  5aad18:	e5953000 	ldr	r3, [r5]
  5aad1c:	e1a00005 	mov	r0, r5
  5aad20:	e1a0e00f 	mov	lr, pc
  5aad24:	e593f008 	ldr	pc, [r3, #8]
  5aad28:	e3500000 	cmp	r0, #0	; 0x0
  5aad2c:	0a00000a 	beq	5aad5c <_Z27NativeEndScreenAnimationEndRKN7gameswf12FunctionCallE+0x74>
  5aad30:	e59f2038 	ldr	r2, [pc, #56]	; 5aad70 <_Z27NativeEndScreenAnimationEndRKN7gameswf12FunctionCallE+0x88>
  5aad34:	e7943002 	ldr	r3, [r4, r2]
  5aad38:	e1500003 	cmp	r0, r3
  5aad3c:	1a000003 	bne	5aad50 <_Z27NativeEndScreenAnimationEndRKN7gameswf12FunctionCallE+0x68>
  5aad40:	ea000006 	b	5aad60 <_Z27NativeEndScreenAnimationEndRKN7gameswf12FunctionCallE+0x78>
  5aad44:	e7943002 	ldr	r3, [r4, r2]
  5aad48:	e1500003 	cmp	r0, r3
  5aad4c:	0a000003 	beq	5aad60 <_Z27NativeEndScreenAnimationEndRKN7gameswf12FunctionCallE+0x78>
  5aad50:	e5900004 	ldr	r0, [r0, #4]
  5aad54:	e3500000 	cmp	r0, #0	; 0x0
  5aad58:	1afffff9 	bne	5aad44 <_Z27NativeEndScreenAnimationEndRKN7gameswf12FunctionCallE+0x5c>
  5aad5c:	e3a05000 	mov	r5, #0	; 0x0
  5aad60:	e3a03001 	mov	r3, #1	; 0x1
  5aad64:	e5c53012 	strb	r3, [r5, #18]
  5aad68:	e8bd8070 	pop	{r4, r5, r6, pc}
  5aad6c:	008da7b0 	.word	0x008da7b0
  5aad70:	000007a0 	.word	0x000007a0

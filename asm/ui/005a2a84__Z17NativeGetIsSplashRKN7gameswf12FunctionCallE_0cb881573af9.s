/* _Z17NativeGetIsSplashRKN7gameswf12FunctionCallE
 * NativeGetIsSplash(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13143
 * Address: 0x005a2a84  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13143
 * Status: analysis listing
 */

005a2a84 <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE>:
  5a2a84:	e92d4070 	push	{r4, r5, r6, lr}
  5a2a88:	e24dd010 	sub	sp, sp, #16	; 0x10
  5a2a8c:	e1a06000 	mov	r6, r0
  5a2a90:	ebf7b911 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a2a94:	e59f40bc 	ldr	r4, [pc, #188]	; 5a2b58 <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE+0xd4>
  5a2a98:	e08f4004 	add	r4, pc, r4
  5a2a9c:	e5902010 	ldr	r2, [r0, #16]
  5a2aa0:	e5903014 	ldr	r3, [r0, #20]
  5a2aa4:	e0622003 	rsb	r2, r2, r3
  5a2aa8:	e1b02122 	lsrs	r2, r2, #2
  5a2aac:	0a000013 	beq	5a2b00 <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE+0x7c>
  5a2ab0:	e5135004 	ldr	r5, [r3, #-4]
  5a2ab4:	e3550000 	cmp	r5, #0	; 0x0
  5a2ab8:	0a000010 	beq	5a2b00 <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE+0x7c>
  5a2abc:	e5953000 	ldr	r3, [r5]
  5a2ac0:	e1a00005 	mov	r0, r5
  5a2ac4:	e1a0e00f 	mov	lr, pc
  5a2ac8:	e593f008 	ldr	pc, [r3, #8]
  5a2acc:	e3500000 	cmp	r0, #0	; 0x0
  5a2ad0:	0a00000a 	beq	5a2b00 <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE+0x7c>
  5a2ad4:	e59f2080 	ldr	r2, [pc, #128]	; 5a2b5c <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE+0xd8>
  5a2ad8:	e7943002 	ldr	r3, [r4, r2]
  5a2adc:	e1500003 	cmp	r0, r3
  5a2ae0:	1a000003 	bne	5a2af4 <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE+0x70>
  5a2ae4:	ea000019 	b	5a2b50 <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE+0xcc>
  5a2ae8:	e7943002 	ldr	r3, [r4, r2]
  5a2aec:	e1500003 	cmp	r0, r3
  5a2af0:	0a000016 	beq	5a2b50 <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE+0xcc>
  5a2af4:	e5900004 	ldr	r0, [r0, #4]
  5a2af8:	e3500000 	cmp	r0, #0	; 0x0
  5a2afc:	1afffff9 	bne	5a2ae8 <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE+0x64>
  5a2b00:	e3a03000 	mov	r3, #0	; 0x0
  5a2b04:	e59f2054 	ldr	r2, [pc, #84]	; 5a2b60 <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE+0xdc>
  5a2b08:	e28d5004 	add	r5, sp, #4	; 0x4
  5a2b0c:	e5933008 	ldr	r3, [r3, #8]
  5a2b10:	e3a00001 	mov	r0, #1	; 0x1
  5a2b14:	e1a01005 	mov	r1, r5
  5a2b18:	e7942002 	ldr	r2, [r4, r2]
  5a2b1c:	e5d330b7 	ldrb	r3, [r3, #183]
  5a2b20:	e5cd0004 	strb	r0, [sp, #4]
  5a2b24:	e0230000 	eor	r0, r3, r0
  5a2b28:	e5c20000 	strb	r0, [r2]
  5a2b2c:	e5960000 	ldr	r0, [r6]
  5a2b30:	e3a02000 	mov	r2, #0	; 0x0
  5a2b34:	e5cd3008 	strb	r3, [sp, #8]
  5a2b38:	e5cd2005 	strb	r2, [sp, #5]
  5a2b3c:	eb11d686 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a2b40:	e1a00005 	mov	r0, r5
  5a2b44:	eb11d75f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a2b48:	e28dd010 	add	sp, sp, #16	; 0x10
  5a2b4c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5a2b50:	e1a03005 	mov	r3, r5
  5a2b54:	eaffffea 	b	5a2b04 <_Z17NativeGetIsSplashRKN7gameswf12FunctionCallE+0x80>
  5a2b58:	008e2a0c 	.word	0x008e2a0c
  5a2b5c:	00003b8c 	.word	0x00003b8c
  5a2b60:	0000227c 	.word	0x0000227c

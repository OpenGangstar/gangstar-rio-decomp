/* _Z39NativeInGameTextClosingBlockingTutorialRKN7gameswf12FunctionCallE
 * NativeInGameTextClosingBlockingTutorial(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29622
 * Address: 0x005aad74  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29622
 * Status: analysis listing
 */

005aad74 <_Z39NativeInGameTextClosingBlockingTutorialRKN7gameswf12FunctionCallE>:
  5aad74:	e92d4010 	push	{r4, lr}
  5aad78:	e5903014 	ldr	r3, [r0, #20]
  5aad7c:	e590200c 	ldr	r2, [r0, #12]
  5aad80:	e59f40b8 	ldr	r4, [pc, #184]	; 5aae40 <_Z39NativeInGameTextClosingBlockingTutorialRKN7gameswf12FunctionCallE+0xcc>
  5aad84:	e0833083 	add	r3, r3, r3, lsl #1
  5aad88:	e5922000 	ldr	r2, [r2]
  5aad8c:	e08f4004 	add	r4, pc, r4
  5aad90:	e0820103 	add	r0, r2, r3, lsl #2
  5aad94:	eb11b547 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5aad98:	ec410b17 	vmov	d7, r0, r1
  5aad9c:	eefd7bc7 	ftosizd	s15, d7
  5aada0:	ee173a90 	fmrs	r3, s15
  5aada4:	e3530000 	cmp	r3, #0	; 0x0
  5aada8:	1a000003 	bne	5aadbc <_Z39NativeInGameTextClosingBlockingTutorialRKN7gameswf12FunctionCallE+0x48>
  5aadac:	ebf77f51 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5aadb0:	e59000a4 	ldr	r0, [r0, #164]
  5aadb4:	e8bd4010 	pop	{r4, lr}
  5aadb8:	eafa30c0 	b	4370c0 <_ZN5Radio9showRadioEv>
  5aadbc:	e3530001 	cmp	r3, #1	; 0x1
  5aadc0:	18bd8010 	popne	{r4, pc}
  5aadc4:	ebf79710 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5aadc8:	e5903004 	ldr	r3, [r0, #4]
  5aadcc:	e3530000 	cmp	r3, #0	; 0x0
  5aadd0:	0a000002 	beq	5aade0 <_Z39NativeInGameTextClosingBlockingTutorialRKN7gameswf12FunctionCallE+0x6c>
  5aadd4:	ebf7970c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5aadd8:	e5900004 	ldr	r0, [r0, #4]
  5aaddc:	eb004f53 	bl	5beb30 <_ZN16InGameTextLayout13closeTutorialEv>
  5aade0:	ebf7983d 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5aade4:	ebf79836 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5aade8:	e2503000 	subs	r3, r0, #0	; 0x0
  5aadec:	08bd8010 	popeq	{r4, pc}
  5aadf0:	e5933000 	ldr	r3, [r3]
  5aadf4:	e1a0e00f 	mov	lr, pc
  5aadf8:	e593f008 	ldr	pc, [r3, #8]
  5aadfc:	e3500000 	cmp	r0, #0	; 0x0
  5aae00:	08bd8010 	popeq	{r4, pc}
  5aae04:	e59f2038 	ldr	r2, [pc, #56]	; 5aae44 <_Z39NativeInGameTextClosingBlockingTutorialRKN7gameswf12FunctionCallE+0xd0>
  5aae08:	e7943002 	ldr	r3, [r4, r2]
  5aae0c:	e1500003 	cmp	r0, r3
  5aae10:	1a000003 	bne	5aae24 <_Z39NativeInGameTextClosingBlockingTutorialRKN7gameswf12FunctionCallE+0xb0>
  5aae14:	ea000006 	b	5aae34 <_Z39NativeInGameTextClosingBlockingTutorialRKN7gameswf12FunctionCallE+0xc0>
  5aae18:	e7943002 	ldr	r3, [r4, r2]
  5aae1c:	e1500003 	cmp	r0, r3
  5aae20:	0a000003 	beq	5aae34 <_Z39NativeInGameTextClosingBlockingTutorialRKN7gameswf12FunctionCallE+0xc0>
  5aae24:	e5900004 	ldr	r0, [r0, #4]
  5aae28:	e3500000 	cmp	r0, #0	; 0x0
  5aae2c:	1afffff9 	bne	5aae18 <_Z39NativeInGameTextClosingBlockingTutorialRKN7gameswf12FunctionCallE+0xa4>
  5aae30:	e8bd8010 	pop	{r4, pc}
  5aae34:	ebf79828 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5aae38:	e8bd4010 	pop	{r4, lr}
  5aae3c:	eaf7ed6f 	b	3a6400 <_ZN12StateMachine8popStateEv>
  5aae40:	008da718 	.word	0x008da718
  5aae44:	00003b60 	.word	0x00003b60

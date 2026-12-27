/* _Z12NativeIsShopRKN7gameswf12FunctionCallE
 * NativeIsShop(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24491
 * Address: 0x0059efe4  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24491
 * Status: analysis listing
 */

0059efe4 <_Z12NativeIsShopRKN7gameswf12FunctionCallE>:
  59efe4:	e92d4070 	push	{r4, r5, r6, lr}
  59efe8:	e24dd010 	sub	sp, sp, #16	; 0x10
  59efec:	e5906000 	ldr	r6, [r0]
  59eff0:	ebf7c7b9 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  59eff4:	e59f40a0 	ldr	r4, [pc, #160]	; 59f09c <_Z12NativeIsShopRKN7gameswf12FunctionCallE+0xb8>
  59eff8:	e08f4004 	add	r4, pc, r4
  59effc:	e5902010 	ldr	r2, [r0, #16]
  59f000:	e5903014 	ldr	r3, [r0, #20]
  59f004:	e0622003 	rsb	r2, r2, r3
  59f008:	e1b02122 	lsrs	r2, r2, #2
  59f00c:	0a000013 	beq	59f060 <_Z12NativeIsShopRKN7gameswf12FunctionCallE+0x7c>
  59f010:	e5135004 	ldr	r5, [r3, #-4]
  59f014:	e3550000 	cmp	r5, #0	; 0x0
  59f018:	0a000010 	beq	59f060 <_Z12NativeIsShopRKN7gameswf12FunctionCallE+0x7c>
  59f01c:	e5953000 	ldr	r3, [r5]
  59f020:	e1a00005 	mov	r0, r5
  59f024:	e1a0e00f 	mov	lr, pc
  59f028:	e593f008 	ldr	pc, [r3, #8]
  59f02c:	e3500000 	cmp	r0, #0	; 0x0
  59f030:	0a00000a 	beq	59f060 <_Z12NativeIsShopRKN7gameswf12FunctionCallE+0x7c>
  59f034:	e59f2064 	ldr	r2, [pc, #100]	; 59f0a0 <_Z12NativeIsShopRKN7gameswf12FunctionCallE+0xbc>
  59f038:	e7943002 	ldr	r3, [r4, r2]
  59f03c:	e1500003 	cmp	r0, r3
  59f040:	1a000003 	bne	59f054 <_Z12NativeIsShopRKN7gameswf12FunctionCallE+0x70>
  59f044:	ea000006 	b	59f064 <_Z12NativeIsShopRKN7gameswf12FunctionCallE+0x80>
  59f048:	e7943002 	ldr	r3, [r4, r2]
  59f04c:	e1500003 	cmp	r0, r3
  59f050:	0a000003 	beq	59f064 <_Z12NativeIsShopRKN7gameswf12FunctionCallE+0x80>
  59f054:	e5900004 	ldr	r0, [r0, #4]
  59f058:	e3500000 	cmp	r0, #0	; 0x0
  59f05c:	1afffff9 	bne	59f048 <_Z12NativeIsShopRKN7gameswf12FunctionCallE+0x64>
  59f060:	e3a05000 	mov	r5, #0	; 0x0
  59f064:	e5d53050 	ldrb	r3, [r5, #80]
  59f068:	e28d4004 	add	r4, sp, #4	; 0x4
  59f06c:	e1a00006 	mov	r0, r6
  59f070:	e1a01004 	mov	r1, r4
  59f074:	e3a02001 	mov	r2, #1	; 0x1
  59f078:	e5cd2004 	strb	r2, [sp, #4]
  59f07c:	e5cd3008 	strb	r3, [sp, #8]
  59f080:	e3a03000 	mov	r3, #0	; 0x0
  59f084:	e5cd3005 	strb	r3, [sp, #5]
  59f088:	eb11e533 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59f08c:	e1a00004 	mov	r0, r4
  59f090:	eb11e60c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59f094:	e28dd010 	add	sp, sp, #16	; 0x10
  59f098:	e8bd8070 	pop	{r4, r5, r6, pc}
  59f09c:	008e64ac 	.word	0x008e64ac
  59f0a0:	00003ae4 	.word	0x00003ae4

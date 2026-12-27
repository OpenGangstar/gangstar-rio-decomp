/* _Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE
 * NativeGetMissionTitle(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1526
 * Address: 0x005b0cb0  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1526
 * Status: analysis listing
 */

005b0cb0 <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE>:
  5b0cb0:	e92d4070 	push	{r4, r5, r6, lr}
  5b0cb4:	e24dd010 	sub	sp, sp, #16	; 0x10
  5b0cb8:	e1a06000 	mov	r6, r0
  5b0cbc:	ebf78086 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5b0cc0:	e59f40d0 	ldr	r4, [pc, #208]	; 5b0d98 <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE+0xe8>
  5b0cc4:	e08f4004 	add	r4, pc, r4
  5b0cc8:	e5902010 	ldr	r2, [r0, #16]
  5b0ccc:	e5903014 	ldr	r3, [r0, #20]
  5b0cd0:	e0622003 	rsb	r2, r2, r3
  5b0cd4:	e1b02122 	lsrs	r2, r2, #2
  5b0cd8:	0a000013 	beq	5b0d2c <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE+0x7c>
  5b0cdc:	e5135004 	ldr	r5, [r3, #-4]
  5b0ce0:	e3550000 	cmp	r5, #0	; 0x0
  5b0ce4:	0a000010 	beq	5b0d2c <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE+0x7c>
  5b0ce8:	e5953000 	ldr	r3, [r5]
  5b0cec:	e1a00005 	mov	r0, r5
  5b0cf0:	e1a0e00f 	mov	lr, pc
  5b0cf4:	e593f008 	ldr	pc, [r3, #8]
  5b0cf8:	e3500000 	cmp	r0, #0	; 0x0
  5b0cfc:	0a00000a 	beq	5b0d2c <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE+0x7c>
  5b0d00:	e59f2094 	ldr	r2, [pc, #148]	; 5b0d9c <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE+0xec>
  5b0d04:	e7943002 	ldr	r3, [r4, r2]
  5b0d08:	e1500003 	cmp	r0, r3
  5b0d0c:	1a000003 	bne	5b0d20 <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE+0x70>
  5b0d10:	ea00001e 	b	5b0d90 <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE+0xe0>
  5b0d14:	e7943002 	ldr	r3, [r4, r2]
  5b0d18:	e1500003 	cmp	r0, r3
  5b0d1c:	0a00001b 	beq	5b0d90 <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE+0xe0>
  5b0d20:	e5900004 	ldr	r0, [r0, #4]
  5b0d24:	e3500000 	cmp	r0, #0	; 0x0
  5b0d28:	1afffff9 	bne	5b0d14 <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE+0x64>
  5b0d2c:	e3a00000 	mov	r0, #0	; 0x0
  5b0d30:	ebf84aed 	bl	3c38ec <_ZN14GSMissionIntro8getTitleEv>
  5b0d34:	e59f2064 	ldr	r2, [pc, #100]	; 5b0da0 <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE+0xf0>
  5b0d38:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5b0d3c:	e5966000 	ldr	r6, [r6]
  5b0d40:	e3403001 	movt	r3, #1	; 0x1
  5b0d44:	e28d5004 	add	r5, sp, #4	; 0x4
  5b0d48:	e7942002 	ldr	r2, [r4, r2]
  5b0d4c:	e5922000 	ldr	r2, [r2]
  5b0d50:	e1a01000 	mov	r1, r0
  5b0d54:	e7920003 	ldr	r0, [r2, r3]
  5b0d58:	ebfdcdfa 	bl	524548 <_ZNK13StringManager9getStringEi>
  5b0d5c:	e3a03000 	mov	r3, #0	; 0x0
  5b0d60:	e5cd3005 	strb	r3, [sp, #5]
  5b0d64:	e5cd3004 	strb	r3, [sp, #4]
  5b0d68:	e1a01000 	mov	r1, r0
  5b0d6c:	e1a00005 	mov	r0, r5
  5b0d70:	eb11a14d 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5b0d74:	e1a00006 	mov	r0, r6
  5b0d78:	e1a01005 	mov	r1, r5
  5b0d7c:	eb119df6 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b0d80:	e1a00005 	mov	r0, r5
  5b0d84:	eb119ecf 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b0d88:	e28dd010 	add	sp, sp, #16	; 0x10
  5b0d8c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b0d90:	e1a00005 	mov	r0, r5
  5b0d94:	eaffffe5 	b	5b0d30 <_Z21NativeGetMissionTitleRKN7gameswf12FunctionCallE+0x80>
  5b0d98:	008d47e0 	.word	0x008d47e0
  5b0d9c:	000047d0 	.word	0x000047d0
  5b0da0:	000047e0 	.word	0x000047e0

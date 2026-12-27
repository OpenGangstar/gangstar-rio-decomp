/* _Z20NativeGetPlayerStatsRKN7gameswf12FunctionCallE
 * NativeGetPlayerStats(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25318
 * Address: 0x005a2b64  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25318
 * Status: analysis listing
 */

005a2b64 <_Z20NativeGetPlayerStatsRKN7gameswf12FunctionCallE>:
  5a2b64:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a2b68:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5a2b6c:	e1a04000 	mov	r4, r0
  5a2b70:	ebf7b7a5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a2b74:	e5903014 	ldr	r3, [r0, #20]
  5a2b78:	e3530000 	cmp	r3, #0	; 0x0
  5a2b7c:	0a000029 	beq	5a2c28 <_Z20NativeGetPlayerStatsRKN7gameswf12FunctionCallE+0xc4>
  5a2b80:	ebf7b7a1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a2b84:	e5903014 	ldr	r3, [r0, #20]
  5a2b88:	e593000c 	ldr	r0, [r3, #12]
  5a2b8c:	ebfc51aa 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5a2b90:	e5943014 	ldr	r3, [r4, #20]
  5a2b94:	e594200c 	ldr	r2, [r4, #12]
  5a2b98:	e28d5004 	add	r5, sp, #4	; 0x4
  5a2b9c:	e3a0b002 	mov	fp, #2	; 0x2
  5a2ba0:	e3a09000 	mov	r9, #0	; 0x0
  5a2ba4:	e0833083 	add	r3, r3, r3, lsl #1
  5a2ba8:	e2857004 	add	r7, r5, #4	; 0x4
  5a2bac:	e5922000 	ldr	r2, [r2]
  5a2bb0:	e28d6010 	add	r6, sp, #16	; 0x10
  5a2bb4:	e1a03103 	lsl	r3, r3, #2
  5a2bb8:	e0821003 	add	r1, r2, r3
  5a2bbc:	e19230d3 	ldrsb	r3, [r2, r3]
  5a2bc0:	e3530005 	cmp	r3, #5	; 0x5
  5a2bc4:	13a0a000 	movne	sl, #0	; 0x0
  5a2bc8:	0591a004 	ldreq	sl, [r1, #4]
  5a2bcc:	e1a08000 	mov	r8, r0
  5a2bd0:	e1a0000a 	mov	r0, sl
  5a2bd4:	ebffd9a9 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  5a2bd8:	e5984004 	ldr	r4, [r8, #4]
  5a2bdc:	e2888004 	add	r8, r8, #4	; 0x4
  5a2be0:	ea00000b 	b	5a2c14 <_Z20NativeGetPlayerStatsRKN7gameswf12FunctionCallE+0xb0>
  5a2be4:	ecb47a01 	fldmias	r4!, {s14}
  5a2be8:	eeb87bc7 	fsitod	d7, s14
  5a2bec:	e5cdb004 	strb	fp, [sp, #4]
  5a2bf0:	e5cd9005 	strb	r9, [sp, #5]
  5a2bf4:	ed8d7b04 	vstr	d7, [sp, #16]
  5a2bf8:	e8960003 	ldm	r6, {r0, r1}
  5a2bfc:	e8870003 	stm	r7, {r0, r1}
  5a2c00:	e1a0000a 	mov	r0, sl
  5a2c04:	e1a01005 	mov	r1, r5
  5a2c08:	eb0f7158 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a2c0c:	e1a00005 	mov	r0, r5
  5a2c10:	eb11d72c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a2c14:	e5983004 	ldr	r3, [r8, #4]
  5a2c18:	e1530004 	cmp	r3, r4
  5a2c1c:	1afffff0 	bne	5a2be4 <_Z20NativeGetPlayerStatsRKN7gameswf12FunctionCallE+0x80>
  5a2c20:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5a2c24:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a2c28:	e59f3008 	ldr	r3, [pc, #8]	; 5a2c38 <_Z20NativeGetPlayerStatsRKN7gameswf12FunctionCallE+0xd4>
  5a2c2c:	e79f3003 	ldr	r3, [pc, r3]
  5a2c30:	e5930000 	ldr	r0, [r3]
  5a2c34:	eaffffd4 	b	5a2b8c <_Z20NativeGetPlayerStatsRKN7gameswf12FunctionCallE+0x28>
  5a2c38:	008e5fc0 	.word	0x008e5fc0

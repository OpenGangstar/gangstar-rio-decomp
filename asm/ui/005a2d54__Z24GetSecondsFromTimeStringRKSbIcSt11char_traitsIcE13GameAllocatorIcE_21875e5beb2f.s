/* _Z24GetSecondsFromTimeStringRKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * GetSecondsFromTimeString(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 246
 * Address: 0x005a2d54  Size: 0x164
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GetSecondsFromTimeString
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 246
 * Status: analysis listing
 */

005a2d54 <_Z24GetSecondsFromTimeStringRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  5a2d54:	e92d4070 	push	{r4, r5, r6, lr}
  5a2d58:	e59f514c 	ldr	r5, [pc, #332]	; 5a2eac <_Z24GetSecondsFromTimeStringRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x158>
  5a2d5c:	e24dd030 	sub	sp, sp, #48	; 0x30
  5a2d60:	e3a02000 	mov	r2, #0	; 0x0
  5a2d64:	e08f5005 	add	r5, pc, r5
  5a2d68:	e28d4004 	add	r4, sp, #4	; 0x4
  5a2d6c:	e2843008 	add	r3, r4, #8	; 0x8
  5a2d70:	e1a06000 	mov	r6, r0
  5a2d74:	e5951000 	ldr	r1, [r5]
  5a2d78:	e4832004 	str	r2, [r3], #4
  5a2d7c:	e3110001 	tst	r1, #1	; 0x1
  5a2d80:	e4832004 	str	r2, [r3], #4
  5a2d84:	e3a01001 	mov	r1, #1	; 0x1
  5a2d88:	e4832004 	str	r2, [r3], #4
  5a2d8c:	e58d1010 	str	r1, [sp, #16]
  5a2d90:	e3a01046 	mov	r1, #70	; 0x46
  5a2d94:	e4832004 	str	r2, [r3], #4
  5a2d98:	e58d2004 	str	r2, [sp, #4]
  5a2d9c:	e4832004 	str	r2, [r3], #4
  5a2da0:	e58d1018 	str	r1, [sp, #24]
  5a2da4:	e4832004 	str	r2, [r3], #4
  5a2da8:	e58d2008 	str	r2, [sp, #8]
  5a2dac:	e4832004 	str	r2, [r3], #4
  5a2db0:	e4832004 	str	r2, [r3], #4
  5a2db4:	e5832000 	str	r2, [r3]
  5a2db8:	0a00002f 	beq	5a2e7c <_Z24GetSecondsFromTimeStringRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x128>
  5a2dbc:	e5965000 	ldr	r5, [r6]
  5a2dc0:	e1a00005 	mov	r0, r5
  5a2dc4:	ebf73673 	bl	370798 <atoi@plt>
  5a2dc8:	e3a0102d 	mov	r1, #45	; 0x2d
  5a2dcc:	e2403e76 	sub	r3, r0, #1888	; 0x760
  5a2dd0:	e1a00005 	mov	r0, r5
  5a2dd4:	e243300c 	sub	r3, r3, #12	; 0xc
  5a2dd8:	e58d3018 	str	r3, [sp, #24]
  5a2ddc:	ebf7395e 	bl	37135c <strchr@plt>
  5a2de0:	e2805001 	add	r5, r0, #1	; 0x1
  5a2de4:	e1a00005 	mov	r0, r5
  5a2de8:	ebf7366a 	bl	370798 <atoi@plt>
  5a2dec:	e3a0102d 	mov	r1, #45	; 0x2d
  5a2df0:	e2403001 	sub	r3, r0, #1	; 0x1
  5a2df4:	e1a00005 	mov	r0, r5
  5a2df8:	e58d3014 	str	r3, [sp, #20]
  5a2dfc:	ebf73956 	bl	37135c <strchr@plt>
  5a2e00:	e2805001 	add	r5, r0, #1	; 0x1
  5a2e04:	e1a00005 	mov	r0, r5
  5a2e08:	ebf73662 	bl	370798 <atoi@plt>
  5a2e0c:	e3a01020 	mov	r1, #32	; 0x20
  5a2e10:	e58d0010 	str	r0, [sp, #16]
  5a2e14:	e1a00005 	mov	r0, r5
  5a2e18:	ebf7394f 	bl	37135c <strchr@plt>
  5a2e1c:	e2805001 	add	r5, r0, #1	; 0x1
  5a2e20:	e1a00005 	mov	r0, r5
  5a2e24:	ebf7365b 	bl	370798 <atoi@plt>
  5a2e28:	e3a0103a 	mov	r1, #58	; 0x3a
  5a2e2c:	e58d000c 	str	r0, [sp, #12]
  5a2e30:	e1a00005 	mov	r0, r5
  5a2e34:	ebf73948 	bl	37135c <strchr@plt>
  5a2e38:	e2805001 	add	r5, r0, #1	; 0x1
  5a2e3c:	e1a00005 	mov	r0, r5
  5a2e40:	ebf73654 	bl	370798 <atoi@plt>
  5a2e44:	e3a0103a 	mov	r1, #58	; 0x3a
  5a2e48:	e58d0008 	str	r0, [sp, #8]
  5a2e4c:	e1a00005 	mov	r0, r5
  5a2e50:	ebf73941 	bl	37135c <strchr@plt>
  5a2e54:	e2800001 	add	r0, r0, #1	; 0x1
  5a2e58:	ebf7364e 	bl	370798 <atoi@plt>
  5a2e5c:	e58d0004 	str	r0, [sp, #4]
  5a2e60:	e1a00004 	mov	r0, r4
  5a2e64:	ebf73861 	bl	370ff0 <mktime@plt>
  5a2e68:	e59f3040 	ldr	r3, [pc, #64]	; 5a2eb0 <_Z24GetSecondsFromTimeStringRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x15c>
  5a2e6c:	e79f3003 	ldr	r3, [pc, r3]
  5a2e70:	e0630000 	rsb	r0, r3, r0
  5a2e74:	e28dd030 	add	sp, sp, #48	; 0x30
  5a2e78:	e8bd8070 	pop	{r4, r5, r6, pc}
  5a2e7c:	e1a00005 	mov	r0, r5
  5a2e80:	ebf7380c 	bl	370eb8 <__cxa_guard_acquire@plt>
  5a2e84:	e3500000 	cmp	r0, #0	; 0x0
  5a2e88:	0affffcb 	beq	5a2dbc <_Z24GetSecondsFromTimeStringRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x68>
  5a2e8c:	e1a00004 	mov	r0, r4
  5a2e90:	ebf73856 	bl	370ff0 <mktime@plt>
  5a2e94:	e59f3018 	ldr	r3, [pc, #24]	; 5a2eb4 <_Z24GetSecondsFromTimeStringRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x160>
  5a2e98:	e08f3003 	add	r3, pc, r3
  5a2e9c:	e5830000 	str	r0, [r3]
  5a2ea0:	e1a00005 	mov	r0, r5
  5a2ea4:	ebf738b1 	bl	371170 <__cxa_guard_release@plt>
  5a2ea8:	eaffffc3 	b	5a2dbc <_Z24GetSecondsFromTimeStringRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x68>
  5a2eac:	00a8d868 	.word	0x00a8d868
  5a2eb0:	00a8d7fc 	.word	0x00a8d7fc
  5a2eb4:	00a8d7d0 	.word	0x00a8d7d0

/* _ZN10SpawnPoint10NewAndLoadER10DataStreamb
 * SpawnPoint::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16706
 * Address: 0x004c0c80  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 16706
 * Status: analysis listing
 */

004c0c80 <_ZN10SpawnPoint10NewAndLoadER10DataStreamb>:
  4c0c80:	e59f2108 	ldr	r2, [pc, #264]	; 4c0d90 <_ZN10SpawnPoint10NewAndLoadER10DataStreamb+0x110>
  4c0c84:	e59f3108 	ldr	r3, [pc, #264]	; 4c0d94 <_ZN10SpawnPoint10NewAndLoadER10DataStreamb+0x114>
  4c0c88:	e08f2002 	add	r2, pc, r2
  4c0c8c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4c0c90:	e24dd084 	sub	sp, sp, #132	; 0x84
  4c0c94:	e7923003 	ldr	r3, [r2, r3]
  4c0c98:	e1a04000 	mov	r4, r0
  4c0c9c:	e28d6004 	add	r6, sp, #4	; 0x4
  4c0ca0:	e1a07001 	mov	r7, r1
  4c0ca4:	e1a00006 	mov	r0, r6
  4c0ca8:	e1a01004 	mov	r1, r4
  4c0cac:	e283300c 	add	r3, r3, #12	; 0xc
  4c0cb0:	e3a05000 	mov	r5, #0	; 0x0
  4c0cb4:	e58d3038 	str	r3, [sp, #56]
  4c0cb8:	e58d3008 	str	r3, [sp, #8]
  4c0cbc:	e58d302c 	str	r3, [sp, #44]
  4c0cc0:	e58d3034 	str	r3, [sp, #52]
  4c0cc4:	e58d5010 	str	r5, [sp, #16]
  4c0cc8:	e58d5014 	str	r5, [sp, #20]
  4c0ccc:	e58d5018 	str	r5, [sp, #24]
  4c0cd0:	e58d506c 	str	r5, [sp, #108]
  4c0cd4:	e58d5070 	str	r5, [sp, #112]
  4c0cd8:	e58d5074 	str	r5, [sp, #116]
  4c0cdc:	ebfd7b96 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4c0ce0:	e1a00004 	mov	r0, r4
  4c0ce4:	eb01d1bf 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c0ce8:	e58d0068 	str	r0, [sp, #104]
  4c0cec:	e1a00004 	mov	r0, r4
  4c0cf0:	eb01d1bc 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c0cf4:	e1a01000 	mov	r1, r0
  4c0cf8:	e2860068 	add	r0, r6, #104	; 0x68
  4c0cfc:	eb017194 	bl	51d354 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2498>
  4c0d00:	e59da06c 	ldr	sl, [sp, #108]
  4c0d04:	e59d3070 	ldr	r3, [sp, #112]
  4c0d08:	e06a3003 	rsb	r3, sl, r3
  4c0d0c:	e1b03123 	lsrs	r3, r3, #2
  4c0d10:	0a00000a 	beq	4c0d40 <_ZN10SpawnPoint10NewAndLoadER10DataStreamb+0xc0>
  4c0d14:	e1a08005 	mov	r8, r5
  4c0d18:	e1a00004 	mov	r0, r4
  4c0d1c:	e2888001 	add	r8, r8, #1	; 0x1
  4c0d20:	eb01d1b0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c0d24:	e78a0105 	str	r0, [sl, r5, lsl #2]
  4c0d28:	e1a05008 	mov	r5, r8
  4c0d2c:	e59da06c 	ldr	sl, [sp, #108]
  4c0d30:	e59d3070 	ldr	r3, [sp, #112]
  4c0d34:	e06a3003 	rsb	r3, sl, r3
  4c0d38:	e1580143 	cmp	r8, r3, asr #2
  4c0d3c:	3afffff5 	bcc	4c0d18 <_ZN10SpawnPoint10NewAndLoadER10DataStreamb+0x98>
  4c0d40:	e1a00004 	mov	r0, r4
  4c0d44:	eb01d1a7 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c0d48:	e58d0078 	str	r0, [sp, #120]
  4c0d4c:	e1a00004 	mov	r0, r4
  4c0d50:	eb01d1a4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c0d54:	e1a01007 	mov	r1, r7
  4c0d58:	e58d007c 	str	r0, [sp, #124]
  4c0d5c:	e1a00006 	mov	r0, r6
  4c0d60:	eb00000c 	bl	4c0d98 <_ZN10SpawnPoint10NewAndLoadERKN7Structs10SpawnPointEb>
  4c0d64:	e1a04000 	mov	r4, r0
  4c0d68:	e59d006c 	ldr	r0, [sp, #108]
  4c0d6c:	e3500000 	cmp	r0, #0	; 0x0
  4c0d70:	0a000001 	beq	4c0d7c <_ZN10SpawnPoint10NewAndLoadER10DataStreamb+0xfc>
  4c0d74:	e3a01000 	mov	r1, #0	; 0x0
  4c0d78:	ebfb2d80 	bl	38c380 <_Z10CustomFreePvi>
  4c0d7c:	e1a00006 	mov	r0, r6
  4c0d80:	ebff40b7 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4c0d84:	e1a00004 	mov	r0, r4
  4c0d88:	e28dd084 	add	sp, sp, #132	; 0x84
  4c0d8c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4c0d90:	009c481c 	.word	0x009c481c
  4c0d94:	000041b8 	.word	0x000041b8

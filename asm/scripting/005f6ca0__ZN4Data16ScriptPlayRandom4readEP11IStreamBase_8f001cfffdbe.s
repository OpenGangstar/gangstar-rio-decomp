/* _ZN4Data16ScriptPlayRandom4readEP11IStreamBase
 * Data::ScriptPlayRandom::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12280
 * Address: 0x005f6ca0  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ScriptPlayRandom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12280
 * Status: analysis listing
 */

005f6ca0 <_ZN4Data16ScriptPlayRandom4readEP11IStreamBase>:
  5f6ca0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f6ca4:	e1a06001 	mov	r6, r1
  5f6ca8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f6cac:	e2801004 	add	r1, r0, #4	; 0x4
  5f6cb0:	e3a03000 	mov	r3, #0	; 0x0
  5f6cb4:	e1a05000 	mov	r5, r0
  5f6cb8:	e596c000 	ldr	ip, [r6]
  5f6cbc:	e1a00006 	mov	r0, r6
  5f6cc0:	e3a02004 	mov	r2, #4	; 0x4
  5f6cc4:	e1a0e00f 	mov	lr, pc
  5f6cc8:	e59cf014 	ldr	pc, [ip, #20]
  5f6ccc:	e3a03001 	mov	r3, #1	; 0x1
  5f6cd0:	e3530000 	cmp	r3, #0	; 0x0
  5f6cd4:	e58d3004 	str	r3, [sp, #4]
  5f6cd8:	1a00000f 	bne	5f6d1c <_ZN4Data16ScriptPlayRandom4readEP11IStreamBase+0x7c>
  5f6cdc:	e2853005 	add	r3, r5, #5	; 0x5
  5f6ce0:	e2852006 	add	r2, r5, #6	; 0x6
  5f6ce4:	e5d20001 	ldrb	r0, [r2, #1]
  5f6ce8:	e1530002 	cmp	r3, r2
  5f6cec:	e5531001 	ldrb	r1, [r3, #-1]
  5f6cf0:	e0201001 	eor	r1, r0, r1
  5f6cf4:	e5431001 	strb	r1, [r3, #-1]
  5f6cf8:	e5d20001 	ldrb	r0, [r2, #1]
  5f6cfc:	e0211000 	eor	r1, r1, r0
  5f6d00:	e5c21001 	strb	r1, [r2, #1]
  5f6d04:	e5530001 	ldrb	r0, [r3, #-1]
  5f6d08:	e2422001 	sub	r2, r2, #1	; 0x1
  5f6d0c:	e0211000 	eor	r1, r1, r0
  5f6d10:	e5431001 	strb	r1, [r3, #-1]
  5f6d14:	e2833001 	add	r3, r3, #1	; 0x1
  5f6d18:	3afffff1 	bcc	5f6ce4 <_ZN4Data16ScriptPlayRandom4readEP11IStreamBase+0x44>
  5f6d1c:	e2854008 	add	r4, r5, #8	; 0x8
  5f6d20:	e3a02004 	mov	r2, #4	; 0x4
  5f6d24:	e3a03000 	mov	r3, #0	; 0x0
  5f6d28:	e596c000 	ldr	ip, [r6]
  5f6d2c:	e1a00006 	mov	r0, r6
  5f6d30:	e1a01004 	mov	r1, r4
  5f6d34:	e1a0e00f 	mov	lr, pc
  5f6d38:	e59cf014 	ldr	pc, [ip, #20]
  5f6d3c:	e1a00004 	mov	r0, r4
  5f6d40:	eb007d16 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f6d44:	e595000c 	ldr	r0, [r5, #12]
  5f6d48:	e3500000 	cmp	r0, #0	; 0x0
  5f6d4c:	0a000000 	beq	5f6d54 <_ZN4Data16ScriptPlayRandom4readEP11IStreamBase+0xb4>
  5f6d50:	ebf65645 	bl	38c66c <_ZdaPv>
  5f6d54:	e5950008 	ldr	r0, [r5, #8]
  5f6d58:	e3a03002 	mov	r3, #2	; 0x2
  5f6d5c:	e59f10b4 	ldr	r1, [pc, #180]	; 5f6e18 <_ZN4Data16ScriptPlayRandom4readEP11IStreamBase+0x178>
  5f6d60:	e3002cab 	movw	r2, #3243	; 0xcab
  5f6d64:	e1a00310 	lsl	r0, r0, r3
  5f6d68:	e08f1001 	add	r1, pc, r1
  5f6d6c:	ebf6554e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5f6d70:	e5953008 	ldr	r3, [r5, #8]
  5f6d74:	e3530000 	cmp	r3, #0	; 0x0
  5f6d78:	e585000c 	str	r0, [r5, #12]
  5f6d7c:	0a000023 	beq	5f6e10 <_ZN4Data16ScriptPlayRandom4readEP11IStreamBase+0x170>
  5f6d80:	e3a04000 	mov	r4, #0	; 0x0
  5f6d84:	e3a08001 	mov	r8, #1	; 0x1
  5f6d88:	e1a07104 	lsl	r7, r4, #2
  5f6d8c:	e3a03000 	mov	r3, #0	; 0x0
  5f6d90:	e0801007 	add	r1, r0, r7
  5f6d94:	e596c000 	ldr	ip, [r6]
  5f6d98:	e1a00006 	mov	r0, r6
  5f6d9c:	e3a02004 	mov	r2, #4	; 0x4
  5f6da0:	e1a0e00f 	mov	lr, pc
  5f6da4:	e59cf014 	ldr	pc, [ip, #20]
  5f6da8:	e3580000 	cmp	r8, #0	; 0x0
  5f6dac:	e58d8004 	str	r8, [sp, #4]
  5f6db0:	e595300c 	ldr	r3, [r5, #12]
  5f6db4:	1a000010 	bne	5f6dfc <_ZN4Data16ScriptPlayRandom4readEP11IStreamBase+0x15c>
  5f6db8:	e0837007 	add	r7, r3, r7
  5f6dbc:	e2873002 	add	r3, r7, #2	; 0x2
  5f6dc0:	e2877001 	add	r7, r7, #1	; 0x1
  5f6dc4:	e5d31001 	ldrb	r1, [r3, #1]
  5f6dc8:	e1570003 	cmp	r7, r3
  5f6dcc:	e5572001 	ldrb	r2, [r7, #-1]
  5f6dd0:	e0212002 	eor	r2, r1, r2
  5f6dd4:	e5472001 	strb	r2, [r7, #-1]
  5f6dd8:	e5d31001 	ldrb	r1, [r3, #1]
  5f6ddc:	e0222001 	eor	r2, r2, r1
  5f6de0:	e5c32001 	strb	r2, [r3, #1]
  5f6de4:	e5571001 	ldrb	r1, [r7, #-1]
  5f6de8:	e2433001 	sub	r3, r3, #1	; 0x1
  5f6dec:	e0222001 	eor	r2, r2, r1
  5f6df0:	e5472001 	strb	r2, [r7, #-1]
  5f6df4:	e2877001 	add	r7, r7, #1	; 0x1
  5f6df8:	3afffff1 	bcc	5f6dc4 <_ZN4Data16ScriptPlayRandom4readEP11IStreamBase+0x124>
  5f6dfc:	e5953008 	ldr	r3, [r5, #8]
  5f6e00:	e2844001 	add	r4, r4, #1	; 0x1
  5f6e04:	e1530004 	cmp	r3, r4
  5f6e08:	8595000c 	ldrhi	r0, [r5, #12]
  5f6e0c:	8affffdd 	bhi	5f6d88 <_ZN4Data16ScriptPlayRandom4readEP11IStreamBase+0xe8>
  5f6e10:	e28dd008 	add	sp, sp, #8	; 0x8
  5f6e14:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5f6e18:	0075c638 	.word	0x0075c638

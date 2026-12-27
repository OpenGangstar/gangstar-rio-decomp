/* _ZN13MemBlockScopeC1EPKcjPc
 * MemBlockScope::MemBlockScope(char const*, unsigned int, char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18829
 * Address: 0x0038be18  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemBlockScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18829
 * Status: analysis listing
 */

0038be18 <_ZN13MemBlockScopeC1EPKcjPc>:
  38be18:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38be1c:	e59f40bc 	ldr	r4, [pc, #188]	; 38bee0 <_ZN13MemBlockScopeC1EPKcjPc+0xc8>
  38be20:	e1a0a002 	mov	sl, r2
  38be24:	e59f20b8 	ldr	r2, [pc, #184]	; 38bee4 <_ZN13MemBlockScopeC1EPKcjPc+0xcc>
  38be28:	e08f4004 	add	r4, pc, r4
  38be2c:	e59f70b4 	ldr	r7, [pc, #180]	; 38bee8 <_ZN13MemBlockScopeC1EPKcjPc+0xd0>
  38be30:	e3530000 	cmp	r3, #0	; 0x0
  38be34:	e1a09000 	mov	r9, r0
  38be38:	e7942002 	ldr	r2, [r4, r2]
  38be3c:	13a00000 	movne	r0, #0	; 0x0
  38be40:	03a00001 	moveq	r0, #1	; 0x1
  38be44:	e7946007 	ldr	r6, [r4, r7]
  38be48:	e5925000 	ldr	r5, [r2]
  38be4c:	e285c001 	add	ip, r5, #1	; 0x1
  38be50:	e582c000 	str	ip, [r2]
  38be54:	e1a08285 	lsl	r8, r5, #5
  38be58:	e7861285 	str	r1, [r6, r5, lsl #5]
  38be5c:	e0866008 	add	r6, r6, r8
  38be60:	e5c6001c 	strb	r0, [r6, #28]
  38be64:	15863004 	strne	r3, [r6, #4]
  38be68:	0a000016 	beq	38bec8 <_ZN13MemBlockScopeC1EPKcjPc+0xb0>
  38be6c:	e1a05105 	lsl	r5, r5, #2
  38be70:	e7947007 	ldr	r7, [r4, r7]
  38be74:	e2855001 	add	r5, r5, #1	; 0x1
  38be78:	e3a02000 	mov	r2, #0	; 0x0
  38be7c:	e0878008 	add	r8, r7, r8
  38be80:	e0873185 	add	r3, r7, r5, lsl #3
  38be84:	e787a185 	str	sl, [r7, r5, lsl #3]
  38be88:	e5832004 	str	r2, [r3, #4]
  38be8c:	ebff927d 	bl	370888 <_ZN3glf11GlobalsBaseD1Ev-0xcc0>
  38be90:	e59f3054 	ldr	r3, [pc, #84]	; 38beec <_ZN13MemBlockScopeC1EPKcjPc+0xd4>
  38be94:	e7942003 	ldr	r2, [r4, r3]
  38be98:	e59f3050 	ldr	r3, [pc, #80]	; 38bef0 <_ZN13MemBlockScopeC1EPKcjPc+0xd8>
  38be9c:	e794c003 	ldr	ip, [r4, r3]
  38bea0:	e59f304c 	ldr	r3, [pc, #76]	; 38bef4 <_ZN13MemBlockScopeC1EPKcjPc+0xdc>
  38bea4:	e7941003 	ldr	r1, [r4, r3]
  38bea8:	e5880018 	str	r0, [r8, #24]
  38beac:	e1a00009 	mov	r0, r9
  38beb0:	e5923000 	ldr	r3, [r2]
  38beb4:	e58c6000 	str	r6, [ip]
  38beb8:	e283c001 	add	ip, r3, #1	; 0x1
  38bebc:	e582c000 	str	ip, [r2]
  38bec0:	e7816103 	str	r6, [r1, r3, lsl #2]
  38bec4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38bec8:	e1a02003 	mov	r2, r3
  38becc:	e1a0000a 	mov	r0, sl
  38bed0:	e3a03002 	mov	r3, #2	; 0x2
  38bed4:	eb0000f4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38bed8:	e5860004 	str	r0, [r6, #4]
  38bedc:	eaffffe2 	b	38be6c <_ZN13MemBlockScopeC1EPKcjPc+0x54>
  38bee0:	00af967c 	.word	0x00af967c
  38bee4:	00004874 	.word	0x00004874
  38bee8:	000021c0 	.word	0x000021c0
  38beec:	00000cac 	.word	0x00000cac
  38bef0:	00000620 	.word	0x00000620
  38bef4:	0000201c 	.word	0x0000201c

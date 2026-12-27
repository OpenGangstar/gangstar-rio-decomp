/* _ZN13MemBlockScopeC2EPKcjPc
 * MemBlockScope::MemBlockScope(char const*, unsigned int, char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9656
 * Address: 0x0038bd38  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemBlockScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9656
 * Status: analysis listing
 */

0038bd38 <_ZN13MemBlockScopeC2EPKcjPc>:
  38bd38:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38bd3c:	e59f40bc 	ldr	r4, [pc, #188]	; 38be00 <_ZN13MemBlockScopeC2EPKcjPc+0xc8>
  38bd40:	e1a0a002 	mov	sl, r2
  38bd44:	e59f20b8 	ldr	r2, [pc, #184]	; 38be04 <_ZN13MemBlockScopeC2EPKcjPc+0xcc>
  38bd48:	e08f4004 	add	r4, pc, r4
  38bd4c:	e59f70b4 	ldr	r7, [pc, #180]	; 38be08 <_ZN13MemBlockScopeC2EPKcjPc+0xd0>
  38bd50:	e3530000 	cmp	r3, #0	; 0x0
  38bd54:	e1a09000 	mov	r9, r0
  38bd58:	e7942002 	ldr	r2, [r4, r2]
  38bd5c:	13a00000 	movne	r0, #0	; 0x0
  38bd60:	03a00001 	moveq	r0, #1	; 0x1
  38bd64:	e7946007 	ldr	r6, [r4, r7]
  38bd68:	e5925000 	ldr	r5, [r2]
  38bd6c:	e285c001 	add	ip, r5, #1	; 0x1
  38bd70:	e582c000 	str	ip, [r2]
  38bd74:	e1a08285 	lsl	r8, r5, #5
  38bd78:	e7861285 	str	r1, [r6, r5, lsl #5]
  38bd7c:	e0866008 	add	r6, r6, r8
  38bd80:	e5c6001c 	strb	r0, [r6, #28]
  38bd84:	15863004 	strne	r3, [r6, #4]
  38bd88:	0a000016 	beq	38bde8 <_ZN13MemBlockScopeC2EPKcjPc+0xb0>
  38bd8c:	e1a05105 	lsl	r5, r5, #2
  38bd90:	e7947007 	ldr	r7, [r4, r7]
  38bd94:	e2855001 	add	r5, r5, #1	; 0x1
  38bd98:	e3a02000 	mov	r2, #0	; 0x0
  38bd9c:	e0878008 	add	r8, r7, r8
  38bda0:	e0873185 	add	r3, r7, r5, lsl #3
  38bda4:	e787a185 	str	sl, [r7, r5, lsl #3]
  38bda8:	e5832004 	str	r2, [r3, #4]
  38bdac:	ebff92b5 	bl	370888 <_ZN3glf11GlobalsBaseD1Ev-0xcc0>
  38bdb0:	e59f3054 	ldr	r3, [pc, #84]	; 38be0c <_ZN13MemBlockScopeC2EPKcjPc+0xd4>
  38bdb4:	e7942003 	ldr	r2, [r4, r3]
  38bdb8:	e59f3050 	ldr	r3, [pc, #80]	; 38be10 <_ZN13MemBlockScopeC2EPKcjPc+0xd8>
  38bdbc:	e794c003 	ldr	ip, [r4, r3]
  38bdc0:	e59f304c 	ldr	r3, [pc, #76]	; 38be14 <_ZN13MemBlockScopeC2EPKcjPc+0xdc>
  38bdc4:	e7941003 	ldr	r1, [r4, r3]
  38bdc8:	e5880018 	str	r0, [r8, #24]
  38bdcc:	e1a00009 	mov	r0, r9
  38bdd0:	e5923000 	ldr	r3, [r2]
  38bdd4:	e58c6000 	str	r6, [ip]
  38bdd8:	e283c001 	add	ip, r3, #1	; 0x1
  38bddc:	e582c000 	str	ip, [r2]
  38bde0:	e7816103 	str	r6, [r1, r3, lsl #2]
  38bde4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38bde8:	e1a02003 	mov	r2, r3
  38bdec:	e1a0000a 	mov	r0, sl
  38bdf0:	e3a03002 	mov	r3, #2	; 0x2
  38bdf4:	eb00012c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38bdf8:	e5860004 	str	r0, [r6, #4]
  38bdfc:	eaffffe2 	b	38bd8c <_ZN13MemBlockScopeC2EPKcjPc+0x54>
  38be00:	00af975c 	.word	0x00af975c
  38be04:	00004874 	.word	0x00004874
  38be08:	000021c0 	.word	0x000021c0
  38be0c:	00000cac 	.word	0x00000cac
  38be10:	00000620 	.word	0x00000620
  38be14:	0000201c 	.word	0x0000201c

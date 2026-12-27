/* _ZN13MemBlockScopeC2EPKcR16MemoryMappedFile
 * MemBlockScope::MemBlockScope(char const*, MemoryMappedFile&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3209
 * Address: 0x0038bef8  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemBlockScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3209
 * Status: analysis listing
 */

0038bef8 <_ZN13MemBlockScopeC2EPKcR16MemoryMappedFile>:
  38bef8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38befc:	e59f40bc 	ldr	r4, [pc, #188]	; 38bfc0 <_ZN13MemBlockScopeC2EPKcR16MemoryMappedFile+0xc8>
  38bf00:	e59f30bc 	ldr	r3, [pc, #188]	; 38bfc4 <_ZN13MemBlockScopeC2EPKcR16MemoryMappedFile+0xcc>
  38bf04:	e1a09000 	mov	r9, r0
  38bf08:	e08f4004 	add	r4, pc, r4
  38bf0c:	e59f70b4 	ldr	r7, [pc, #180]	; 38bfc8 <_ZN13MemBlockScopeC2EPKcR16MemoryMappedFile+0xd0>
  38bf10:	e7940003 	ldr	r0, [r4, r3]
  38bf14:	e7943007 	ldr	r3, [r4, r7]
  38bf18:	e5905000 	ldr	r5, [r0]
  38bf1c:	e285c001 	add	ip, r5, #1	; 0x1
  38bf20:	e580c000 	str	ip, [r0]
  38bf24:	e5920008 	ldr	r0, [r2, #8]
  38bf28:	e1a08285 	lsl	r8, r5, #5
  38bf2c:	e0836008 	add	r6, r3, r8
  38bf30:	e592a00c 	ldr	sl, [r2, #12]
  38bf34:	e3500000 	cmp	r0, #0	; 0x0
  38bf38:	e7831285 	str	r1, [r3, r5, lsl #5]
  38bf3c:	13a03000 	movne	r3, #0	; 0x0
  38bf40:	03a03001 	moveq	r3, #1	; 0x1
  38bf44:	e5c6301c 	strb	r3, [r6, #28]
  38bf48:	0a000017 	beq	38bfac <_ZN13MemBlockScopeC2EPKcR16MemoryMappedFile+0xb4>
  38bf4c:	e1a05105 	lsl	r5, r5, #2
  38bf50:	e7947007 	ldr	r7, [r4, r7]
  38bf54:	e2855001 	add	r5, r5, #1	; 0x1
  38bf58:	e5860004 	str	r0, [r6, #4]
  38bf5c:	e3a02000 	mov	r2, #0	; 0x0
  38bf60:	e0878008 	add	r8, r7, r8
  38bf64:	e0873185 	add	r3, r7, r5, lsl #3
  38bf68:	e787a185 	str	sl, [r7, r5, lsl #3]
  38bf6c:	e5832004 	str	r2, [r3, #4]
  38bf70:	ebff9244 	bl	370888 <_ZN3glf11GlobalsBaseD1Ev-0xcc0>
  38bf74:	e59f3050 	ldr	r3, [pc, #80]	; 38bfcc <_ZN13MemBlockScopeC2EPKcR16MemoryMappedFile+0xd4>
  38bf78:	e7942003 	ldr	r2, [r4, r3]
  38bf7c:	e59f304c 	ldr	r3, [pc, #76]	; 38bfd0 <_ZN13MemBlockScopeC2EPKcR16MemoryMappedFile+0xd8>
  38bf80:	e794c003 	ldr	ip, [r4, r3]
  38bf84:	e59f3048 	ldr	r3, [pc, #72]	; 38bfd4 <_ZN13MemBlockScopeC2EPKcR16MemoryMappedFile+0xdc>
  38bf88:	e7941003 	ldr	r1, [r4, r3]
  38bf8c:	e5880018 	str	r0, [r8, #24]
  38bf90:	e1a00009 	mov	r0, r9
  38bf94:	e5923000 	ldr	r3, [r2]
  38bf98:	e58c6000 	str	r6, [ip]
  38bf9c:	e283c001 	add	ip, r3, #1	; 0x1
  38bfa0:	e582c000 	str	ip, [r2]
  38bfa4:	e7816103 	str	r6, [r1, r3, lsl #2]
  38bfa8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38bfac:	e1a02000 	mov	r2, r0
  38bfb0:	e3a03002 	mov	r3, #2	; 0x2
  38bfb4:	e1a0000a 	mov	r0, sl
  38bfb8:	eb0000bb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38bfbc:	eaffffe2 	b	38bf4c <_ZN13MemBlockScopeC2EPKcR16MemoryMappedFile+0x54>
  38bfc0:	00af959c 	.word	0x00af959c
  38bfc4:	00004874 	.word	0x00004874
  38bfc8:	000021c0 	.word	0x000021c0
  38bfcc:	00000cac 	.word	0x00000cac
  38bfd0:	00000620 	.word	0x00000620
  38bfd4:	0000201c 	.word	0x0000201c

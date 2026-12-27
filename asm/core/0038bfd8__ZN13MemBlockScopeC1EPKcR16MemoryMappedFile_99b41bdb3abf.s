/* _ZN13MemBlockScopeC1EPKcR16MemoryMappedFile
 * MemBlockScope::MemBlockScope(char const*, MemoryMappedFile&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8956
 * Address: 0x0038bfd8  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemBlockScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8956
 * Status: analysis listing
 */

0038bfd8 <_ZN13MemBlockScopeC1EPKcR16MemoryMappedFile>:
  38bfd8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38bfdc:	e59f40bc 	ldr	r4, [pc, #188]	; 38c0a0 <_ZN13MemBlockScopeC1EPKcR16MemoryMappedFile+0xc8>
  38bfe0:	e59f30bc 	ldr	r3, [pc, #188]	; 38c0a4 <_ZN13MemBlockScopeC1EPKcR16MemoryMappedFile+0xcc>
  38bfe4:	e1a09000 	mov	r9, r0
  38bfe8:	e08f4004 	add	r4, pc, r4
  38bfec:	e59f70b4 	ldr	r7, [pc, #180]	; 38c0a8 <_ZN13MemBlockScopeC1EPKcR16MemoryMappedFile+0xd0>
  38bff0:	e7940003 	ldr	r0, [r4, r3]
  38bff4:	e7943007 	ldr	r3, [r4, r7]
  38bff8:	e5905000 	ldr	r5, [r0]
  38bffc:	e285c001 	add	ip, r5, #1	; 0x1
  38c000:	e580c000 	str	ip, [r0]
  38c004:	e5920008 	ldr	r0, [r2, #8]
  38c008:	e1a08285 	lsl	r8, r5, #5
  38c00c:	e0836008 	add	r6, r3, r8
  38c010:	e592a00c 	ldr	sl, [r2, #12]
  38c014:	e3500000 	cmp	r0, #0	; 0x0
  38c018:	e7831285 	str	r1, [r3, r5, lsl #5]
  38c01c:	13a03000 	movne	r3, #0	; 0x0
  38c020:	03a03001 	moveq	r3, #1	; 0x1
  38c024:	e5c6301c 	strb	r3, [r6, #28]
  38c028:	0a000017 	beq	38c08c <_ZN13MemBlockScopeC1EPKcR16MemoryMappedFile+0xb4>
  38c02c:	e1a05105 	lsl	r5, r5, #2
  38c030:	e7947007 	ldr	r7, [r4, r7]
  38c034:	e2855001 	add	r5, r5, #1	; 0x1
  38c038:	e5860004 	str	r0, [r6, #4]
  38c03c:	e3a02000 	mov	r2, #0	; 0x0
  38c040:	e0878008 	add	r8, r7, r8
  38c044:	e0873185 	add	r3, r7, r5, lsl #3
  38c048:	e787a185 	str	sl, [r7, r5, lsl #3]
  38c04c:	e5832004 	str	r2, [r3, #4]
  38c050:	ebff920c 	bl	370888 <_ZN3glf11GlobalsBaseD1Ev-0xcc0>
  38c054:	e59f3050 	ldr	r3, [pc, #80]	; 38c0ac <_ZN13MemBlockScopeC1EPKcR16MemoryMappedFile+0xd4>
  38c058:	e7942003 	ldr	r2, [r4, r3]
  38c05c:	e59f304c 	ldr	r3, [pc, #76]	; 38c0b0 <_ZN13MemBlockScopeC1EPKcR16MemoryMappedFile+0xd8>
  38c060:	e794c003 	ldr	ip, [r4, r3]
  38c064:	e59f3048 	ldr	r3, [pc, #72]	; 38c0b4 <_ZN13MemBlockScopeC1EPKcR16MemoryMappedFile+0xdc>
  38c068:	e7941003 	ldr	r1, [r4, r3]
  38c06c:	e5880018 	str	r0, [r8, #24]
  38c070:	e1a00009 	mov	r0, r9
  38c074:	e5923000 	ldr	r3, [r2]
  38c078:	e58c6000 	str	r6, [ip]
  38c07c:	e283c001 	add	ip, r3, #1	; 0x1
  38c080:	e582c000 	str	ip, [r2]
  38c084:	e7816103 	str	r6, [r1, r3, lsl #2]
  38c088:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38c08c:	e1a02000 	mov	r2, r0
  38c090:	e3a03002 	mov	r3, #2	; 0x2
  38c094:	e1a0000a 	mov	r0, sl
  38c098:	eb000083 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38c09c:	eaffffe2 	b	38c02c <_ZN13MemBlockScopeC1EPKcR16MemoryMappedFile+0x54>
  38c0a0:	00af94bc 	.word	0x00af94bc
  38c0a4:	00004874 	.word	0x00004874
  38c0a8:	000021c0 	.word	0x000021c0
  38c0ac:	00000cac 	.word	0x00000cac
  38c0b0:	00000620 	.word	0x00000620
  38c0b4:	0000201c 	.word	0x0000201c

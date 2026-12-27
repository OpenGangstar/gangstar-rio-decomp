/* _ZN13MemBlockScopeD2Ev
 * MemBlockScope::~MemBlockScope()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14739
 * Address: 0x0038c0b8  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemBlockScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14739
 * Status: analysis listing
 */

0038c0b8 <_ZN13MemBlockScopeD2Ev>:
  38c0b8:	e59f3060 	ldr	r3, [pc, #96]	; 38c120 <_ZN13MemBlockScopeD2Ev+0x68>
  38c0bc:	e92d4070 	push	{r4, r5, r6, lr}
  38c0c0:	e79f4003 	ldr	r4, [pc, r3]
  38c0c4:	e1a05000 	mov	r5, r0
  38c0c8:	e59f0054 	ldr	r0, [pc, #84]	; 38c124 <_ZN13MemBlockScopeD2Ev+0x6c>
  38c0cc:	e5941000 	ldr	r1, [r4]
  38c0d0:	e08f0000 	add	r0, pc, r0
  38c0d4:	e591300c 	ldr	r3, [r1, #12]
  38c0d8:	e5912008 	ldr	r2, [r1, #8]
  38c0dc:	e5911000 	ldr	r1, [r1]
  38c0e0:	e0632002 	rsb	r2, r3, r2
  38c0e4:	ebff9127 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  38c0e8:	e59f3038 	ldr	r3, [pc, #56]	; 38c128 <_ZN13MemBlockScopeD2Ev+0x70>
  38c0ec:	e79f2003 	ldr	r2, [pc, r3]
  38c0f0:	e5923000 	ldr	r3, [r2]
  38c0f4:	e2433001 	sub	r3, r3, #1	; 0x1
  38c0f8:	e5823000 	str	r3, [r2]
  38c0fc:	e3530000 	cmp	r3, #0	; 0x0
  38c100:	d3a03000 	movle	r3, #0	; 0x0
  38c104:	d5843000 	strle	r3, [r4]
  38c108:	c59f201c 	ldrgt	r2, [pc, #28]	; 38c12c <_ZN13MemBlockScopeD2Ev+0x74>
  38c10c:	c79f2002 	ldrgt	r2, [pc, r2]
  38c110:	c7923103 	ldrgt	r3, [r2, r3, lsl #2]
  38c114:	c5843000 	strgt	r3, [r4]
  38c118:	e1a00005 	mov	r0, r5
  38c11c:	e8bd8070 	pop	{r4, r5, r6, pc}
  38c120:	00af9a04 	.word	0x00af9a04
  38c124:	0099dd08 	.word	0x0099dd08
  38c128:	00afa064 	.word	0x00afa064
  38c12c:	00afb3b4 	.word	0x00afb3b4

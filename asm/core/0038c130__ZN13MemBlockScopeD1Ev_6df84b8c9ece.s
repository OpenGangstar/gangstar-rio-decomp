/* _ZN13MemBlockScopeD1Ev
 * MemBlockScope::~MemBlockScope()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26539
 * Address: 0x0038c130  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemBlockScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26539
 * Status: analysis listing
 */

0038c130 <_ZN13MemBlockScopeD1Ev>:
  38c130:	e59f3060 	ldr	r3, [pc, #96]	; 38c198 <_ZN13MemBlockScopeD1Ev+0x68>
  38c134:	e92d4070 	push	{r4, r5, r6, lr}
  38c138:	e79f4003 	ldr	r4, [pc, r3]
  38c13c:	e1a05000 	mov	r5, r0
  38c140:	e59f0054 	ldr	r0, [pc, #84]	; 38c19c <_ZN13MemBlockScopeD1Ev+0x6c>
  38c144:	e5941000 	ldr	r1, [r4]
  38c148:	e08f0000 	add	r0, pc, r0
  38c14c:	e591300c 	ldr	r3, [r1, #12]
  38c150:	e5912008 	ldr	r2, [r1, #8]
  38c154:	e5911000 	ldr	r1, [r1]
  38c158:	e0632002 	rsb	r2, r3, r2
  38c15c:	ebff9109 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  38c160:	e59f3038 	ldr	r3, [pc, #56]	; 38c1a0 <_ZN13MemBlockScopeD1Ev+0x70>
  38c164:	e79f2003 	ldr	r2, [pc, r3]
  38c168:	e5923000 	ldr	r3, [r2]
  38c16c:	e2433001 	sub	r3, r3, #1	; 0x1
  38c170:	e5823000 	str	r3, [r2]
  38c174:	e3530000 	cmp	r3, #0	; 0x0
  38c178:	d3a03000 	movle	r3, #0	; 0x0
  38c17c:	d5843000 	strle	r3, [r4]
  38c180:	c59f201c 	ldrgt	r2, [pc, #28]	; 38c1a4 <_ZN13MemBlockScopeD1Ev+0x74>
  38c184:	c79f2002 	ldrgt	r2, [pc, r2]
  38c188:	c7923103 	ldrgt	r3, [r2, r3, lsl #2]
  38c18c:	c5843000 	strgt	r3, [r4]
  38c190:	e1a00005 	mov	r0, r5
  38c194:	e8bd8070 	pop	{r4, r5, r6, pc}
  38c198:	00af998c 	.word	0x00af998c
  38c19c:	0099dc90 	.word	0x0099dc90
  38c1a0:	00af9fec 	.word	0x00af9fec
  38c1a4:	00afb33c 	.word	0x00afb33c

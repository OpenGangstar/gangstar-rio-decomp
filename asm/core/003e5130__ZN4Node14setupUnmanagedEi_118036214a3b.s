/* _ZN4Node14setupUnmanagedEi
 * Node::setupUnmanaged(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31213
 * Address: 0x003e5130  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Node
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31213
 * Status: analysis listing
 */

003e5130 <_ZN4Node14setupUnmanagedEi>:
  3e5130:	e92d4070 	push	{r4, r5, r6, lr}
  3e5134:	e5902008 	ldr	r2, [r0, #8]
  3e5138:	e3510000 	cmp	r1, #0	; 0x0
  3e513c:	d3a03000 	movle	r3, #0	; 0x0
  3e5140:	c3a03001 	movgt	r3, #1	; 0x1
  3e5144:	e1a04000 	mov	r4, r0
  3e5148:	e3520000 	cmp	r2, #0	; 0x0
  3e514c:	13a03000 	movne	r3, #0	; 0x0
  3e5150:	e3530000 	cmp	r3, #0	; 0x0
  3e5154:	08bd8070 	popeq	{r4, r5, r6, pc}
  3e5158:	e1a05101 	lsl	r5, r1, #2
  3e515c:	e59f1024 	ldr	r1, [pc, #36]	; 3e5188 <_ZN4Node14setupUnmanagedEi+0x58>
  3e5160:	e300210a 	movw	r2, #266	; 0x10a
  3e5164:	e1a00005 	mov	r0, r5
  3e5168:	e08f1001 	add	r1, pc, r1
  3e516c:	e3a03002 	mov	r3, #2	; 0x2
  3e5170:	ebfe9c4d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3e5174:	e1a02005 	mov	r2, r5
  3e5178:	e3a01000 	mov	r1, #0	; 0x0
  3e517c:	e5840008 	str	r0, [r4, #8]
  3e5180:	e8bd4070 	pop	{r4, r5, r6, lr}
  3e5184:	eafe2e79 	b	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  3e5188:	00948e28 	.word	0x00948e28

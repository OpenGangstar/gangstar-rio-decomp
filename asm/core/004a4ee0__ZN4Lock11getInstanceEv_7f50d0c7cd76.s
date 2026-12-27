/* _ZN4Lock11getInstanceEv
 * Lock::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32091
 * Address: 0x004a4ee0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock; source candidate from embedded path
 * Source file candidate: Lock.cpp
 * Section: .text
 * Alias symbol indices: 32091
 * Status: analysis listing
 */

004a4ee0 <_ZN4Lock11getInstanceEv>:
  4a4ee0:	e59f3054 	ldr	r3, [pc, #84]	; 4a4f3c <_ZN4Lock11getInstanceEv+0x5c>
  4a4ee4:	e92d4070 	push	{r4, r5, r6, lr}
  4a4ee8:	e79f5003 	ldr	r5, [pc, r3]
  4a4eec:	e5954000 	ldr	r4, [r5]
  4a4ef0:	e3540000 	cmp	r4, #0	; 0x0
  4a4ef4:	0a000001 	beq	4a4f00 <_ZN4Lock11getInstanceEv+0x20>
  4a4ef8:	e1a00004 	mov	r0, r4
  4a4efc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a4f00:	e59f1038 	ldr	r1, [pc, #56]	; 4a4f40 <_ZN4Lock11getInstanceEv+0x60>
  4a4f04:	e3a02015 	mov	r2, #21	; 0x15
  4a4f08:	e3a03001 	mov	r3, #1	; 0x1
  4a4f0c:	e3a00028 	mov	r0, #40	; 0x28
  4a4f10:	e08f1001 	add	r1, pc, r1
  4a4f14:	ebfb9ce4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4a4f18:	e59f1024 	ldr	r1, [pc, #36]	; 4a4f44 <_ZN4Lock11getInstanceEv+0x64>
  4a4f1c:	e3a02000 	mov	r2, #0	; 0x0
  4a4f20:	e3a03001 	mov	r3, #1	; 0x1
  4a4f24:	e08f1001 	add	r1, pc, r1
  4a4f28:	e1a04000 	mov	r4, r0
  4a4f2c:	eb000208 	bl	4a5754 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb>
  4a4f30:	e5854000 	str	r4, [r5]
  4a4f34:	e1a00004 	mov	r0, r4
  4a4f38:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a4f3c:	009e0fd4 	.word	0x009e0fd4
  4a4f40:	00895d0c 	.word	0x00895d0c
  4a4f44:	00895d3c 	.word	0x00895d3c

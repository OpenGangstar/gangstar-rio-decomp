/* _ZN20NPCRoundRobinManagerD2Ev
 * NPCRoundRobinManager::~NPCRoundRobinManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20401
 * Address: 0x004ab69c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCRoundRobinManager; source candidate from embedded path
 * Source file candidate: NPCRoundRobinManager.cpp
 * Section: .text
 * Alias symbol indices: 20401
 * Status: analysis listing
 */

004ab69c <_ZN20NPCRoundRobinManagerD2Ev>:
  4ab69c:	e59f3040 	ldr	r3, [pc, #64]	; 4ab6e4 <_ZN20NPCRoundRobinManagerD2Ev+0x48>
  4ab6a0:	e92d4070 	push	{r4, r5, r6, lr}
  4ab6a4:	e79f3003 	ldr	r3, [pc, r3]
  4ab6a8:	e1a05000 	mov	r5, r0
  4ab6ac:	e5932000 	ldr	r2, [r3]
  4ab6b0:	e1520000 	cmp	r2, r0
  4ab6b4:	03a02000 	moveq	r2, #0	; 0x0
  4ab6b8:	05832000 	streq	r2, [r3]
  4ab6bc:	e5900000 	ldr	r0, [r0]
  4ab6c0:	e1500005 	cmp	r0, r5
  4ab6c4:	0a000004 	beq	4ab6dc <_ZN20NPCRoundRobinManagerD2Ev+0x40>
  4ab6c8:	e5904000 	ldr	r4, [r0]
  4ab6cc:	ebfb83e4 	bl	38c664 <_ZdlPv>
  4ab6d0:	e1540005 	cmp	r4, r5
  4ab6d4:	e1a00004 	mov	r0, r4
  4ab6d8:	1afffffa 	bne	4ab6c8 <_ZN20NPCRoundRobinManagerD2Ev+0x2c>
  4ab6dc:	e1a00005 	mov	r0, r5
  4ab6e0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ab6e4:	009dbbd4 	.word	0x009dbbd4

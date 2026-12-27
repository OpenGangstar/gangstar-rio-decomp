/* _ZN20NPCRoundRobinManagerD1Ev
 * NPCRoundRobinManager::~NPCRoundRobinManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23862
 * Address: 0x004ab6e8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCRoundRobinManager; source candidate from embedded path
 * Source file candidate: NPCRoundRobinManager.cpp
 * Section: .text
 * Alias symbol indices: 23862
 * Status: analysis listing
 */

004ab6e8 <_ZN20NPCRoundRobinManagerD1Ev>:
  4ab6e8:	e59f3040 	ldr	r3, [pc, #64]	; 4ab730 <_ZN20NPCRoundRobinManagerD1Ev+0x48>
  4ab6ec:	e92d4070 	push	{r4, r5, r6, lr}
  4ab6f0:	e79f3003 	ldr	r3, [pc, r3]
  4ab6f4:	e1a05000 	mov	r5, r0
  4ab6f8:	e5932000 	ldr	r2, [r3]
  4ab6fc:	e1520000 	cmp	r2, r0
  4ab700:	03a02000 	moveq	r2, #0	; 0x0
  4ab704:	05832000 	streq	r2, [r3]
  4ab708:	e5900000 	ldr	r0, [r0]
  4ab70c:	e1500005 	cmp	r0, r5
  4ab710:	0a000004 	beq	4ab728 <_ZN20NPCRoundRobinManagerD1Ev+0x40>
  4ab714:	e5904000 	ldr	r4, [r0]
  4ab718:	ebfb83d1 	bl	38c664 <_ZdlPv>
  4ab71c:	e1540005 	cmp	r4, r5
  4ab720:	e1a00004 	mov	r0, r4
  4ab724:	1afffffa 	bne	4ab714 <_ZN20NPCRoundRobinManagerD1Ev+0x2c>
  4ab728:	e1a00005 	mov	r0, r5
  4ab72c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ab730:	009dbb88 	.word	0x009dbb88

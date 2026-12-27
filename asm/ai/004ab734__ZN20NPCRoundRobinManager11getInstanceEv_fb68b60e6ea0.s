/* _ZN20NPCRoundRobinManager11getInstanceEv
 * NPCRoundRobinManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15963
 * Address: 0x004ab734  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCRoundRobinManager; source candidate from embedded path
 * Source file candidate: NPCRoundRobinManager.cpp
 * Section: .text
 * Alias symbol indices: 15963
 * Status: analysis listing
 */

004ab734 <_ZN20NPCRoundRobinManager11getInstanceEv>:
  4ab734:	e59f3044 	ldr	r3, [pc, #68]	; 4ab780 <_ZN20NPCRoundRobinManager11getInstanceEv+0x4c>
  4ab738:	e92d4070 	push	{r4, r5, r6, lr}
  4ab73c:	e79f4003 	ldr	r4, [pc, r3]
  4ab740:	e5945000 	ldr	r5, [r4]
  4ab744:	e3550000 	cmp	r5, #0	; 0x0
  4ab748:	0a000001 	beq	4ab754 <_ZN20NPCRoundRobinManager11getInstanceEv+0x20>
  4ab74c:	e1a00005 	mov	r0, r5
  4ab750:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ab754:	e59f1028 	ldr	r1, [pc, #40]	; 4ab784 <_ZN20NPCRoundRobinManager11getInstanceEv+0x50>
  4ab758:	e3a02022 	mov	r2, #34	; 0x22
  4ab75c:	e3a03001 	mov	r3, #1	; 0x1
  4ab760:	e3a0000c 	mov	r0, #12	; 0xc
  4ab764:	e08f1001 	add	r1, pc, r1
  4ab768:	ebfb82cf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ab76c:	e1a05000 	mov	r5, r0
  4ab770:	ebffffc1 	bl	4ab67c <_ZN20NPCRoundRobinManagerC1Ev>
  4ab774:	e5845000 	str	r5, [r4]
  4ab778:	e1a00005 	mov	r0, r5
  4ab77c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ab780:	009dbb3c 	.word	0x009dbb3c
  4ab784:	0088f574 	.word	0x0088f574

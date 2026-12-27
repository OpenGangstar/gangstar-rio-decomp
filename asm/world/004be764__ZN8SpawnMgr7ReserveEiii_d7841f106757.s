/* _ZN8SpawnMgr7ReserveEiii
 * SpawnMgr::Reserve(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9686
 * Address: 0x004be764  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9686
 * Status: analysis listing
 */

004be764 <_ZN8SpawnMgr7ReserveEiii>:
  4be764:	e30ec110 	movw	ip, #57616	; 0xe110
  4be768:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  4be76c:	e790400c 	ldr	r4, [r0, ip]
  4be770:	e1540001 	cmp	r4, r1
  4be774:	a3a04000 	movge	r4, #0	; 0x0
  4be778:	b3a04001 	movlt	r4, #1	; 0x1
  4be77c:	e3510000 	cmp	r1, #0	; 0x0
  4be780:	03844001 	orreq	r4, r4, #1	; 0x1
  4be784:	e3540000 	cmp	r4, #0	; 0x0
  4be788:	1780100c 	strne	r1, [r0, ip]
  4be78c:	e30e1114 	movw	r1, #57620	; 0xe114
  4be790:	e790c001 	ldr	ip, [r0, r1]
  4be794:	e15c0002 	cmp	ip, r2
  4be798:	a3a0c000 	movge	ip, #0	; 0x0
  4be79c:	b3a0c001 	movlt	ip, #1	; 0x1
  4be7a0:	e3520000 	cmp	r2, #0	; 0x0
  4be7a4:	038cc001 	orreq	ip, ip, #1	; 0x1
  4be7a8:	e35c0000 	cmp	ip, #0	; 0x0
  4be7ac:	17802001 	strne	r2, [r0, r1]
  4be7b0:	e30e2118 	movw	r2, #57624	; 0xe118
  4be7b4:	e7901002 	ldr	r1, [r0, r2]
  4be7b8:	e1510003 	cmp	r1, r3
  4be7bc:	a3a01000 	movge	r1, #0	; 0x0
  4be7c0:	b3a01001 	movlt	r1, #1	; 0x1
  4be7c4:	e3530000 	cmp	r3, #0	; 0x0
  4be7c8:	03811001 	orreq	r1, r1, #1	; 0x1
  4be7cc:	e3510000 	cmp	r1, #0	; 0x0
  4be7d0:	17803002 	strne	r3, [r0, r2]
  4be7d4:	e30e3120 	movw	r3, #57632	; 0xe120
  4be7d8:	e3a02000 	mov	r2, #0	; 0x0
  4be7dc:	e7c02003 	strb	r2, [r0, r3]
  4be7e0:	e8bd0010 	pop	{r4}
  4be7e4:	e12fff1e 	bx	lr

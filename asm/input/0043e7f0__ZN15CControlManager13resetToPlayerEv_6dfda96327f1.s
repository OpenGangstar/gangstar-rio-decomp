/* _ZN15CControlManager13resetToPlayerEv
 * CControlManager::resetToPlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2550
 * Address: 0x0043e7f0  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 2550
 * Status: analysis listing
 */

0043e7f0 <_ZN15CControlManager13resetToPlayerEv>:
  43e7f0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43e7f4:	e5903004 	ldr	r3, [r0, #4]
  43e7f8:	e59f4108 	ldr	r4, [pc, #264]	; 43e908 <_ZN15CControlManager13resetToPlayerEv+0x118>
  43e7fc:	e1a05000 	mov	r5, r0
  43e800:	e3530000 	cmp	r3, #0	; 0x0
  43e804:	e08f4004 	add	r4, pc, r4
  43e808:	0a000006 	beq	43e828 <_ZN15CControlManager13resetToPlayerEv+0x38>
  43e80c:	e59f20f8 	ldr	r2, [pc, #248]	; 43e90c <_ZN15CControlManager13resetToPlayerEv+0x11c>
  43e810:	e1a00003 	mov	r0, r3
  43e814:	e5933000 	ldr	r3, [r3]
  43e818:	e7942002 	ldr	r2, [r4, r2]
  43e81c:	e5921000 	ldr	r1, [r2]
  43e820:	e1a0e00f 	mov	lr, pc
  43e824:	e593f024 	ldr	pc, [r3, #36]
  43e828:	e5957008 	ldr	r7, [r5, #8]
  43e82c:	e3570000 	cmp	r7, #0	; 0x0
  43e830:	0a00000b 	beq	43e864 <_ZN15CControlManager13resetToPlayerEv+0x74>
  43e834:	e59f30d0 	ldr	r3, [pc, #208]	; 43e90c <_ZN15CControlManager13resetToPlayerEv+0x11c>
  43e838:	e5972000 	ldr	r2, [r7]
  43e83c:	e7943003 	ldr	r3, [r4, r3]
  43e840:	e5926024 	ldr	r6, [r2, #36]
  43e844:	e5933000 	ldr	r3, [r3]
  43e848:	e1a00003 	mov	r0, r3
  43e84c:	e5933000 	ldr	r3, [r3]
  43e850:	e1a0e00f 	mov	lr, pc
  43e854:	e593f140 	ldr	pc, [r3, #320]
  43e858:	e1a01000 	mov	r1, r0
  43e85c:	e1a00007 	mov	r0, r7
  43e860:	e12fff36 	blx	r6
  43e864:	e595700c 	ldr	r7, [r5, #12]
  43e868:	e3570000 	cmp	r7, #0	; 0x0
  43e86c:	0a00000b 	beq	43e8a0 <_ZN15CControlManager13resetToPlayerEv+0xb0>
  43e870:	e59f3094 	ldr	r3, [pc, #148]	; 43e90c <_ZN15CControlManager13resetToPlayerEv+0x11c>
  43e874:	e5972000 	ldr	r2, [r7]
  43e878:	e7943003 	ldr	r3, [r4, r3]
  43e87c:	e5926024 	ldr	r6, [r2, #36]
  43e880:	e5933000 	ldr	r3, [r3]
  43e884:	e1a00003 	mov	r0, r3
  43e888:	e5933000 	ldr	r3, [r3]
  43e88c:	e1a0e00f 	mov	lr, pc
  43e890:	e593f140 	ldr	pc, [r3, #320]
  43e894:	e1a01000 	mov	r1, r0
  43e898:	e1a00007 	mov	r0, r7
  43e89c:	e12fff36 	blx	r6
  43e8a0:	e5953010 	ldr	r3, [r5, #16]
  43e8a4:	e3530000 	cmp	r3, #0	; 0x0
  43e8a8:	0a000006 	beq	43e8c8 <_ZN15CControlManager13resetToPlayerEv+0xd8>
  43e8ac:	e59f2058 	ldr	r2, [pc, #88]	; 43e90c <_ZN15CControlManager13resetToPlayerEv+0x11c>
  43e8b0:	e1a00003 	mov	r0, r3
  43e8b4:	e5933000 	ldr	r3, [r3]
  43e8b8:	e7942002 	ldr	r2, [r4, r2]
  43e8bc:	e5921000 	ldr	r1, [r2]
  43e8c0:	e1a0e00f 	mov	lr, pc
  43e8c4:	e593f024 	ldr	pc, [r3, #36]
  43e8c8:	e5955018 	ldr	r5, [r5, #24]
  43e8cc:	e3550000 	cmp	r5, #0	; 0x0
  43e8d0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  43e8d4:	e59f3030 	ldr	r3, [pc, #48]	; 43e90c <_ZN15CControlManager13resetToPlayerEv+0x11c>
  43e8d8:	e5952000 	ldr	r2, [r5]
  43e8dc:	e7943003 	ldr	r3, [r4, r3]
  43e8e0:	e5924024 	ldr	r4, [r2, #36]
  43e8e4:	e5933000 	ldr	r3, [r3]
  43e8e8:	e1a00003 	mov	r0, r3
  43e8ec:	e5933000 	ldr	r3, [r3]
  43e8f0:	e1a0e00f 	mov	lr, pc
  43e8f4:	e593f140 	ldr	pc, [r3, #320]
  43e8f8:	e1a01000 	mov	r1, r0
  43e8fc:	e1a00005 	mov	r0, r5
  43e900:	e12fff34 	blx	r4
  43e904:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43e908:	00a46ca0 	.word	0x00a46ca0
  43e90c:	00003748 	.word	0x00003748

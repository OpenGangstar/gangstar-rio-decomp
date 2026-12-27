/* _ZN19SunOcclusionManager11GetInstanceEv
 * SunOcclusionManager::GetInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16322
 * Address: 0x005127b4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 16322
 * Status: analysis listing
 */

005127b4 <_ZN19SunOcclusionManager11GetInstanceEv>:
  5127b4:	e59f3044 	ldr	r3, [pc, #68]	; 512800 <_ZN19SunOcclusionManager11GetInstanceEv+0x4c>
  5127b8:	e92d4070 	push	{r4, r5, r6, lr}
  5127bc:	e79f4003 	ldr	r4, [pc, r3]
  5127c0:	e5945000 	ldr	r5, [r4]
  5127c4:	e3550000 	cmp	r5, #0	; 0x0
  5127c8:	0a000001 	beq	5127d4 <_ZN19SunOcclusionManager11GetInstanceEv+0x20>
  5127cc:	e1a00005 	mov	r0, r5
  5127d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5127d4:	e59f1028 	ldr	r1, [pc, #40]	; 512804 <_ZN19SunOcclusionManager11GetInstanceEv+0x50>
  5127d8:	e3a02027 	mov	r2, #39	; 0x27
  5127dc:	e3a03001 	mov	r3, #1	; 0x1
  5127e0:	e3a00030 	mov	r0, #48	; 0x30
  5127e4:	e08f1001 	add	r1, pc, r1
  5127e8:	ebf9e6af 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5127ec:	e1a05000 	mov	r5, r0
  5127f0:	ebffffc7 	bl	512714 <_ZN19SunOcclusionManagerC1Ev>
  5127f4:	e5845000 	str	r5, [r4]
  5127f8:	e1a00005 	mov	r0, r5
  5127fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  512800:	00976960 	.word	0x00976960
  512804:	00831c74 	.word	0x00831c74

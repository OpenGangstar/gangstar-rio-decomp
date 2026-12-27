/* _ZN10GameObjectC2Eb
 * GameObject::GameObject(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16804
 * Address: 0x004f6698  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 16804
 * Status: analysis listing
 */

004f6698 <_ZN10GameObjectC2Eb>:
  4f6698:	e92d4070 	push	{r4, r5, r6, lr}
  4f669c:	e59f5074 	ldr	r5, [pc, #116]	; 4f6718 <_ZN10GameObjectC2Eb+0x80>
  4f66a0:	e1a04000 	mov	r4, r0
  4f66a4:	ebfb5050 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  4f66a8:	e59f306c 	ldr	r3, [pc, #108]	; 4f671c <_ZN10GameObjectC2Eb+0x84>
  4f66ac:	e08f5005 	add	r5, pc, r5
  4f66b0:	e3a06000 	mov	r6, #0	; 0x0
  4f66b4:	e2840074 	add	r0, r4, #116	; 0x74
  4f66b8:	e584606c 	str	r6, [r4, #108]
  4f66bc:	e7953003 	ldr	r3, [r5, r3]
  4f66c0:	e5846070 	str	r6, [r4, #112]
  4f66c4:	e2832e16 	add	r2, r3, #352	; 0x160
  4f66c8:	e2833008 	add	r3, r3, #8	; 0x8
  4f66cc:	e5842004 	str	r2, [r4, #4]
  4f66d0:	e5843000 	str	r3, [r4]
  4f66d4:	ebfbb3a7 	bl	3e3578 <_ZN13CollisionMeshC1Ev>
  4f66d8:	e3a03064 	mov	r3, #100	; 0x64
  4f66dc:	e3a02001 	mov	r2, #1	; 0x1
  4f66e0:	e5c460fc 	strb	r6, [r4, #252]
  4f66e4:	e5c420ee 	strb	r2, [r4, #238]
  4f66e8:	e1a00004 	mov	r0, r4
  4f66ec:	e3e02000 	mvn	r2, #0	; 0x0
  4f66f0:	e58460b0 	str	r6, [r4, #176]
  4f66f4:	e58460b4 	str	r6, [r4, #180]
  4f66f8:	e58430c0 	str	r3, [r4, #192]
  4f66fc:	e58420f8 	str	r2, [r4, #248]
  4f6700:	e58430b8 	str	r3, [r4, #184]
  4f6704:	e58460bc 	str	r6, [r4, #188]
  4f6708:	e5c460ec 	strb	r6, [r4, #236]
  4f670c:	e5c460ed 	strb	r6, [r4, #237]
  4f6710:	e58460f0 	str	r6, [r4, #240]
  4f6714:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f6718:	0098edf8 	.word	0x0098edf8
  4f671c:	00002d7c 	.word	0x00002d7c

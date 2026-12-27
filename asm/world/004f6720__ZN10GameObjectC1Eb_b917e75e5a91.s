/* _ZN10GameObjectC1Eb
 * GameObject::GameObject(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3398
 * Address: 0x004f6720  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 3398
 * Status: analysis listing
 */

004f6720 <_ZN10GameObjectC1Eb>:
  4f6720:	e92d4070 	push	{r4, r5, r6, lr}
  4f6724:	e59f5074 	ldr	r5, [pc, #116]	; 4f67a0 <_ZN10GameObjectC1Eb+0x80>
  4f6728:	e1a04000 	mov	r4, r0
  4f672c:	ebfb502e 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  4f6730:	e59f306c 	ldr	r3, [pc, #108]	; 4f67a4 <_ZN10GameObjectC1Eb+0x84>
  4f6734:	e08f5005 	add	r5, pc, r5
  4f6738:	e3a06000 	mov	r6, #0	; 0x0
  4f673c:	e2840074 	add	r0, r4, #116	; 0x74
  4f6740:	e584606c 	str	r6, [r4, #108]
  4f6744:	e7953003 	ldr	r3, [r5, r3]
  4f6748:	e5846070 	str	r6, [r4, #112]
  4f674c:	e2832e16 	add	r2, r3, #352	; 0x160
  4f6750:	e2833008 	add	r3, r3, #8	; 0x8
  4f6754:	e5842004 	str	r2, [r4, #4]
  4f6758:	e5843000 	str	r3, [r4]
  4f675c:	ebfbb385 	bl	3e3578 <_ZN13CollisionMeshC1Ev>
  4f6760:	e3a03064 	mov	r3, #100	; 0x64
  4f6764:	e3a02001 	mov	r2, #1	; 0x1
  4f6768:	e5c460fc 	strb	r6, [r4, #252]
  4f676c:	e5c420ee 	strb	r2, [r4, #238]
  4f6770:	e1a00004 	mov	r0, r4
  4f6774:	e3e02000 	mvn	r2, #0	; 0x0
  4f6778:	e58460b0 	str	r6, [r4, #176]
  4f677c:	e58460b4 	str	r6, [r4, #180]
  4f6780:	e58430c0 	str	r3, [r4, #192]
  4f6784:	e58420f8 	str	r2, [r4, #248]
  4f6788:	e58430b8 	str	r3, [r4, #184]
  4f678c:	e58460bc 	str	r6, [r4, #188]
  4f6790:	e5c460ec 	strb	r6, [r4, #236]
  4f6794:	e5c460ed 	strb	r6, [r4, #237]
  4f6798:	e58460f0 	str	r6, [r4, #240]
  4f679c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f67a0:	0098ed70 	.word	0x0098ed70
  4f67a4:	00002d7c 	.word	0x00002d7c

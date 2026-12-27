/* _ZN10GameObject10tagForKillEbb
 * GameObject::tagForKill(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25873
 * Address: 0x004f78e8  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 25873
 * Status: analysis listing
 */

004f78e8 <_ZN10GameObject10tagForKillEbb>:
  4f78e8:	e3510000 	cmp	r1, #0	; 0x0
  4f78ec:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f78f0:	e1a04000 	mov	r4, r0
  4f78f4:	0a000011 	beq	4f7940 <_ZN10GameObject10tagForKillEbb+0x58>
  4f78f8:	e5903008 	ldr	r3, [r0, #8]
  4f78fc:	e3520000 	cmp	r2, #0	; 0x0
  4f7900:	e59020b4 	ldr	r2, [r0, #180]
  4f7904:	e3833004 	orr	r3, r3, #4	; 0x4
  4f7908:	e5803008 	str	r3, [r0, #8]
  4f790c:	e3822801 	orr	r2, r2, #65536	; 0x10000
  4f7910:	e58020b4 	str	r2, [r0, #180]
  4f7914:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4f7918:	e3a01000 	mov	r1, #0	; 0x0
  4f791c:	ebfb4f37 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  4f7920:	e3a01001 	mov	r1, #1	; 0x1
  4f7924:	e1a02001 	mov	r2, r1
  4f7928:	e1a00004 	mov	r0, r4
  4f792c:	ebfca2f5 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  4f7930:	ebfa6435 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4f7934:	e1a01004 	mov	r1, r4
  4f7938:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4f793c:	eafd77f0 	b	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  4f7940:	e59030b4 	ldr	r3, [r0, #180]
  4f7944:	e3a02001 	mov	r2, #1	; 0x1
  4f7948:	e3c33801 	bic	r3, r3, #65536	; 0x10000
  4f794c:	e58030b4 	str	r3, [r0, #180]
  4f7950:	ebfca2ec 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  4f7954:	ebfa642c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4f7958:	e1a06000 	mov	r6, r0
  4f795c:	e5b670fc 	ldr	r7, [r6, #252]!
  4f7960:	e1570006 	cmp	r7, r6
  4f7964:	0a000006 	beq	4f7984 <_ZN10GameObject10tagForKillEbb+0x9c>
  4f7968:	e5973008 	ldr	r3, [r7, #8]
  4f796c:	e5975000 	ldr	r5, [r7]
  4f7970:	e1540003 	cmp	r4, r3
  4f7974:	0a000006 	beq	4f7994 <_ZN10GameObject10tagForKillEbb+0xac>
  4f7978:	e1560005 	cmp	r6, r5
  4f797c:	e1a07005 	mov	r7, r5
  4f7980:	1afffff8 	bne	4f7968 <_ZN10GameObject10tagForKillEbb+0x80>
  4f7984:	e1a00004 	mov	r0, r4
  4f7988:	e3e01000 	mvn	r1, #0	; 0x0
  4f798c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4f7990:	eafb4f1a 	b	3cb600 <_ZN11LevelObject13showHighlightEi>
  4f7994:	e1a00007 	mov	r0, r7
  4f7998:	eb1d0ea6 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  4f799c:	e1a00007 	mov	r0, r7
  4f79a0:	e3a01000 	mov	r1, #0	; 0x0
  4f79a4:	ebfa5275 	bl	38c380 <_Z10CustomFreePvi>
  4f79a8:	eafffff2 	b	4f7978 <_ZN10GameObject10tagForKillEbb+0x90>

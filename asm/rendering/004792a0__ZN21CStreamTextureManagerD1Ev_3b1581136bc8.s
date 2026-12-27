/* _ZN21CStreamTextureManagerD1Ev
 * CStreamTextureManager::~CStreamTextureManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3508
 * Address: 0x004792a0  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 3508
 * Status: analysis listing
 */

004792a0 <_ZN21CStreamTextureManagerD1Ev>:
  4792a0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4792a4:	e59030c8 	ldr	r3, [r0, #200]
  4792a8:	e59050c4 	ldr	r5, [r0, #196]
  4792ac:	e1a07000 	mov	r7, r0
  4792b0:	e1530005 	cmp	r3, r5
  4792b4:	0a000008 	beq	4792dc <_ZN21CStreamTextureManagerD1Ev+0x3c>
  4792b8:	e4954004 	ldr	r4, [r5], #4
  4792bc:	e2540000 	subs	r0, r4, #0	; 0x0
  4792c0:	0afffffa 	beq	4792b0 <_ZN21CStreamTextureManagerD1Ev+0x10>
  4792c4:	ebfff718 	bl	476f2c <_ZN14CStreamTextureD1Ev>
  4792c8:	e1a00004 	mov	r0, r4
  4792cc:	ebfc4ce4 	bl	38c664 <_ZdlPv>
  4792d0:	e59730c8 	ldr	r3, [r7, #200]
  4792d4:	e1530005 	cmp	r3, r5
  4792d8:	1afffff6 	bne	4792b8 <_ZN21CStreamTextureManagerD1Ev+0x18>
  4792dc:	e59700c4 	ldr	r0, [r7, #196]
  4792e0:	e3500000 	cmp	r0, #0	; 0x0
  4792e4:	e58700c8 	str	r0, [r7, #200]
  4792e8:	0a000001 	beq	4792f4 <_ZN21CStreamTextureManagerD1Ev+0x54>
  4792ec:	e3a01000 	mov	r1, #0	; 0x0
  4792f0:	ebfc4c22 	bl	38c380 <_Z10CustomFreePvi>
  4792f4:	e2870094 	add	r0, r7, #148	; 0x94
  4792f8:	e287808c 	add	r8, r7, #140	; 0x8c
  4792fc:	eb1207ca 	bl	8fb22c <_ZN3glf5MutexD1Ev>
  479300:	e597408c 	ldr	r4, [r7, #140]
  479304:	e1540008 	cmp	r4, r8
  479308:	1a00000e 	bne	479348 <_ZN21CStreamTextureManagerD1Ev+0xa8>
  47930c:	ea000017 	b	479370 <_ZN21CStreamTextureManagerD1Ev+0xd0>
  479310:	e3a01001 	mov	r1, #1	; 0x1
  479314:	e1a00005 	mov	r0, r5
  479318:	ebfc3656 	bl	386c78 <__aeabi_uwrite8+0x648>
  47931c:	e3500000 	cmp	r0, #0	; 0x0
  479320:	1a000003 	bne	479334 <_ZN21CStreamTextureManagerD1Ev+0x94>
  479324:	e1a00005 	mov	r0, r5
  479328:	eb0b4825 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  47932c:	e1a00005 	mov	r0, r5
  479330:	ebfc4ccb 	bl	38c664 <_ZdlPv>
  479334:	e1a00004 	mov	r0, r4
  479338:	e1a04006 	mov	r4, r6
  47933c:	ebfc4cc8 	bl	38c664 <_ZdlPv>
  479340:	e1560008 	cmp	r6, r8
  479344:	0a000009 	beq	479370 <_ZN21CStreamTextureManagerD1Ev+0xd0>
  479348:	e5945008 	ldr	r5, [r4, #8]
  47934c:	e5946000 	ldr	r6, [r4]
  479350:	e3550000 	cmp	r5, #0	; 0x0
  479354:	0afffff6 	beq	479334 <_ZN21CStreamTextureManagerD1Ev+0x94>
  479358:	e5953000 	ldr	r3, [r5]
  47935c:	e3530002 	cmp	r3, #2	; 0x2
  479360:	1affffea 	bne	479310 <_ZN21CStreamTextureManagerD1Ev+0x70>
  479364:	e1a00005 	mov	r0, r5
  479368:	eb0b4ea0 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  47936c:	eaffffe7 	b	479310 <_ZN21CStreamTextureManagerD1Ev+0x70>
  479370:	e5970084 	ldr	r0, [r7, #132]
  479374:	e2875084 	add	r5, r7, #132	; 0x84
  479378:	e1500005 	cmp	r0, r5
  47937c:	0a000004 	beq	479394 <_ZN21CStreamTextureManagerD1Ev+0xf4>
  479380:	e5904000 	ldr	r4, [r0]
  479384:	ebfc4cb6 	bl	38c664 <_ZdlPv>
  479388:	e1540005 	cmp	r4, r5
  47938c:	e1a00004 	mov	r0, r4
  479390:	1afffffa 	bne	479380 <_ZN21CStreamTextureManagerD1Ev+0xe0>
  479394:	e2870054 	add	r0, r7, #84	; 0x54
  479398:	e287504c 	add	r5, r7, #76	; 0x4c
  47939c:	eb1207a2 	bl	8fb22c <_ZN3glf5MutexD1Ev>
  4793a0:	e597004c 	ldr	r0, [r7, #76]
  4793a4:	e1500005 	cmp	r0, r5
  4793a8:	0a000004 	beq	4793c0 <_ZN21CStreamTextureManagerD1Ev+0x120>
  4793ac:	e5904000 	ldr	r4, [r0]
  4793b0:	ebfc4cab 	bl	38c664 <_ZdlPv>
  4793b4:	e1540005 	cmp	r4, r5
  4793b8:	e1a00004 	mov	r0, r4
  4793bc:	1afffffa 	bne	4793ac <_ZN21CStreamTextureManagerD1Ev+0x10c>
  4793c0:	e5970044 	ldr	r0, [r7, #68]
  4793c4:	e2875044 	add	r5, r7, #68	; 0x44
  4793c8:	e1500005 	cmp	r0, r5
  4793cc:	0a000004 	beq	4793e4 <_ZN21CStreamTextureManagerD1Ev+0x144>
  4793d0:	e5904000 	ldr	r4, [r0]
  4793d4:	ebfc4ca2 	bl	38c664 <_ZdlPv>
  4793d8:	e1540005 	cmp	r4, r5
  4793dc:	e1a00004 	mov	r0, r4
  4793e0:	1afffffa 	bne	4793d0 <_ZN21CStreamTextureManagerD1Ev+0x130>
  4793e4:	e597003c 	ldr	r0, [r7, #60]
  4793e8:	e287503c 	add	r5, r7, #60	; 0x3c
  4793ec:	e1500005 	cmp	r0, r5
  4793f0:	0a000004 	beq	479408 <_ZN21CStreamTextureManagerD1Ev+0x168>
  4793f4:	e5904000 	ldr	r4, [r0]
  4793f8:	ebfc4c99 	bl	38c664 <_ZdlPv>
  4793fc:	e1540005 	cmp	r4, r5
  479400:	e1a00004 	mov	r0, r4
  479404:	1afffffa 	bne	4793f4 <_ZN21CStreamTextureManagerD1Ev+0x154>
  479408:	e287000c 	add	r0, r7, #12	; 0xc
  47940c:	eb120786 	bl	8fb22c <_ZN3glf5MutexD1Ev>
  479410:	e1a00007 	mov	r0, r7
  479414:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

/* _ZN16GameDataFilesMgr4initEv
 * GameDataFilesMgr::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18265
 * Address: 0x0038a2b4  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:GameDataFilesMgr; source candidate from embedded path
 * Source file candidate: GameDataFilesMgr.cpp
 * Section: .text
 * Alias symbol indices: 18265
 * Status: analysis listing
 */

0038a2b4 <_ZN16GameDataFilesMgr4initEv>:
  38a2b4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38a2b8:	e5d07005 	ldrb	r7, [r0, #5]
  38a2bc:	e1a05000 	mov	r5, r0
  38a2c0:	e3570000 	cmp	r7, #0	; 0x0
  38a2c4:	1a000028 	bne	38a36c <_ZN16GameDataFilesMgr4initEv+0xb8>
  38a2c8:	e5c07014 	strb	r7, [r0, #20]
  38a2cc:	e3a0a001 	mov	sl, #1	; 0x1
  38a2d0:	e5904008 	ldr	r4, [r0, #8]
  38a2d4:	e5c0a005 	strb	sl, [r0, #5]
  38a2d8:	e1a00005 	mov	r0, r5
  38a2dc:	e595300c 	ldr	r3, [r5, #12]
  38a2e0:	e59f80a8 	ldr	r8, [pc, #168]	; 38a390 <_ZN16GameDataFilesMgr4initEv+0xdc>
  38a2e4:	e1530004 	cmp	r3, r4
  38a2e8:	e08f8008 	add	r8, pc, r8
  38a2ec:	0a00001e 	beq	38a36c <_ZN16GameDataFilesMgr4initEv+0xb8>
  38a2f0:	e5946008 	ldr	r6, [r4, #8]
  38a2f4:	eb000034 	bl	38a3cc <_ZNK16GameDataFilesMgr12getFreeSpaceEv>
  38a2f8:	e3a02082 	mov	r2, #130	; 0x82
  38a2fc:	e3a03001 	mov	r3, #1	; 0x1
  38a300:	e1a06506 	lsl	r6, r6, #10
  38a304:	e1570001 	cmp	r7, r1
  38a308:	e1a0c000 	mov	ip, r0
  38a30c:	e1a01008 	mov	r1, r8
  38a310:	e3a00018 	mov	r0, #24	; 0x18
  38a314:	0a000016 	beq	38a374 <_ZN16GameDataFilesMgr4initEv+0xc0>
  38a318:	e594c00c 	ldr	ip, [r4, #12]
  38a31c:	e35c0002 	cmp	ip, #2	; 0x2
  38a320:	0a00000c 	beq	38a358 <_ZN16GameDataFilesMgr4initEv+0xa4>
  38a324:	eb0007e0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38a328:	e1a09000 	mov	r9, r0
  38a32c:	eb0008db 	bl	38c6a0 <_ZN16MemoryMappedFileC1Ev>
  38a330:	e3590000 	cmp	r9, #0	; 0x0
  38a334:	e1a00009 	mov	r0, r9
  38a338:	e1a02006 	mov	r2, r6
  38a33c:	e5849010 	str	r9, [r4, #16]
  38a340:	0a000010 	beq	38a388 <_ZN16GameDataFilesMgr4initEv+0xd4>
  38a344:	e5941004 	ldr	r1, [r4, #4]
  38a348:	e594300c 	ldr	r3, [r4, #12]
  38a34c:	eb000914 	bl	38c7a4 <_ZN16MemoryMappedFile12createAndMapEPKcjNS_12CreationModeE>
  38a350:	e3500000 	cmp	r0, #0	; 0x0
  38a354:	0a00000b 	beq	38a388 <_ZN16GameDataFilesMgr4initEv+0xd4>
  38a358:	e2844014 	add	r4, r4, #20	; 0x14
  38a35c:	e595300c 	ldr	r3, [r5, #12]
  38a360:	e1a00005 	mov	r0, r5
  38a364:	e1530004 	cmp	r3, r4
  38a368:	1affffe0 	bne	38a2f0 <_ZN16GameDataFilesMgr4initEv+0x3c>
  38a36c:	e3a00001 	mov	r0, #1	; 0x1
  38a370:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38a374:	e156000c 	cmp	r6, ip
  38a378:	85c5a014 	strbhi	sl, [r5, #20]
  38a37c:	9affffe5 	bls	38a318 <_ZN16GameDataFilesMgr4initEv+0x64>
  38a380:	e2844014 	add	r4, r4, #20	; 0x14
  38a384:	eafffff4 	b	38a35c <_ZN16GameDataFilesMgr4initEv+0xa8>
  38a388:	e3a00000 	mov	r0, #0	; 0x0
  38a38c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38a390:	0099fa40 	.word	0x0099fa40

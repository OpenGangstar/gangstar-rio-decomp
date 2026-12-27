/* _ZN3NPC13grabSceneNodeEiPPPvb
 * NPC::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31171
 * Address: 0x004a7240  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31171
 * Status: analysis listing
 */

004a7240 <_ZN3NPC13grabSceneNodeEiPPPvb>:
  4a7240:	e92d4070 	push	{r4, r5, r6, lr}
  4a7244:	e24dd008 	sub	sp, sp, #8	; 0x8
  4a7248:	e3a0100b 	mov	r1, #11	; 0xb
  4a724c:	e28d2004 	add	r2, sp, #4	; 0x4
  4a7250:	e1a04000 	mov	r4, r0
  4a7254:	ebfc9506 	bl	3cc674 <_ZN11LevelObject13grabSceneNodeEiPPPvb>
  4a7258:	e59d3004 	ldr	r3, [sp, #4]
  4a725c:	e59f10c8 	ldr	r1, [pc, #200]	; 4a732c <_ZN3NPC13grabSceneNodeEiPPPvb+0xec>
  4a7260:	e5932000 	ldr	r2, [r3]
  4a7264:	e5842430 	str	r2, [r4, #1072]
  4a7268:	e5932004 	ldr	r2, [r3, #4]
  4a726c:	e5842434 	str	r2, [r4, #1076]
  4a7270:	e5932008 	ldr	r2, [r3, #8]
  4a7274:	e5842438 	str	r2, [r4, #1080]
  4a7278:	e593200c 	ldr	r2, [r3, #12]
  4a727c:	e584243c 	str	r2, [r4, #1084]
  4a7280:	e5932010 	ldr	r2, [r3, #16]
  4a7284:	e5842440 	str	r2, [r4, #1088]
  4a7288:	e5932014 	ldr	r2, [r3, #20]
  4a728c:	e5842444 	str	r2, [r4, #1092]
  4a7290:	e5932018 	ldr	r2, [r3, #24]
  4a7294:	e5842448 	str	r2, [r4, #1096]
  4a7298:	e593201c 	ldr	r2, [r3, #28]
  4a729c:	e1a06000 	mov	r6, r0
  4a72a0:	e79f0001 	ldr	r0, [pc, r1]
  4a72a4:	e584244c 	str	r2, [r4, #1100]
  4a72a8:	e5932020 	ldr	r2, [r3, #32]
  4a72ac:	e5842450 	str	r2, [r4, #1104]
  4a72b0:	e5932024 	ldr	r2, [r3, #36]
  4a72b4:	e5842a5c 	str	r2, [r4, #2652]
  4a72b8:	e5933028 	ldr	r3, [r3, #40]
  4a72bc:	e5843a60 	str	r3, [r4, #2656]
  4a72c0:	ebfd1bcc 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4a72c4:	e5943438 	ldr	r3, [r4, #1080]
  4a72c8:	e3530000 	cmp	r3, #0	; 0x0
  4a72cc:	e5902000 	ldr	r2, [r0]
  4a72d0:	e1a05000 	mov	r5, r0
  4a72d4:	e5924070 	ldr	r4, [r2, #112]
  4a72d8:	e58d3000 	str	r3, [sp]
  4a72dc:	0a000005 	beq	4a72f8 <_ZN3NPC13grabSceneNodeEiPPPvb+0xb8>
  4a72e0:	e5932000 	ldr	r2, [r3]
  4a72e4:	e3a01001 	mov	r1, #1	; 0x1
  4a72e8:	e512000c 	ldr	r0, [r2, #-12]
  4a72ec:	e2800004 	add	r0, r0, #4	; 0x4
  4a72f0:	e0830000 	add	r0, r3, r0
  4a72f4:	ebfb7e51 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a72f8:	e1a00005 	mov	r0, r5
  4a72fc:	e1a0100d 	mov	r1, sp
  4a7300:	e12fff34 	blx	r4
  4a7304:	e59d3000 	ldr	r3, [sp]
  4a7308:	e3530000 	cmp	r3, #0	; 0x0
  4a730c:	0a000003 	beq	4a7320 <_ZN3NPC13grabSceneNodeEiPPPvb+0xe0>
  4a7310:	e5932000 	ldr	r2, [r3]
  4a7314:	e512000c 	ldr	r0, [r2, #-12]
  4a7318:	e0830000 	add	r0, r3, r0
  4a731c:	ebfb88ae 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a7320:	e1a00006 	mov	r0, r6
  4a7324:	e28dd008 	add	sp, sp, #8	; 0x8
  4a7328:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a732c:	009e07b8 	.word	0x009e07b8

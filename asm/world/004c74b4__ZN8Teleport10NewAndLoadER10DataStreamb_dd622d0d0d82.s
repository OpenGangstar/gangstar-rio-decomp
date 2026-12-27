/* _ZN8Teleport10NewAndLoadER10DataStreamb
 * Teleport::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22297
 * Address: 0x004c74b4  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22297
 * Status: analysis listing
 */

004c74b4 <_ZN8Teleport10NewAndLoadER10DataStreamb>:
  4c74b4:	e59f20c4 	ldr	r2, [pc, #196]	; 4c7580 <_ZN8Teleport10NewAndLoadER10DataStreamb+0xcc>
  4c74b8:	e59f30c4 	ldr	r3, [pc, #196]	; 4c7584 <_ZN8Teleport10NewAndLoadER10DataStreamb+0xd0>
  4c74bc:	e08f2002 	add	r2, pc, r2
  4c74c0:	e92d4070 	push	{r4, r5, r6, lr}
  4c74c4:	e24dd080 	sub	sp, sp, #128	; 0x80
  4c74c8:	e1a04000 	mov	r4, r0
  4c74cc:	e28d5004 	add	r5, sp, #4	; 0x4
  4c74d0:	e7923003 	ldr	r3, [r2, r3]
  4c74d4:	e1a06001 	mov	r6, r1
  4c74d8:	e1a00005 	mov	r0, r5
  4c74dc:	e1a01004 	mov	r1, r4
  4c74e0:	e283300c 	add	r3, r3, #12	; 0xc
  4c74e4:	e3a02000 	mov	r2, #0	; 0x0
  4c74e8:	e58d3038 	str	r3, [sp, #56]
  4c74ec:	e58d2018 	str	r2, [sp, #24]
  4c74f0:	e58d3008 	str	r3, [sp, #8]
  4c74f4:	e58d2010 	str	r2, [sp, #16]
  4c74f8:	e58d2014 	str	r2, [sp, #20]
  4c74fc:	e58d302c 	str	r3, [sp, #44]
  4c7500:	e58d3034 	str	r3, [sp, #52]
  4c7504:	ebfd618c 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4c7508:	e1a00004 	mov	r0, r4
  4c750c:	eb01b7b5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c7510:	e58d0068 	str	r0, [sp, #104]
  4c7514:	e1a00004 	mov	r0, r4
  4c7518:	eb01b7b2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c751c:	e58d006c 	str	r0, [sp, #108]
  4c7520:	e1a00004 	mov	r0, r4
  4c7524:	eb01b78a 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4c7528:	e5cd0070 	strb	r0, [sp, #112]
  4c752c:	e1a00004 	mov	r0, r4
  4c7530:	eb01b787 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4c7534:	e5cd0071 	strb	r0, [sp, #113]
  4c7538:	e1a00004 	mov	r0, r4
  4c753c:	eb01b7a9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c7540:	e58d0074 	str	r0, [sp, #116]
  4c7544:	e1a00004 	mov	r0, r4
  4c7548:	eb01b7a6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c754c:	e58d0078 	str	r0, [sp, #120]
  4c7550:	e1a00004 	mov	r0, r4
  4c7554:	eb01b77e 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4c7558:	e1a01006 	mov	r1, r6
  4c755c:	e5cd007c 	strb	r0, [sp, #124]
  4c7560:	e1a00005 	mov	r0, r5
  4c7564:	eb000007 	bl	4c7588 <_ZN8Teleport10NewAndLoadERKN7Structs18CheckpointTeleportEb>
  4c7568:	e1a04000 	mov	r4, r0
  4c756c:	e1a00005 	mov	r0, r5
  4c7570:	ebff26bb 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4c7574:	e1a00004 	mov	r0, r4
  4c7578:	e28dd080 	add	sp, sp, #128	; 0x80
  4c757c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c7580:	009bdfe8 	.word	0x009bdfe8
  4c7584:	000041b8 	.word	0x000041b8

/* _ZN11SceneCamera10NewAndLoadER10DataStreamb
 * SceneCamera::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15135
 * Address: 0x00509260  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15135
 * Status: analysis listing
 */

00509260 <_ZN11SceneCamera10NewAndLoadER10DataStreamb>:
  509260:	e59f20c4 	ldr	r2, [pc, #196]	; 50932c <_ZN11SceneCamera10NewAndLoadER10DataStreamb+0xcc>
  509264:	e59f30c4 	ldr	r3, [pc, #196]	; 509330 <_ZN11SceneCamera10NewAndLoadER10DataStreamb+0xd0>
  509268:	e08f2002 	add	r2, pc, r2
  50926c:	e92d4070 	push	{r4, r5, r6, lr}
  509270:	e7923003 	ldr	r3, [r2, r3]
  509274:	e24dd080 	sub	sp, sp, #128	; 0x80
  509278:	e1a04000 	mov	r4, r0
  50927c:	e1a06001 	mov	r6, r1
  509280:	e1a0000d 	mov	r0, sp
  509284:	e1a01004 	mov	r1, r4
  509288:	e283300c 	add	r3, r3, #12	; 0xc
  50928c:	e3a02000 	mov	r2, #0	; 0x0
  509290:	e58d3034 	str	r3, [sp, #52]
  509294:	e58d2014 	str	r2, [sp, #20]
  509298:	e1a0500d 	mov	r5, sp
  50929c:	e58d3004 	str	r3, [sp, #4]
  5092a0:	e58d200c 	str	r2, [sp, #12]
  5092a4:	e58d2010 	str	r2, [sp, #16]
  5092a8:	e58d3028 	str	r3, [sp, #40]
  5092ac:	e58d3030 	str	r3, [sp, #48]
  5092b0:	ebfc5a21 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5092b4:	e1a00004 	mov	r0, r4
  5092b8:	eb00b025 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5092bc:	e5cd0064 	strb	r0, [sp, #100]
  5092c0:	e1a00004 	mov	r0, r4
  5092c4:	eb00b06b 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5092c8:	e58d0068 	str	r0, [sp, #104]
  5092cc:	e1a00004 	mov	r0, r4
  5092d0:	eb00b068 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5092d4:	e58d006c 	str	r0, [sp, #108]
  5092d8:	e1a00004 	mov	r0, r4
  5092dc:	eb00b065 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5092e0:	e58d0070 	str	r0, [sp, #112]
  5092e4:	e1a00004 	mov	r0, r4
  5092e8:	eb00b03e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5092ec:	e58d0074 	str	r0, [sp, #116]
  5092f0:	e1a00004 	mov	r0, r4
  5092f4:	eb00b03b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5092f8:	e58d0078 	str	r0, [sp, #120]
  5092fc:	e1a00004 	mov	r0, r4
  509300:	eb00b038 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  509304:	e1a01006 	mov	r1, r6
  509308:	e58d007c 	str	r0, [sp, #124]
  50930c:	e1a0000d 	mov	r0, sp
  509310:	eb000007 	bl	509334 <_ZN11SceneCamera10NewAndLoadERKN7Structs11SceneCameraEb>
  509314:	e1a04000 	mov	r4, r0
  509318:	e1a0000d 	mov	r0, sp
  50931c:	ebfe1f50 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  509320:	e1a00004 	mov	r0, r4
  509324:	e28dd080 	add	sp, sp, #128	; 0x80
  509328:	e8bd8070 	pop	{r4, r5, r6, pc}
  50932c:	0097c23c 	.word	0x0097c23c
  509330:	000041b8 	.word	0x000041b8

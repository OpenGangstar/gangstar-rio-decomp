/* _ZN6Script6updateEi
 * Script::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16265
 * Address: 0x00483234  Size: 0x194
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 16265
 * Status: analysis listing
 */

00483234 <_ZN6Script6updateEi>:
  483234:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  483238:	e1a04000 	mov	r4, r0
  48323c:	e1a06001 	mov	r6, r1
  483240:	ebfc3619 	bl	390aac <_ZN12EventManager11getInstanceEv>
  483244:	e1a05000 	mov	r5, r0
  483248:	ebfc3674 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  48324c:	e594301c 	ldr	r3, [r4, #28]
  483250:	e3530002 	cmp	r3, #2	; 0x2
  483254:	e1a07000 	mov	r7, r0
  483258:	0a000006 	beq	483278 <_ZN6Script6updateEi+0x44>
  48325c:	e5941008 	ldr	r1, [r4, #8]
  483260:	e5943004 	ldr	r3, [r4, #4]
  483264:	e1510003 	cmp	r1, r3
  483268:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  48326c:	e1a00004 	mov	r0, r4
  483270:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  483274:	ea000053 	b	4833c8 <_ZN6Script8finalizeEv>
  483278:	e9940006 	ldmib	r4, {r1, r2}
  48327c:	e1520001 	cmp	r2, r1
  483280:	01a03002 	moveq	r3, r2
  483284:	0a000003 	beq	483298 <_ZN6Script6updateEi+0x64>
  483288:	e3720001 	cmn	r2, #1	; 0x1
  48328c:	11a03002 	movne	r3, r2
  483290:	11a02001 	movne	r2, r1
  483294:	0a00000f 	beq	4832d8 <_ZN6Script6updateEi+0xa4>
  483298:	e1530002 	cmp	r3, r2
  48329c:	0a000009 	beq	4832c8 <_ZN6Script6updateEi+0x94>
  4832a0:	e594101c 	ldr	r1, [r4, #28]
  4832a4:	e3510002 	cmp	r1, #2	; 0x2
  4832a8:	0a000014 	beq	483300 <_ZN6Script6updateEi+0xcc>
  4832ac:	e3510003 	cmp	r1, #3	; 0x3
  4832b0:	0a00000e 	beq	4832f0 <_ZN6Script6updateEi+0xbc>
  4832b4:	e1a01003 	mov	r1, r3
  4832b8:	e1a03002 	mov	r3, r2
  4832bc:	e1510003 	cmp	r1, r3
  4832c0:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4832c4:	eaffffe8 	b	48326c <_ZN6Script6updateEi+0x38>
  4832c8:	e1a01003 	mov	r1, r3
  4832cc:	e1510003 	cmp	r1, r3
  4832d0:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4832d4:	eaffffe4 	b	48326c <_ZN6Script6updateEi+0x38>
  4832d8:	e1a00004 	mov	r0, r4
  4832dc:	ebffff02 	bl	482eec <_ZN6Script11nextCommandEv>
  4832e0:	e3500000 	cmp	r0, #0	; 0x0
  4832e4:	0a000030 	beq	4833ac <_ZN6Script6updateEi+0x178>
  4832e8:	e994000c 	ldmib	r4, {r2, r3}
  4832ec:	eaffffe9 	b	483298 <_ZN6Script6updateEi+0x64>
  4832f0:	ebfc364a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4832f4:	eb034d7f 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  4832f8:	e3500000 	cmp	r0, #0	; 0x0
  4832fc:	0affffd6 	beq	48325c <_ZN6Script6updateEi+0x28>
  483300:	e1a00007 	mov	r0, r7
  483304:	eb034d7b 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  483308:	e3500000 	cmp	r0, #0	; 0x0
  48330c:	0a000016 	beq	48336c <_ZN6Script6updateEi+0x138>
  483310:	e5d43028 	ldrb	r3, [r4, #40]
  483314:	e3530000 	cmp	r3, #0	; 0x0
  483318:	0a00001e 	beq	483398 <_ZN6Script6updateEi+0x164>
  48331c:	e5942008 	ldr	r2, [r4, #8]
  483320:	e5943014 	ldr	r3, [r4, #20]
  483324:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  483328:	e1a00003 	mov	r0, r3
  48332c:	e5933000 	ldr	r3, [r3]
  483330:	e1a0e00f 	mov	lr, pc
  483334:	e593f004 	ldr	pc, [r3, #4]
  483338:	e5942008 	ldr	r2, [r4, #8]
  48333c:	e5943014 	ldr	r3, [r4, #20]
  483340:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  483344:	e1a00003 	mov	r0, r3
  483348:	e5933000 	ldr	r3, [r3]
  48334c:	e1a0e00f 	mov	lr, pc
  483350:	e593f010 	ldr	pc, [r3, #16]
  483354:	e1a00004 	mov	r0, r4
  483358:	ebfffee3 	bl	482eec <_ZN6Script11nextCommandEv>
  48335c:	e1a00005 	mov	r0, r5
  483360:	eb05170e 	bl	5c8fa0 <_ZN12EventManager7refreshEv>
  483364:	e994000c 	ldmib	r4, {r2, r3}
  483368:	eaffffca 	b	483298 <_ZN6Script6updateEi+0x64>
  48336c:	e5942008 	ldr	r2, [r4, #8]
  483370:	e1a01006 	mov	r1, r6
  483374:	e5943014 	ldr	r3, [r4, #20]
  483378:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  48337c:	e1a00003 	mov	r0, r3
  483380:	e5933000 	ldr	r3, [r3]
  483384:	e1a0e00f 	mov	lr, pc
  483388:	e593f00c 	ldr	pc, [r3, #12]
  48338c:	e3500000 	cmp	r0, #0	; 0x0
  483390:	0affffb1 	beq	48325c <_ZN6Script6updateEi+0x28>
  483394:	eaffffe7 	b	483338 <_ZN6Script6updateEi+0x104>
  483398:	ebfc3620 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  48339c:	eb035f7d 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  4833a0:	e3500000 	cmp	r0, #0	; 0x0
  4833a4:	0affffac 	beq	48325c <_ZN6Script6updateEi+0x28>
  4833a8:	eaffffdb 	b	48331c <_ZN6Script6updateEi+0xe8>
  4833ac:	e59f0010 	ldr	r0, [pc, #16]	; 4833c4 <_ZN6Script6updateEi+0x190>
  4833b0:	e08f0000 	add	r0, pc, r0
  4833b4:	eb1206d3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4833b8:	e5941008 	ldr	r1, [r4, #8]
  4833bc:	e5943004 	ldr	r3, [r4, #4]
  4833c0:	eaffffa7 	b	483264 <_ZN6Script6updateEi+0x30>
  4833c4:	008b59bc 	.word	0x008b59bc

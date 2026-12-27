/* _ZN14ScriptCommands12ObjectMoveTo5setupEv
 * ScriptCommands::ObjectMoveTo::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7537
 * Address: 0x00609180  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7537
 * Status: analysis listing
 */

00609180 <_ZN14ScriptCommands12ObjectMoveTo5setupEv>:
  609180:	e59f3104 	ldr	r3, [pc, #260]	; 60928c <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x10c>
  609184:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  609188:	e79f3003 	ldr	r3, [pc, r3]
  60918c:	e24dd014 	sub	sp, sp, #20	; 0x14
  609190:	e1a05000 	mov	r5, r0
  609194:	e5d33000 	ldrb	r3, [r3]
  609198:	e3530000 	cmp	r3, #0	; 0x0
  60919c:	1a000035 	bne	609278 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xf8>
  6091a0:	e2851014 	add	r1, r5, #20	; 0x14
  6091a4:	e5950004 	ldr	r0, [r5, #4]
  6091a8:	ebf9e633 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6091ac:	e5953004 	ldr	r3, [r5, #4]
  6091b0:	e2851010 	add	r1, r5, #16	; 0x10
  6091b4:	e5830018 	str	r0, [r3, #24]
  6091b8:	e1a04000 	mov	r4, r0
  6091bc:	e5950004 	ldr	r0, [r5, #4]
  6091c0:	ebf9e62d 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6091c4:	e594304c 	ldr	r3, [r4, #76]
  6091c8:	e3a01000 	mov	r1, #0	; 0x0
  6091cc:	e1c361d8 	ldrd	r6, [r3, #24]
  6091d0:	e0073001 	and	r3, r7, r1
  6091d4:	e1a05000 	mov	r5, r0
  6091d8:	e3a00002 	mov	r0, #2	; 0x2
  6091dc:	e0062000 	and	r2, r6, r0
  6091e0:	e1921003 	orrs	r1, r2, r3
  6091e4:	1a000020 	bne	60926c <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xec>
  6091e8:	e5943000 	ldr	r3, [r4]
  6091ec:	e1a00004 	mov	r0, r4
  6091f0:	e1a01005 	mov	r1, r5
  6091f4:	e1a0e00f 	mov	lr, pc
  6091f8:	e593f088 	ldr	pc, [r3, #136]
  6091fc:	e594304c 	ldr	r3, [r4, #76]
  609200:	e3a01000 	mov	r1, #0	; 0x0
  609204:	e3a00002 	mov	r0, #2	; 0x2
  609208:	e1c361d8 	ldrd	r6, [r3, #24]
  60920c:	e0062000 	and	r2, r6, r0
  609210:	e0073001 	and	r3, r7, r1
  609214:	e1921003 	orrs	r1, r2, r3
  609218:	1a000001 	bne	609224 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xa4>
  60921c:	e28dd014 	add	sp, sp, #20	; 0x14
  609220:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  609224:	e1a00004 	mov	r0, r4
  609228:	ebfd86b5 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  60922c:	e3500000 	cmp	r0, #0	; 0x0
  609230:	0afffff9 	beq	60921c <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x9c>
  609234:	e5943b8c 	ldr	r3, [r4, #2956]
  609238:	e3530000 	cmp	r3, #0	; 0x0
  60923c:	0afffff6 	beq	60921c <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x9c>
  609240:	e28d6004 	add	r6, sp, #4	; 0x4
  609244:	e1a01005 	mov	r1, r5
  609248:	e1a00006 	mov	r0, r6
  60924c:	e5953000 	ldr	r3, [r5]
  609250:	e1a0e00f 	mov	lr, pc
  609254:	e593f06c 	ldr	pc, [r3, #108]
  609258:	e1a00004 	mov	r0, r4
  60925c:	e1a01006 	mov	r1, r6
  609260:	e3a02000 	mov	r2, #0	; 0x0
  609264:	ebfda876 	bl	573444 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb>
  609268:	eaffffeb 	b	60921c <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x9c>
  60926c:	e1a00004 	mov	r0, r4
  609270:	ebfd7517 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  609274:	eaffffdb 	b	6091e8 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x68>
  609278:	e5901014 	ldr	r1, [r0, #20]
  60927c:	e59f000c 	ldr	r0, [pc, #12]	; 609290 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x110>
  609280:	e08f0000 	add	r0, pc, r0
  609284:	eb0bef1f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  609288:	eaffffc4 	b	6091a0 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x20>
  60928c:	00880800 	.word	0x00880800
  609290:	0074b134 	.word	0x0074b134

/* _ZN16InGameTextLayout12setObjectiveEii
 * InGameTextLayout::setObjective(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10276
 * Address: 0x005bcff0  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10276
 * Status: analysis listing
 */

005bcff0 <_ZN16InGameTextLayout12setObjectiveEii>:
  5bcff0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bcff4:	e59f4124 	ldr	r4, [pc, #292]	; 5bd120 <_ZN16InGameTextLayout12setObjectiveEii+0x130>
  5bcff8:	e59f8124 	ldr	r8, [pc, #292]	; 5bd124 <_ZN16InGameTextLayout12setObjectiveEii+0x134>
  5bcffc:	e24dd054 	sub	sp, sp, #84	; 0x54
  5bd000:	e08f4004 	add	r4, pc, r4
  5bd004:	e3710001 	cmn	r1, #1	; 0x1
  5bd008:	e1a0a000 	mov	sl, r0
  5bd00c:	e7943008 	ldr	r3, [r4, r8]
  5bd010:	e5933000 	ldr	r3, [r3]
  5bd014:	e58d304c 	str	r3, [sp, #76]
  5bd018:	0a000033 	beq	5bd0ec <_ZN16InGameTextLayout12setObjectiveEii+0xfc>
  5bd01c:	e59f2104 	ldr	r2, [pc, #260]	; 5bd128 <_ZN16InGameTextLayout12setObjectiveEii+0x138>
  5bd020:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bd024:	e3403001 	movt	r3, #1	; 0x1
  5bd028:	e7942002 	ldr	r2, [r4, r2]
  5bd02c:	e5922000 	ldr	r2, [r2]
  5bd030:	e7920003 	ldr	r0, [r2, r3]
  5bd034:	ebfd9d43 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bd038:	e1a01000 	mov	r1, r0
  5bd03c:	e28d2024 	add	r2, sp, #36	; 0x24
  5bd040:	e28d0020 	add	r0, sp, #32	; 0x20
  5bd044:	ebf8dfff 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bd048:	e1a0000d 	mov	r0, sp
  5bd04c:	e59d1020 	ldr	r1, [sp, #32]
  5bd050:	e3a06000 	mov	r6, #0	; 0x0
  5bd054:	e5cd6000 	strb	r6, [sp]
  5bd058:	e28d7028 	add	r7, sp, #40	; 0x28
  5bd05c:	e5cd6001 	strb	r6, [sp, #1]
  5bd060:	eb117091 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bd064:	eeb07b00 	fconstd	d7, #0
  5bd068:	e59a1004 	ldr	r1, [sl, #4]
  5bd06c:	e1a00007 	mov	r0, r7
  5bd070:	e3a0a002 	mov	sl, #2	; 0x2
  5bd074:	e5cd600d 	strb	r6, [sp, #13]
  5bd078:	e5cda00c 	strb	sl, [sp, #12]
  5bd07c:	ed8d7b04 	vstr	d7, [sp, #16]
  5bd080:	ed8d7b06 	vstr	d7, [sp, #24]
  5bd084:	eb1184df 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bd088:	e59f109c 	ldr	r1, [pc, #156]	; 5bd12c <_ZN16InGameTextLayout12setObjectiveEii+0x13c>
  5bd08c:	e1a0300a 	mov	r3, sl
  5bd090:	e1a0200d 	mov	r2, sp
  5bd094:	e1a00007 	mov	r0, r7
  5bd098:	e08f1001 	add	r1, pc, r1
  5bd09c:	eb0f76a2 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bd0a0:	e1a00007 	mov	r0, r7
  5bd0a4:	eb0f724f 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bd0a8:	e28d000c 	add	r0, sp, #12	; 0xc
  5bd0ac:	eb116e05 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd0b0:	e1a0000d 	mov	r0, sp
  5bd0b4:	eb116e03 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd0b8:	e59f3070 	ldr	r3, [pc, #112]	; 5bd130 <_ZN16InGameTextLayout12setObjectiveEii+0x140>
  5bd0bc:	e59d5020 	ldr	r5, [sp, #32]
  5bd0c0:	e7943003 	ldr	r3, [r4, r3]
  5bd0c4:	e245500c 	sub	r5, r5, #12	; 0xc
  5bd0c8:	e1550003 	cmp	r5, r3
  5bd0cc:	1a00000a 	bne	5bd0fc <_ZN16InGameTextLayout12setObjectiveEii+0x10c>
  5bd0d0:	e7943008 	ldr	r3, [r4, r8]
  5bd0d4:	e59d204c 	ldr	r2, [sp, #76]
  5bd0d8:	e5933000 	ldr	r3, [r3]
  5bd0dc:	e1520003 	cmp	r2, r3
  5bd0e0:	1a000004 	bne	5bd0f8 <_ZN16InGameTextLayout12setObjectiveEii+0x108>
  5bd0e4:	e28dd054 	add	sp, sp, #84	; 0x54
  5bd0e8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bd0ec:	e59f1040 	ldr	r1, [pc, #64]	; 5bd134 <_ZN16InGameTextLayout12setObjectiveEii+0x144>
  5bd0f0:	e08f1001 	add	r1, pc, r1
  5bd0f4:	eaffffd0 	b	5bd03c <_ZN16InGameTextLayout12setObjectiveEii+0x4c>
  5bd0f8:	ebf6ce4b 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bd0fc:	e2850008 	add	r0, r5, #8	; 0x8
  5bd100:	e3e01000 	mvn	r1, #0	; 0x0
  5bd104:	eb1b1b75 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bd108:	e1500006 	cmp	r0, r6
  5bd10c:	caffffef 	bgt	5bd0d0 <_ZN16InGameTextLayout12setObjectiveEii+0xe0>
  5bd110:	e1a00005 	mov	r0, r5
  5bd114:	e1a01006 	mov	r1, r6
  5bd118:	ebf73c98 	bl	38c380 <_Z10CustomFreePvi>
  5bd11c:	eaffffeb 	b	5bd0d0 <_ZN16InGameTextLayout12setObjectiveEii+0xe0>
  5bd120:	008c84a4 	.word	0x008c84a4
  5bd124:	00004038 	.word	0x00004038
  5bd128:	000047e0 	.word	0x000047e0
  5bd12c:	007948b0 	.word	0x007948b0
  5bd130:	000041b8 	.word	0x000041b8
  5bd134:	007b73f4 	.word	0x007b73f4

/* _ZN16InGameTextLayout15setMissionTitleEi
 * InGameTextLayout::setMissionTitle(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13557
 * Address: 0x005bd138  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13557
 * Status: analysis listing
 */

005bd138 <_ZN16InGameTextLayout15setMissionTitleEi>:
  5bd138:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bd13c:	e59f4124 	ldr	r4, [pc, #292]	; 5bd268 <_ZN16InGameTextLayout15setMissionTitleEi+0x130>
  5bd140:	e59f8124 	ldr	r8, [pc, #292]	; 5bd26c <_ZN16InGameTextLayout15setMissionTitleEi+0x134>
  5bd144:	e24dd054 	sub	sp, sp, #84	; 0x54
  5bd148:	e08f4004 	add	r4, pc, r4
  5bd14c:	e3710001 	cmn	r1, #1	; 0x1
  5bd150:	e1a0a000 	mov	sl, r0
  5bd154:	e7943008 	ldr	r3, [r4, r8]
  5bd158:	e5933000 	ldr	r3, [r3]
  5bd15c:	e58d304c 	str	r3, [sp, #76]
  5bd160:	0a000033 	beq	5bd234 <_ZN16InGameTextLayout15setMissionTitleEi+0xfc>
  5bd164:	e59f2104 	ldr	r2, [pc, #260]	; 5bd270 <_ZN16InGameTextLayout15setMissionTitleEi+0x138>
  5bd168:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bd16c:	e3403001 	movt	r3, #1	; 0x1
  5bd170:	e7942002 	ldr	r2, [r4, r2]
  5bd174:	e5922000 	ldr	r2, [r2]
  5bd178:	e7920003 	ldr	r0, [r2, r3]
  5bd17c:	ebfd9cf1 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bd180:	e1a01000 	mov	r1, r0
  5bd184:	e28d2024 	add	r2, sp, #36	; 0x24
  5bd188:	e28d0020 	add	r0, sp, #32	; 0x20
  5bd18c:	ebf8dfad 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bd190:	e1a0000d 	mov	r0, sp
  5bd194:	e59d1020 	ldr	r1, [sp, #32]
  5bd198:	e3a06000 	mov	r6, #0	; 0x0
  5bd19c:	e5cd6000 	strb	r6, [sp]
  5bd1a0:	e28d7028 	add	r7, sp, #40	; 0x28
  5bd1a4:	e5cd6001 	strb	r6, [sp, #1]
  5bd1a8:	eb11703f 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bd1ac:	eeb07b08 	fconstd	d7, #8
  5bd1b0:	e59a1004 	ldr	r1, [sl, #4]
  5bd1b4:	e1a00007 	mov	r0, r7
  5bd1b8:	e3a0a002 	mov	sl, #2	; 0x2
  5bd1bc:	e5cd600d 	strb	r6, [sp, #13]
  5bd1c0:	e5cda00c 	strb	sl, [sp, #12]
  5bd1c4:	ed8d7b04 	vstr	d7, [sp, #16]
  5bd1c8:	ed8d7b06 	vstr	d7, [sp, #24]
  5bd1cc:	eb11848d 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bd1d0:	e59f109c 	ldr	r1, [pc, #156]	; 5bd274 <_ZN16InGameTextLayout15setMissionTitleEi+0x13c>
  5bd1d4:	e1a0300a 	mov	r3, sl
  5bd1d8:	e1a0200d 	mov	r2, sp
  5bd1dc:	e1a00007 	mov	r0, r7
  5bd1e0:	e08f1001 	add	r1, pc, r1
  5bd1e4:	eb0f7650 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bd1e8:	e1a00007 	mov	r0, r7
  5bd1ec:	eb0f71fd 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bd1f0:	e28d000c 	add	r0, sp, #12	; 0xc
  5bd1f4:	eb116db3 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd1f8:	e1a0000d 	mov	r0, sp
  5bd1fc:	eb116db1 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd200:	e59f3070 	ldr	r3, [pc, #112]	; 5bd278 <_ZN16InGameTextLayout15setMissionTitleEi+0x140>
  5bd204:	e59d5020 	ldr	r5, [sp, #32]
  5bd208:	e7943003 	ldr	r3, [r4, r3]
  5bd20c:	e245500c 	sub	r5, r5, #12	; 0xc
  5bd210:	e1550003 	cmp	r5, r3
  5bd214:	1a00000a 	bne	5bd244 <_ZN16InGameTextLayout15setMissionTitleEi+0x10c>
  5bd218:	e7943008 	ldr	r3, [r4, r8]
  5bd21c:	e59d204c 	ldr	r2, [sp, #76]
  5bd220:	e5933000 	ldr	r3, [r3]
  5bd224:	e1520003 	cmp	r2, r3
  5bd228:	1a000004 	bne	5bd240 <_ZN16InGameTextLayout15setMissionTitleEi+0x108>
  5bd22c:	e28dd054 	add	sp, sp, #84	; 0x54
  5bd230:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bd234:	e59f1040 	ldr	r1, [pc, #64]	; 5bd27c <_ZN16InGameTextLayout15setMissionTitleEi+0x144>
  5bd238:	e08f1001 	add	r1, pc, r1
  5bd23c:	eaffffd0 	b	5bd184 <_ZN16InGameTextLayout15setMissionTitleEi+0x4c>
  5bd240:	ebf6cdf9 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bd244:	e2850008 	add	r0, r5, #8	; 0x8
  5bd248:	e3e01000 	mvn	r1, #0	; 0x0
  5bd24c:	eb1b1b23 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bd250:	e1500006 	cmp	r0, r6
  5bd254:	caffffef 	bgt	5bd218 <_ZN16InGameTextLayout15setMissionTitleEi+0xe0>
  5bd258:	e1a00005 	mov	r0, r5
  5bd25c:	e1a01006 	mov	r1, r6
  5bd260:	ebf73c46 	bl	38c380 <_Z10CustomFreePvi>
  5bd264:	eaffffeb 	b	5bd218 <_ZN16InGameTextLayout15setMissionTitleEi+0xe0>
  5bd268:	008c835c 	.word	0x008c835c
  5bd26c:	00004038 	.word	0x00004038
  5bd270:	000047e0 	.word	0x000047e0
  5bd274:	00794768 	.word	0x00794768
  5bd278:	000041b8 	.word	0x000041b8
  5bd27c:	007b72ac 	.word	0x007b72ac

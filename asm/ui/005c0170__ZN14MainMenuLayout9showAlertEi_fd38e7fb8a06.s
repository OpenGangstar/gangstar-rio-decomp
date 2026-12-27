/* _ZN14MainMenuLayout9showAlertEi
 * MainMenuLayout::showAlert(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36285
 * Address: 0x005c0170  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36285
 * Status: analysis listing
 */

005c0170 <_ZN14MainMenuLayout9showAlertEi>:
  5c0170:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5c0174:	e59f411c 	ldr	r4, [pc, #284]	; 5c0298 <_ZN14MainMenuLayout9showAlertEi+0x128>
  5c0178:	e59f711c 	ldr	r7, [pc, #284]	; 5c029c <_ZN14MainMenuLayout9showAlertEi+0x12c>
  5c017c:	e1a09000 	mov	r9, r0
  5c0180:	e59f2118 	ldr	r2, [pc, #280]	; 5c02a0 <_ZN14MainMenuLayout9showAlertEi+0x130>
  5c0184:	e08f4004 	add	r4, pc, r4
  5c0188:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5c018c:	e24dd058 	sub	sp, sp, #88	; 0x58
  5c0190:	e7940007 	ldr	r0, [r4, r7]
  5c0194:	e3403001 	movt	r3, #1	; 0x1
  5c0198:	e7942002 	ldr	r2, [r4, r2]
  5c019c:	e3a08000 	mov	r8, #0	; 0x0
  5c01a0:	e28d6030 	add	r6, sp, #48	; 0x30
  5c01a4:	e3a0a002 	mov	sl, #2	; 0x2
  5c01a8:	e5900000 	ldr	r0, [r0]
  5c01ac:	e5922000 	ldr	r2, [r2]
  5c01b0:	e58d0054 	str	r0, [sp, #84]
  5c01b4:	e7920003 	ldr	r0, [r2, r3]
  5c01b8:	ebfd90e2 	bl	524548 <_ZNK13StringManager9getStringEi>
  5c01bc:	e28d202c 	add	r2, sp, #44	; 0x2c
  5c01c0:	e1a01000 	mov	r1, r0
  5c01c4:	e28d0024 	add	r0, sp, #36	; 0x24
  5c01c8:	eb1ab9d3 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c01cc:	e1a0000d 	mov	r0, sp
  5c01d0:	e59d1024 	ldr	r1, [sp, #36]
  5c01d4:	e5cd8000 	strb	r8, [sp]
  5c01d8:	e5cd8001 	strb	r8, [sp, #1]
  5c01dc:	eb116432 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5c01e0:	ed9f7b2a 	vldr	d7, [pc, #168]	; 5c0290 <_ZN14MainMenuLayout9showAlertEi+0x120>
  5c01e4:	e1a00006 	mov	r0, r6
  5c01e8:	e5991004 	ldr	r1, [r9, #4]
  5c01ec:	e5cd800d 	strb	r8, [sp, #13]
  5c01f0:	ed8d7b04 	vstr	d7, [sp, #16]
  5c01f4:	ed8d7b06 	vstr	d7, [sp, #24]
  5c01f8:	e5cda00c 	strb	sl, [sp, #12]
  5c01fc:	eb117881 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c0200:	e59f109c 	ldr	r1, [pc, #156]	; 5c02a4 <_ZN14MainMenuLayout9showAlertEi+0x134>
  5c0204:	e1a0300a 	mov	r3, sl
  5c0208:	e1a0200d 	mov	r2, sp
  5c020c:	e1a00006 	mov	r0, r6
  5c0210:	e08f1001 	add	r1, pc, r1
  5c0214:	eb0f6a44 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c0218:	e1a00006 	mov	r0, r6
  5c021c:	eb0f65f1 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c0220:	e28d000c 	add	r0, sp, #12	; 0xc
  5c0224:	eb1161a7 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c0228:	e1a0000d 	mov	r0, sp
  5c022c:	eb1161a5 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c0230:	e59f3070 	ldr	r3, [pc, #112]	; 5c02a8 <_ZN14MainMenuLayout9showAlertEi+0x138>
  5c0234:	e59d5024 	ldr	r5, [sp, #36]
  5c0238:	e7943003 	ldr	r3, [r4, r3]
  5c023c:	e245500c 	sub	r5, r5, #12	; 0xc
  5c0240:	e1550003 	cmp	r5, r3
  5c0244:	1a000006 	bne	5c0264 <_ZN14MainMenuLayout9showAlertEi+0xf4>
  5c0248:	e7943007 	ldr	r3, [r4, r7]
  5c024c:	e59d2054 	ldr	r2, [sp, #84]
  5c0250:	e5933000 	ldr	r3, [r3]
  5c0254:	e1520003 	cmp	r2, r3
  5c0258:	1a00000a 	bne	5c0288 <_ZN14MainMenuLayout9showAlertEi+0x118>
  5c025c:	e28dd058 	add	sp, sp, #88	; 0x58
  5c0260:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5c0264:	e2850008 	add	r0, r5, #8	; 0x8
  5c0268:	e3e01000 	mvn	r1, #0	; 0x0
  5c026c:	eb1b0f1b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c0270:	e1500008 	cmp	r0, r8
  5c0274:	cafffff3 	bgt	5c0248 <_ZN14MainMenuLayout9showAlertEi+0xd8>
  5c0278:	e1a00005 	mov	r0, r5
  5c027c:	e28d1028 	add	r1, sp, #40	; 0x28
  5c0280:	eb1ab73b 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5c0284:	eaffffef 	b	5c0248 <_ZN14MainMenuLayout9showAlertEi+0xd8>
  5c0288:	ebf6c1e7 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c028c:	e320f000 	nop	{0}
  5c0290:	00000000 	.word	0x00000000
  5c0294:	00000000 	.word	0x00000000
  5c0298:	008c5320 	.word	0x008c5320
  5c029c:	00004038 	.word	0x00004038
  5c02a0:	000047e0 	.word	0x000047e0
  5c02a4:	0079195c 	.word	0x0079195c
  5c02a8:	00004b4c 	.word	0x00004b4c

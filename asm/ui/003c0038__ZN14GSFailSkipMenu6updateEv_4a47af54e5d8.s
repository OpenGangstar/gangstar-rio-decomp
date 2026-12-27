/* _ZN14GSFailSkipMenu6updateEv
 * GSFailSkipMenu::update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14543
 * Address: 0x003c0038  Size: 0x208
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailSkipMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14543
 * Status: analysis listing
 */

003c0038 <_ZN14GSFailSkipMenu6updateEv>:
  3c0038:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3c003c:	ebffe55e 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  3c0040:	e59f41d8 	ldr	r4, [pc, #472]	; 3c0220 <_ZN14GSFailSkipMenu6updateEv+0x1e8>
  3c0044:	e08f4004 	add	r4, pc, r4
  3c0048:	e3500000 	cmp	r0, #0	; 0x0
  3c004c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c0050:	e59f31cc 	ldr	r3, [pc, #460]	; 3c0224 <_ZN14GSFailSkipMenu6updateEv+0x1ec>
  3c0054:	e7943003 	ldr	r3, [r4, r3]
  3c0058:	e5933000 	ldr	r3, [r3]
  3c005c:	e3530000 	cmp	r3, #0	; 0x0
  3c0060:	0a000002 	beq	3c0070 <_ZN14GSFailSkipMenu6updateEv+0x38>
  3c0064:	e593367c 	ldr	r3, [r3, #1660]
  3c0068:	e3730001 	cmn	r3, #1	; 0x1
  3c006c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c0070:	e59f51b0 	ldr	r5, [pc, #432]	; 3c0228 <_ZN14GSFailSkipMenu6updateEv+0x1f0>
  3c0074:	e7943005 	ldr	r3, [r4, r5]
  3c0078:	e5933000 	ldr	r3, [r3]
  3c007c:	e3530004 	cmp	r3, #4	; 0x4
  3c0080:	908ff103 	addls	pc, pc, r3, lsl #2
  3c0084:	ea000004 	b	3c009c <_ZN14GSFailSkipMenu6updateEv+0x64>
  3c0088:	ea000047 	b	3c01ac <_ZN14GSFailSkipMenu6updateEv+0x174>
  3c008c:	ea000026 	b	3c012c <_ZN14GSFailSkipMenu6updateEv+0xf4>
  3c0090:	ea000001 	b	3c009c <_ZN14GSFailSkipMenu6updateEv+0x64>
  3c0094:	ea000001 	b	3c00a0 <_ZN14GSFailSkipMenu6updateEv+0x68>
  3c0098:	ea000008 	b	3c00c0 <_ZN14GSFailSkipMenu6updateEv+0x88>
  3c009c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c00a0:	eb02837d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c00a4:	e5900004 	ldr	r0, [r0, #4]
  3c00a8:	eb082dd0 	bl	5cb7f0 <_ZN7Mission24restartLastFailedMissionEv>
  3c00ac:	e7943005 	ldr	r3, [r4, r5]
  3c00b0:	e5932000 	ldr	r2, [r3]
  3c00b4:	e2822001 	add	r2, r2, #1	; 0x1
  3c00b8:	e5832000 	str	r2, [r3]
  3c00bc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c00c0:	e59f3164 	ldr	r3, [pc, #356]	; 3c022c <_ZN14GSFailSkipMenu6updateEv+0x1f4>
  3c00c4:	e7946003 	ldr	r6, [r4, r3]
  3c00c8:	e5963000 	ldr	r3, [r6]
  3c00cc:	e3530000 	cmp	r3, #0	; 0x0
  3c00d0:	1a00004b 	bne	3c0204 <_ZN14GSFailSkipMenu6updateEv+0x1cc>
  3c00d4:	eb028370 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c00d8:	e5900004 	ldr	r0, [r0, #4]
  3c00dc:	eb08336d 	bl	5cce98 <_ZNK7Mission8getStateEv>
  3c00e0:	e3500005 	cmp	r0, #5	; 0x5
  3c00e4:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c00e8:	eb02836b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c00ec:	e59f313c 	ldr	r3, [pc, #316]	; 3c0230 <_ZN14GSFailSkipMenu6updateEv+0x1f8>
  3c00f0:	e59f213c 	ldr	r2, [pc, #316]	; 3c0234 <_ZN14GSFailSkipMenu6updateEv+0x1fc>
  3c00f4:	e3a06001 	mov	r6, #1	; 0x1
  3c00f8:	e7943003 	ldr	r3, [r4, r3]
  3c00fc:	e7942002 	ldr	r2, [r4, r2]
  3c0100:	e5933000 	ldr	r3, [r3]
  3c0104:	e5901004 	ldr	r1, [r0, #4]
  3c0108:	e5911014 	ldr	r1, [r1, #20]
  3c010c:	e5821000 	str	r1, [r2]
  3c0110:	e5c36029 	strb	r6, [r3, #41]
  3c0114:	ebff42c1 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c0118:	e7943005 	ldr	r3, [r4, r5]
  3c011c:	e3a02000 	mov	r2, #0	; 0x0
  3c0120:	e5c06577 	strb	r6, [r0, #1399]
  3c0124:	e5832000 	str	r2, [r3]
  3c0128:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c012c:	eb02835a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c0130:	e5900004 	ldr	r0, [r0, #4]
  3c0134:	eb083357 	bl	5cce98 <_ZNK7Mission8getStateEv>
  3c0138:	e2506000 	subs	r6, r0, #0	; 0x0
  3c013c:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c0140:	ebff2a8e 	bl	38ab80 <_ZN11Application7getTimeEv>
  3c0144:	e59f30e0 	ldr	r3, [pc, #224]	; 3c022c <_ZN14GSFailSkipMenu6updateEv+0x1f4>
  3c0148:	e7947003 	ldr	r7, [r4, r3]
  3c014c:	e5973000 	ldr	r3, [r7]
  3c0150:	e2833d4e 	add	r3, r3, #4992	; 0x1380
  3c0154:	e2833008 	add	r3, r3, #8	; 0x8
  3c0158:	e1500003 	cmp	r0, r3
  3c015c:	38bd87f0 	popcc	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c0160:	ebff435d 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c0164:	e59f10cc 	ldr	r1, [pc, #204]	; 3c0238 <_ZN14GSFailSkipMenu6updateEv+0x200>
  3c0168:	e3a0205f 	mov	r2, #95	; 0x5f
  3c016c:	e3a03001 	mov	r3, #1	; 0x1
  3c0170:	e08f1001 	add	r1, pc, r1
  3c0174:	e1a08000 	mov	r8, r0
  3c0178:	e3a00008 	mov	r0, #8	; 0x8
  3c017c:	ebff304a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c0180:	e1a0a000 	mov	sl, r0
  3c0184:	ebfffe4d 	bl	3bfac0 <_ZN14GSFailSkipMenuC1Ev>
  3c0188:	e1a00008 	mov	r0, r8
  3c018c:	e1a0100a 	mov	r1, sl
  3c0190:	ebff981b 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  3c0194:	e7943005 	ldr	r3, [r4, r5]
  3c0198:	e5876000 	str	r6, [r7]
  3c019c:	e5932000 	ldr	r2, [r3]
  3c01a0:	e2822001 	add	r2, r2, #1	; 0x1
  3c01a4:	e5832000 	str	r2, [r3]
  3c01a8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c01ac:	eb02833a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c01b0:	e5900004 	ldr	r0, [r0, #4]
  3c01b4:	eb083337 	bl	5cce98 <_ZNK7Mission8getStateEv>
  3c01b8:	e3500000 	cmp	r0, #0	; 0x0
  3c01bc:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c01c0:	eb000039 	bl	3c02ac <_ZN14GSFailSkipMenu21getMissionFailedCountEv>
  3c01c4:	e3500002 	cmp	r0, #2	; 0x2
  3c01c8:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c01cc:	e59f3068 	ldr	r3, [pc, #104]	; 3c023c <_ZN14GSFailSkipMenu6updateEv+0x204>
  3c01d0:	e7943003 	ldr	r3, [r4, r3]
  3c01d4:	e5d33000 	ldrb	r3, [r3]
  3c01d8:	e3530000 	cmp	r3, #0	; 0x0
  3c01dc:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c01e0:	ebff2a66 	bl	38ab80 <_ZN11Application7getTimeEv>
  3c01e4:	e59f2040 	ldr	r2, [pc, #64]	; 3c022c <_ZN14GSFailSkipMenu6updateEv+0x1f4>
  3c01e8:	e7943005 	ldr	r3, [r4, r5]
  3c01ec:	e7942002 	ldr	r2, [r4, r2]
  3c01f0:	e5931000 	ldr	r1, [r3]
  3c01f4:	e2811001 	add	r1, r1, #1	; 0x1
  3c01f8:	e5831000 	str	r1, [r3]
  3c01fc:	e5820000 	str	r0, [r2]
  3c0200:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c0204:	ebff2a5d 	bl	38ab80 <_ZN11Application7getTimeEv>
  3c0208:	e5963000 	ldr	r3, [r6]
  3c020c:	e2833d4e 	add	r3, r3, #4992	; 0x1380
  3c0210:	e2833008 	add	r3, r3, #8	; 0x8
  3c0214:	e1500003 	cmp	r0, r3
  3c0218:	38bd87f0 	popcc	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c021c:	eaffffac 	b	3c00d4 <_ZN14GSFailSkipMenu6updateEv+0x9c>
  3c0220:	00ac5460 	.word	0x00ac5460
  3c0224:	00003748 	.word	0x00003748
  3c0228:	000015d0 	.word	0x000015d0
  3c022c:	000030f0 	.word	0x000030f0
  3c0230:	00003424 	.word	0x00003424
  3c0234:	00002858 	.word	0x00002858
  3c0238:	0096a2e0 	.word	0x0096a2e0
  3c023c:	00002930 	.word	0x00002930

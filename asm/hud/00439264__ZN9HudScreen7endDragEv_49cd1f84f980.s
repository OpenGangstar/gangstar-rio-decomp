/* _ZN9HudScreen7endDragEv
 * HudScreen::endDrag()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7959
 * Address: 0x00439264  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7959
 * Status: analysis listing
 */

00439264 <_ZN9HudScreen7endDragEv>:
  439264:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  439268:	e59f50ec 	ldr	r5, [pc, #236]	; 43935c <_ZN9HudScreen7endDragEv+0xf8>
  43926c:	e59f30ec 	ldr	r3, [pc, #236]	; 439360 <_ZN9HudScreen7endDragEv+0xfc>
  439270:	e24dd008 	sub	sp, sp, #8	; 0x8
  439274:	e08f5005 	add	r5, pc, r5
  439278:	e7953003 	ldr	r3, [r5, r3]
  43927c:	e5d33000 	ldrb	r3, [r3]
  439280:	e3530000 	cmp	r3, #0	; 0x0
  439284:	0a000005 	beq	4392a0 <_ZN9HudScreen7endDragEv+0x3c>
  439288:	e59f60d4 	ldr	r6, [pc, #212]	; 439364 <_ZN9HudScreen7endDragEv+0x100>
  43928c:	e7954006 	ldr	r4, [r5, r6]
  439290:	e5943000 	ldr	r3, [r4]
  439294:	e5d329b4 	ldrb	r2, [r3, #2484]
  439298:	e3520000 	cmp	r2, #0	; 0x0
  43929c:	1a000001 	bne	4392a8 <_ZN9HudScreen7endDragEv+0x44>
  4392a0:	e28dd008 	add	sp, sp, #8	; 0x8
  4392a4:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  4392a8:	e1a00003 	mov	r0, r3
  4392ac:	e5933000 	ldr	r3, [r3]
  4392b0:	e1a0e00f 	mov	lr, pc
  4392b4:	e593f184 	ldr	pc, [r3, #388]
  4392b8:	e3500000 	cmp	r0, #0	; 0x0
  4392bc:	1afffff7 	bne	4392a0 <_ZN9HudScreen7endDragEv+0x3c>
  4392c0:	e5943000 	ldr	r3, [r4]
  4392c4:	e5932884 	ldr	r2, [r3, #2180]
  4392c8:	e3520000 	cmp	r2, #0	; 0x0
  4392cc:	0a000007 	beq	4392f0 <_ZN9HudScreen7endDragEv+0x8c>
  4392d0:	e30028b8 	movw	r2, #2232	; 0x8b8
  4392d4:	e3a00c01 	mov	r0, #256	; 0x100
  4392d8:	e3a01000 	mov	r1, #0	; 0x0
  4392dc:	e18380d2 	ldrd	r8, [r3, r2]
  4392e0:	e0082000 	and	r2, r8, r0
  4392e4:	e0093001 	and	r3, r9, r1
  4392e8:	e3520c01 	cmp	r2, #256	; 0x100
  4392ec:	0a000017 	beq	439350 <_ZN9HudScreen7endDragEv+0xec>
  4392f0:	eb0320ab 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4392f4:	e3a03001 	mov	r3, #1	; 0x1
  4392f8:	e5c03000 	strb	r3, [r0]
  4392fc:	eb0320a8 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  439300:	e7953006 	ldr	r3, [r5, r6]
  439304:	e5936000 	ldr	r6, [r3]
  439308:	e59f3058 	ldr	r3, [pc, #88]	; 439368 <_ZN9HudScreen7endDragEv+0x104>
  43930c:	e7953003 	ldr	r3, [r5, r3]
  439310:	e5935000 	ldr	r5, [r3]
  439314:	e5963000 	ldr	r3, [r6]
  439318:	e1a04000 	mov	r4, r0
  43931c:	e1a00006 	mov	r0, r6
  439320:	e1a0e00f 	mov	lr, pc
  439324:	e593f144 	ldr	pc, [r3, #324]
  439328:	e3a01000 	mov	r1, #0	; 0x0
  43932c:	e1a02006 	mov	r2, r6
  439330:	e1a03005 	mov	r3, r5
  439334:	e1500001 	cmp	r0, r1
  439338:	e1a00004 	mov	r0, r4
  43933c:	13a0c004 	movne	ip, #4	; 0x4
  439340:	01a0c001 	moveq	ip, r1
  439344:	e58dc000 	str	ip, [sp]
  439348:	eb0323dc 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  43934c:	eaffffd3 	b	4392a0 <_ZN9HudScreen7endDragEv+0x3c>
  439350:	e3530000 	cmp	r3, #0	; 0x0
  439354:	0affffd1 	beq	4392a0 <_ZN9HudScreen7endDragEv+0x3c>
  439358:	eaffffe4 	b	4392f0 <_ZN9HudScreen7endDragEv+0x8c>
  43935c:	00a4c230 	.word	0x00a4c230
  439360:	000030a0 	.word	0x000030a0
  439364:	00003748 	.word	0x00003748
  439368:	00001f70 	.word	0x00001f70

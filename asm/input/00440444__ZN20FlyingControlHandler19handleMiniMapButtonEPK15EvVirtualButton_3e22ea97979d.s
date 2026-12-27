/* _ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton
 * FlyingControlHandler::handleMiniMapButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19965
 * Address: 0x00440444  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19965
 * Status: analysis listing
 */

00440444 <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton>:
  440444:	e92d4070 	push	{r4, r5, r6, lr}
  440448:	e5915008 	ldr	r5, [r1, #8]
  44044c:	e59f60d0 	ldr	r6, [pc, #208]	; 440524 <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xe0>
  440450:	e24dd040 	sub	sp, sp, #64	; 0x40
  440454:	e3550002 	cmp	r5, #2	; 0x2
  440458:	e08f6006 	add	r6, pc, r6
  44045c:	0a000001 	beq	440468 <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x24>
  440460:	e28dd040 	add	sp, sp, #64	; 0x40
  440464:	e8bd8070 	pop	{r4, r5, r6, pc}
  440468:	ebfd4167 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  44046c:	e5d040de 	ldrb	r4, [r0, #222]
  440470:	e3540000 	cmp	r4, #0	; 0x0
  440474:	1afffff9 	bne	440460 <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1c>
  440478:	ebfd418b 	bl	390aac <_ZN12EventManager11getInstanceEv>
  44047c:	e59f30a4 	ldr	r3, [pc, #164]	; 440528 <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xe4>
  440480:	e28d1028 	add	r1, sp, #40	; 0x28
  440484:	e58d5030 	str	r5, [sp, #48]
  440488:	e58d4034 	str	r4, [sp, #52]
  44048c:	e3a0200d 	mov	r2, #13	; 0xd
  440490:	e7963003 	ldr	r3, [r6, r3]
  440494:	e58d202c 	str	r2, [sp, #44]
  440498:	e3e02000 	mvn	r2, #0	; 0x0
  44049c:	e2833008 	add	r3, r3, #8	; 0x8
  4404a0:	e58d2038 	str	r2, [sp, #56]
  4404a4:	e58d3028 	str	r3, [sp, #40]
  4404a8:	e58d403c 	str	r4, [sp, #60]
  4404ac:	eb062281 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  4404b0:	e59f3074 	ldr	r3, [pc, #116]	; 44052c <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xe8>
  4404b4:	e7963003 	ldr	r3, [r6, r3]
  4404b8:	e2833008 	add	r3, r3, #8	; 0x8
  4404bc:	e58d3028 	str	r3, [sp, #40]
  4404c0:	ebfd421a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4404c4:	eb040382 	bl	5412d4 <_ZN12SoundManager14pauseAllSoundsEv>
  4404c8:	ebfd298a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4404cc:	ebff90ab 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  4404d0:	ebfd2988 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4404d4:	ebff8a61 	bl	422e60 <_ZN11CHudManager4lockEv>
  4404d8:	ebfd4214 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4404dc:	e59f204c 	ldr	r2, [pc, #76]	; 440530 <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xec>
  4404e0:	e08f2002 	add	r2, pc, r2
  4404e4:	e1a01000 	mov	r1, r0
  4404e8:	e1a0000d 	mov	r0, sp
  4404ec:	eb00508c 	bl	454724 <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x3f8>
  4404f0:	e1a0000d 	mov	r0, sp
  4404f4:	eb1360bf 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4404f8:	ebfd41c8 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4404fc:	e59f1030 	ldr	r1, [pc, #48]	; 440534 <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xf0>
  440500:	e1a02004 	mov	r2, r4
  440504:	e08f1001 	add	r1, pc, r1
  440508:	eb045889 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  44050c:	e1a05000 	mov	r5, r0
  440510:	eb010c5d 	bl	48368c <_ZN6Script3runEv>
  440514:	e1a00005 	mov	r0, r5
  440518:	e1a01004 	mov	r1, r4
  44051c:	eb010b44 	bl	483234 <_ZN6Script6updateEi>
  440520:	eaffffce 	b	440460 <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1c>
  440524:	00a4504c 	.word	0x00a4504c
  440528:	00001fc8 	.word	0x00001fc8
  44052c:	00000b74 	.word	0x00000b74
  440530:	008ed0d4 	.word	0x008ed0d4
  440534:	008ea1ec 	.word	0x008ea1ec

/* _ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleMiniMapButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5623
 * Address: 0x0043f624  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5623
 * Status: analysis listing
 */

0043f624 <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton>:
  43f624:	e92d4070 	push	{r4, r5, r6, lr}
  43f628:	e5915008 	ldr	r5, [r1, #8]
  43f62c:	e59f60c8 	ldr	r6, [pc, #200]	; 43f6fc <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xd8>
  43f630:	e24dd040 	sub	sp, sp, #64	; 0x40
  43f634:	e3550002 	cmp	r5, #2	; 0x2
  43f638:	e08f6006 	add	r6, pc, r6
  43f63c:	0a000001 	beq	43f648 <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x24>
  43f640:	e28dd040 	add	sp, sp, #64	; 0x40
  43f644:	e8bd8070 	pop	{r4, r5, r6, pc}
  43f648:	ebfd44ef 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  43f64c:	e5d040de 	ldrb	r4, [r0, #222]
  43f650:	e3540000 	cmp	r4, #0	; 0x0
  43f654:	1afffff9 	bne	43f640 <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1c>
  43f658:	ebfd4513 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43f65c:	e59f309c 	ldr	r3, [pc, #156]	; 43f700 <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xdc>
  43f660:	e28d1028 	add	r1, sp, #40	; 0x28
  43f664:	e58d5030 	str	r5, [sp, #48]
  43f668:	e58d4034 	str	r4, [sp, #52]
  43f66c:	e3a0200d 	mov	r2, #13	; 0xd
  43f670:	e7963003 	ldr	r3, [r6, r3]
  43f674:	e58d202c 	str	r2, [sp, #44]
  43f678:	e3e02000 	mvn	r2, #0	; 0x0
  43f67c:	e2833008 	add	r3, r3, #8	; 0x8
  43f680:	e58d2038 	str	r2, [sp, #56]
  43f684:	e58d3028 	str	r3, [sp, #40]
  43f688:	e58d403c 	str	r4, [sp, #60]
  43f68c:	eb062609 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43f690:	e59f306c 	ldr	r3, [pc, #108]	; 43f704 <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xe0>
  43f694:	e7963003 	ldr	r3, [r6, r3]
  43f698:	e2833008 	add	r3, r3, #8	; 0x8
  43f69c:	e58d3028 	str	r3, [sp, #40]
  43f6a0:	ebfd45a2 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  43f6a4:	eb04070a 	bl	5412d4 <_ZN12SoundManager14pauseAllSoundsEv>
  43f6a8:	ebfd2d12 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  43f6ac:	ebff9433 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  43f6b0:	ebfd459e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  43f6b4:	e59f204c 	ldr	r2, [pc, #76]	; 43f708 <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xe4>
  43f6b8:	e08f2002 	add	r2, pc, r2
  43f6bc:	e1a01000 	mov	r1, r0
  43f6c0:	e1a0000d 	mov	r0, sp
  43f6c4:	eb005416 	bl	454724 <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x3f8>
  43f6c8:	e1a0000d 	mov	r0, sp
  43f6cc:	eb136449 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  43f6d0:	ebfd4552 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  43f6d4:	e59f1030 	ldr	r1, [pc, #48]	; 43f70c <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xe8>
  43f6d8:	e1a02004 	mov	r2, r4
  43f6dc:	e08f1001 	add	r1, pc, r1
  43f6e0:	eb045c13 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  43f6e4:	e1a05000 	mov	r5, r0
  43f6e8:	eb010fe7 	bl	48368c <_ZN6Script3runEv>
  43f6ec:	e1a00005 	mov	r0, r5
  43f6f0:	e1a01004 	mov	r1, r4
  43f6f4:	eb010ece 	bl	483234 <_ZN6Script6updateEi>
  43f6f8:	eaffffd0 	b	43f640 <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1c>
  43f6fc:	00a45e6c 	.word	0x00a45e6c
  43f700:	00001fc8 	.word	0x00001fc8
  43f704:	00000b74 	.word	0x00000b74
  43f708:	008edefc 	.word	0x008edefc
  43f70c:	008eb014 	.word	0x008eb014

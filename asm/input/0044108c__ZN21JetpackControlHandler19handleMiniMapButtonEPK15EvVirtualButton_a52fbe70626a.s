/* _ZN21JetpackControlHandler19handleMiniMapButtonEPK15EvVirtualButton
 * JetpackControlHandler::handleMiniMapButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10270
 * Address: 0x0044108c  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10270
 * Status: analysis listing
 */

0044108c <_ZN21JetpackControlHandler19handleMiniMapButtonEPK15EvVirtualButton>:
  44108c:	e92d4030 	push	{r4, r5, lr}
  441090:	e5913008 	ldr	r3, [r1, #8]
  441094:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  441098:	e3530002 	cmp	r3, #2	; 0x2
  44109c:	0a000001 	beq	4410a8 <_ZN21JetpackControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1c>
  4410a0:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4410a4:	e8bd8030 	pop	{r4, r5, pc}
  4410a8:	ebfd3e57 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4410ac:	e5d040de 	ldrb	r4, [r0, #222]
  4410b0:	e3540000 	cmp	r4, #0	; 0x0
  4410b4:	1afffff9 	bne	4410a0 <_ZN21JetpackControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x14>
  4410b8:	ebfd3f1c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4410bc:	eb040084 	bl	5412d4 <_ZN12SoundManager14pauseAllSoundsEv>
  4410c0:	ebfd268c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4410c4:	ebff8dad 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  4410c8:	ebfd268a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4410cc:	ebff8763 	bl	422e60 <_ZN11CHudManager4lockEv>
  4410d0:	ebfd3f16 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4410d4:	e59f2040 	ldr	r2, [pc, #64]	; 44111c <_ZN21JetpackControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x90>
  4410d8:	e08f2002 	add	r2, pc, r2
  4410dc:	e1a01000 	mov	r1, r0
  4410e0:	e1a0000d 	mov	r0, sp
  4410e4:	eb004d8e 	bl	454724 <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x3f8>
  4410e8:	e1a0000d 	mov	r0, sp
  4410ec:	eb135dc1 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4410f0:	ebfd3eca 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4410f4:	e59f1024 	ldr	r1, [pc, #36]	; 441120 <_ZN21JetpackControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x94>
  4410f8:	e1a02004 	mov	r2, r4
  4410fc:	e08f1001 	add	r1, pc, r1
  441100:	eb04558b 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  441104:	e1a05000 	mov	r5, r0
  441108:	eb01095f 	bl	48368c <_ZN6Script3runEv>
  44110c:	e1a00005 	mov	r0, r5
  441110:	e1a01004 	mov	r1, r4
  441114:	eb010846 	bl	483234 <_ZN6Script6updateEi>
  441118:	eaffffe0 	b	4410a0 <_ZN21JetpackControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x14>
  44111c:	008ec4dc 	.word	0x008ec4dc
  441120:	008e95f4 	.word	0x008e95f4

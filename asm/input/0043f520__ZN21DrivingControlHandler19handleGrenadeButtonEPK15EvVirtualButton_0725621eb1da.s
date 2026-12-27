/* _ZN21DrivingControlHandler19handleGrenadeButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleGrenadeButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32572
 * Address: 0x0043f520  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32572
 * Status: analysis listing
 */

0043f520 <_ZN21DrivingControlHandler19handleGrenadeButtonEPK15EvVirtualButton>:
  43f520:	e92d4070 	push	{r4, r5, r6, lr}
  43f524:	e5913008 	ldr	r3, [r1, #8]
  43f528:	e59f4050 	ldr	r4, [pc, #80]	; 43f580 <_ZN21DrivingControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x60>
  43f52c:	e3530001 	cmp	r3, #1	; 0x1
  43f530:	e08f4004 	add	r4, pc, r4
  43f534:	0a00000f 	beq	43f578 <_ZN21DrivingControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x58>
  43f538:	ba000001 	blt	43f544 <_ZN21DrivingControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x24>
  43f53c:	e3530003 	cmp	r3, #3	; 0x3
  43f540:	da000007 	ble	43f564 <_ZN21DrivingControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x44>
  43f544:	e59f5038 	ldr	r5, [pc, #56]	; 43f584 <_ZN21DrivingControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x64>
  43f548:	e7943005 	ldr	r3, [r4, r5]
  43f54c:	e5930000 	ldr	r0, [r3]
  43f550:	eb01e49e 	bl	4b87d0 <_ZN6Player14grenadePressedEv>
  43f554:	e7943005 	ldr	r3, [r4, r5]
  43f558:	e5930000 	ldr	r0, [r3]
  43f55c:	e8bd4070 	pop	{r4, r5, r6, lr}
  43f560:	ea01e5bf 	b	4b8c64 <_ZN6Player11grenadeHeldEv>
  43f564:	e59f3018 	ldr	r3, [pc, #24]	; 43f584 <_ZN21DrivingControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x64>
  43f568:	e7943003 	ldr	r3, [r4, r3]
  43f56c:	e5930000 	ldr	r0, [r3]
  43f570:	e8bd4070 	pop	{r4, r5, r6, lr}
  43f574:	ea01e62b 	b	4b8e28 <_ZN6Player15grenadeReleasedEv>
  43f578:	e59f5004 	ldr	r5, [pc, #4]	; 43f584 <_ZN21DrivingControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x64>
  43f57c:	eafffff4 	b	43f554 <_ZN21DrivingControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x34>
  43f580:	00a45f74 	.word	0x00a45f74
  43f584:	00003748 	.word	0x00003748

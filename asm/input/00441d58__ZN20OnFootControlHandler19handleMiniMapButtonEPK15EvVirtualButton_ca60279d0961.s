/* _ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleMiniMapButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32977
 * Address: 0x00441d58  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32977
 * Status: analysis listing
 */

00441d58 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton>:
  441d58:	e92d4070 	push	{r4, r5, r6, lr}
  441d5c:	e5915008 	ldr	r5, [r1, #8]
  441d60:	e59f60f8 	ldr	r6, [pc, #248]	; 441e60 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x108>
  441d64:	e24dd040 	sub	sp, sp, #64	; 0x40
  441d68:	e3550002 	cmp	r5, #2	; 0x2
  441d6c:	e08f6006 	add	r6, pc, r6
  441d70:	0a000001 	beq	441d7c <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x24>
  441d74:	e28dd040 	add	sp, sp, #64	; 0x40
  441d78:	e8bd8070 	pop	{r4, r5, r6, pc}
  441d7c:	ebfd3b22 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  441d80:	e5d030de 	ldrb	r3, [r0, #222]
  441d84:	e3530000 	cmp	r3, #0	; 0x0
  441d88:	1afffff9 	bne	441d74 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1c>
  441d8c:	e59f30d0 	ldr	r3, [pc, #208]	; 441e64 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x10c>
  441d90:	e7963003 	ldr	r3, [r6, r3]
  441d94:	e5d33000 	ldrb	r3, [r3]
  441d98:	e3530000 	cmp	r3, #0	; 0x0
  441d9c:	1afffff4 	bne	441d74 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1c>
  441da0:	e59f30c0 	ldr	r3, [pc, #192]	; 441e68 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x110>
  441da4:	e7963003 	ldr	r3, [r6, r3]
  441da8:	e5d34000 	ldrb	r4, [r3]
  441dac:	e3540000 	cmp	r4, #0	; 0x0
  441db0:	1affffef 	bne	441d74 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1c>
  441db4:	ebfd3b3c 	bl	390aac <_ZN12EventManager11getInstanceEv>
  441db8:	e59f30ac 	ldr	r3, [pc, #172]	; 441e6c <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x114>
  441dbc:	e28d1028 	add	r1, sp, #40	; 0x28
  441dc0:	e58d5030 	str	r5, [sp, #48]
  441dc4:	e58d4034 	str	r4, [sp, #52]
  441dc8:	e3a0200d 	mov	r2, #13	; 0xd
  441dcc:	e7963003 	ldr	r3, [r6, r3]
  441dd0:	e58d202c 	str	r2, [sp, #44]
  441dd4:	e3e02000 	mvn	r2, #0	; 0x0
  441dd8:	e2833008 	add	r3, r3, #8	; 0x8
  441ddc:	e58d2038 	str	r2, [sp, #56]
  441de0:	e58d3028 	str	r3, [sp, #40]
  441de4:	e58d403c 	str	r4, [sp, #60]
  441de8:	eb061c32 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  441dec:	e59f307c 	ldr	r3, [pc, #124]	; 441e70 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x118>
  441df0:	e7963003 	ldr	r3, [r6, r3]
  441df4:	e2833008 	add	r3, r3, #8	; 0x8
  441df8:	e58d3028 	str	r3, [sp, #40]
  441dfc:	ebfd3bcb 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  441e00:	eb03fd33 	bl	5412d4 <_ZN12SoundManager14pauseAllSoundsEv>
  441e04:	ebfd233b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  441e08:	ebff8a5c 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  441e0c:	ebfd2339 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  441e10:	ebff8412 	bl	422e60 <_ZN11CHudManager4lockEv>
  441e14:	ebfd3bc5 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  441e18:	e59f2054 	ldr	r2, [pc, #84]	; 441e74 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x11c>
  441e1c:	e08f2002 	add	r2, pc, r2
  441e20:	e1a01000 	mov	r1, r0
  441e24:	e1a0000d 	mov	r0, sp
  441e28:	eb004a3d 	bl	454724 <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x3f8>
  441e2c:	e1a0000d 	mov	r0, sp
  441e30:	eb135a70 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  441e34:	ebfd3b79 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  441e38:	e59f1038 	ldr	r1, [pc, #56]	; 441e78 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x120>
  441e3c:	e1a02004 	mov	r2, r4
  441e40:	e08f1001 	add	r1, pc, r1
  441e44:	eb04523a 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  441e48:	e1a05000 	mov	r5, r0
  441e4c:	eb01060e 	bl	48368c <_ZN6Script3runEv>
  441e50:	e1a00005 	mov	r0, r5
  441e54:	e1a01004 	mov	r1, r4
  441e58:	eb0104f5 	bl	483234 <_ZN6Script6updateEi>
  441e5c:	eaffffc4 	b	441d74 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1c>
  441e60:	00a43738 	.word	0x00a43738
  441e64:	00000bcc 	.word	0x00000bcc
  441e68:	00003ba8 	.word	0x00003ba8
  441e6c:	00001fc8 	.word	0x00001fc8
  441e70:	00000b74 	.word	0x00000b74
  441e74:	008eb798 	.word	0x008eb798
  441e78:	008e88b0 	.word	0x008e88b0

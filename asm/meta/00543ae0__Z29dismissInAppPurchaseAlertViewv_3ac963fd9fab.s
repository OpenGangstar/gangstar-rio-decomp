/* _Z29dismissInAppPurchaseAlertViewv
 * dismissInAppPurchaseAlertView()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10784
 * Address: 0x00543ae0  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:dismissInAppPurchaseAlertView
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10784
 * Status: analysis listing
 */

00543ae0 <_Z29dismissInAppPurchaseAlertViewv>:
  543ae0:	e59f3064 	ldr	r3, [pc, #100]	; 543b4c <_Z29dismissInAppPurchaseAlertViewv+0x6c>
  543ae4:	e92d4030 	push	{r4, r5, lr}
  543ae8:	e79f5003 	ldr	r5, [pc, r3]
  543aec:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  543af0:	e5953000 	ldr	r3, [r5]
  543af4:	e1a0400d 	mov	r4, sp
  543af8:	e58d3024 	str	r3, [sp, #36]
  543afc:	ebf933c2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  543b00:	e5903018 	ldr	r3, [r0, #24]
  543b04:	e1a0000d 	mov	r0, sp
  543b08:	e5931004 	ldr	r1, [r3, #4]
  543b0c:	eb136a3d 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  543b10:	e59f1038 	ldr	r1, [pc, #56]	; 543b50 <_Z29dismissInAppPurchaseAlertViewv+0x70>
  543b14:	e3a02000 	mov	r2, #0	; 0x0
  543b18:	e1a0000d 	mov	r0, sp
  543b1c:	e1a03002 	mov	r3, r2
  543b20:	e08f1001 	add	r1, pc, r1
  543b24:	eb115c00 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  543b28:	e1a0000d 	mov	r0, sp
  543b2c:	eb1157ad 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  543b30:	e59d2024 	ldr	r2, [sp, #36]
  543b34:	e5953000 	ldr	r3, [r5]
  543b38:	e1520003 	cmp	r2, r3
  543b3c:	1a000001 	bne	543b48 <_Z29dismissInAppPurchaseAlertViewv+0x68>
  543b40:	e28dd02c 	add	sp, sp, #44	; 0x2c
  543b44:	e8bd8030 	pop	{r4, r5, pc}
  543b48:	ebf8b3b7 	bl	370a2c <__stack_chk_fail@plt>
  543b4c:	009459f4 	.word	0x009459f4
  543b50:	00802ec0 	.word	0x00802ec0

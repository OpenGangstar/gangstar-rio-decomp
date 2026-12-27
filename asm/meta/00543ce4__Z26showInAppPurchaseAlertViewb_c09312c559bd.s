/* _Z26showInAppPurchaseAlertViewb
 * showInAppPurchaseAlertView(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17222
 * Address: 0x00543ce4  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:showInAppPurchaseAlertView
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17222
 * Status: analysis listing
 */

00543ce4 <_Z26showInAppPurchaseAlertViewb>:
  543ce4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  543ce8:	e59f40d4 	ldr	r4, [pc, #212]	; 543dc4 <_Z26showInAppPurchaseAlertViewb+0xe0>
  543cec:	e59f50d4 	ldr	r5, [pc, #212]	; 543dc8 <_Z26showInAppPurchaseAlertViewb+0xe4>
  543cf0:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  543cf4:	e08f4004 	add	r4, pc, r4
  543cf8:	e3500000 	cmp	r0, #0	; 0x0
  543cfc:	e7943005 	ldr	r3, [r4, r5]
  543d00:	e5933000 	ldr	r3, [r3]
  543d04:	e58d3034 	str	r3, [sp, #52]
  543d08:	0a000028 	beq	543db0 <_Z26showInAppPurchaseAlertViewb+0xcc>
  543d0c:	e59f20b8 	ldr	r2, [pc, #184]	; 543dcc <_Z26showInAppPurchaseAlertViewb+0xe8>
  543d10:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  543d14:	e3403001 	movt	r3, #1	; 0x1
  543d18:	e59f10b0 	ldr	r1, [pc, #176]	; 543dd0 <_Z26showInAppPurchaseAlertViewb+0xec>
  543d1c:	e28d6004 	add	r6, sp, #4	; 0x4
  543d20:	e28d7010 	add	r7, sp, #16	; 0x10
  543d24:	e7940002 	ldr	r0, [r4, r2]
  543d28:	e08f1001 	add	r1, pc, r1
  543d2c:	e59f20a0 	ldr	r2, [pc, #160]	; 543dd4 <_Z26showInAppPurchaseAlertViewb+0xf0>
  543d30:	e5900000 	ldr	r0, [r0]
  543d34:	e08f2002 	add	r2, pc, r2
  543d38:	e7900003 	ldr	r0, [r0, r3]
  543d3c:	ebff7e8d 	bl	523778 <_ZNK13StringManager9getStringEPKcS1_>
  543d40:	e3a03000 	mov	r3, #0	; 0x0
  543d44:	e5cd3005 	strb	r3, [sp, #5]
  543d48:	e5cd3004 	strb	r3, [sp, #4]
  543d4c:	e1a01000 	mov	r1, r0
  543d50:	e1a00006 	mov	r0, r6
  543d54:	eb135554 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  543d58:	ebf9332b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  543d5c:	e5903018 	ldr	r3, [r0, #24]
  543d60:	e1a00007 	mov	r0, r7
  543d64:	e5931004 	ldr	r1, [r3, #4]
  543d68:	eb1369a6 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  543d6c:	e59f1064 	ldr	r1, [pc, #100]	; 543dd8 <_Z26showInAppPurchaseAlertViewb+0xf4>
  543d70:	e1a02006 	mov	r2, r6
  543d74:	e3a03001 	mov	r3, #1	; 0x1
  543d78:	e08f1001 	add	r1, pc, r1
  543d7c:	e1a00007 	mov	r0, r7
  543d80:	eb115b69 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  543d84:	e1a00007 	mov	r0, r7
  543d88:	eb115716 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  543d8c:	e1a00006 	mov	r0, r6
  543d90:	eb1352cc 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  543d94:	e7943005 	ldr	r3, [r4, r5]
  543d98:	e59d2034 	ldr	r2, [sp, #52]
  543d9c:	e5933000 	ldr	r3, [r3]
  543da0:	e1520003 	cmp	r2, r3
  543da4:	1a000005 	bne	543dc0 <_Z26showInAppPurchaseAlertViewb+0xdc>
  543da8:	e28dd03c 	add	sp, sp, #60	; 0x3c
  543dac:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  543db0:	e59f0024 	ldr	r0, [pc, #36]	; 543ddc <_Z26showInAppPurchaseAlertViewb+0xf8>
  543db4:	e08f0000 	add	r0, pc, r0
  543db8:	ebffff65 	bl	543b54 <_Z27showTransactionResultDialogPKc>
  543dbc:	eafffff4 	b	543d94 <_Z26showInAppPurchaseAlertViewb+0xb0>
  543dc0:	ebf8b319 	bl	370a2c <__stack_chk_fail@plt>
  543dc4:	009417b0 	.word	0x009417b0
  543dc8:	00004038 	.word	0x00004038
  543dcc:	000047e0 	.word	0x000047e0
  543dd0:	007e9ac8 	.word	0x007e9ac8
  543dd4:	00802d3c 	.word	0x00802d3c
  543dd8:	00802d0c 	.word	0x00802d0c
  543ddc:	00802ca4 	.word	0x00802ca4

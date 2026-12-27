/* _Z27showTransactionResultDialogPKc
 * showTransactionResultDialog(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18528
 * Address: 0x00543b54  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:showTransactionResultDialog
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18528
 * Status: analysis listing
 */

00543b54 <_Z27showTransactionResultDialogPKc>:
  543b54:	e59f30f4 	ldr	r3, [pc, #244]	; 543c50 <_Z27showTransactionResultDialogPKc+0xfc>
  543b58:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  543b5c:	e79f6003 	ldr	r6, [pc, r3]
  543b60:	e24dd040 	sub	sp, sp, #64	; 0x40
  543b64:	e1a0a000 	mov	sl, r0
  543b68:	e5963000 	ldr	r3, [r6]
  543b6c:	e3a07000 	mov	r7, #0	; 0x0
  543b70:	e59f80dc 	ldr	r8, [pc, #220]	; 543c54 <_Z27showTransactionResultDialogPKc+0x100>
  543b74:	e28d900c 	add	r9, sp, #12	; 0xc
  543b78:	e28d5018 	add	r5, sp, #24	; 0x18
  543b7c:	e1a0400d 	mov	r4, sp
  543b80:	e58d303c 	str	r3, [sp, #60]
  543b84:	ebffffd5 	bl	543ae0 <_Z29dismissInAppPurchaseAlertViewv>
  543b88:	e59f00c8 	ldr	r0, [pc, #200]	; 543c58 <_Z27showTransactionResultDialogPKc+0x104>
  543b8c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  543b90:	e3403001 	movt	r3, #1	; 0x1
  543b94:	e1a0200a 	mov	r2, sl
  543b98:	e79f0000 	ldr	r0, [pc, r0]
  543b9c:	e08f8008 	add	r8, pc, r8
  543ba0:	e1a01008 	mov	r1, r8
  543ba4:	e5900000 	ldr	r0, [r0]
  543ba8:	e790a003 	ldr	sl, [r0, r3]
  543bac:	e1a0000a 	mov	r0, sl
  543bb0:	ebff7ef0 	bl	523778 <_ZNK13StringManager9getStringEPKcS1_>
  543bb4:	e5cd7000 	strb	r7, [sp]
  543bb8:	e5cd7001 	strb	r7, [sp, #1]
  543bbc:	e1a01000 	mov	r1, r0
  543bc0:	e1a0000d 	mov	r0, sp
  543bc4:	eb1355b8 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  543bc8:	e59f208c 	ldr	r2, [pc, #140]	; 543c5c <_Z27showTransactionResultDialogPKc+0x108>
  543bcc:	e1a01008 	mov	r1, r8
  543bd0:	e1a0000a 	mov	r0, sl
  543bd4:	e08f2002 	add	r2, pc, r2
  543bd8:	ebff7ee6 	bl	523778 <_ZNK13StringManager9getStringEPKcS1_>
  543bdc:	e5cd700d 	strb	r7, [sp, #13]
  543be0:	e5cd700c 	strb	r7, [sp, #12]
  543be4:	e1a01000 	mov	r1, r0
  543be8:	e1a00009 	mov	r0, r9
  543bec:	eb1355ae 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  543bf0:	ebf93385 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  543bf4:	e5903018 	ldr	r3, [r0, #24]
  543bf8:	e1a00005 	mov	r0, r5
  543bfc:	e5931004 	ldr	r1, [r3, #4]
  543c00:	eb136a00 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  543c04:	e59f1054 	ldr	r1, [pc, #84]	; 543c60 <_Z27showTransactionResultDialogPKc+0x10c>
  543c08:	e1a0200d 	mov	r2, sp
  543c0c:	e3a03002 	mov	r3, #2	; 0x2
  543c10:	e08f1001 	add	r1, pc, r1
  543c14:	e1a00005 	mov	r0, r5
  543c18:	eb115bc3 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  543c1c:	e1a00005 	mov	r0, r5
  543c20:	eb115770 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  543c24:	e1a00009 	mov	r0, r9
  543c28:	eb135326 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  543c2c:	e1a0000d 	mov	r0, sp
  543c30:	eb135324 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  543c34:	e59d203c 	ldr	r2, [sp, #60]
  543c38:	e5963000 	ldr	r3, [r6]
  543c3c:	e1520003 	cmp	r2, r3
  543c40:	1a000001 	bne	543c4c <_Z27showTransactionResultDialogPKc+0xf8>
  543c44:	e28dd040 	add	sp, sp, #64	; 0x40
  543c48:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  543c4c:	ebf8b376 	bl	370a2c <__stack_chk_fail@plt>
  543c50:	00945980 	.word	0x00945980
  543c54:	007e9c54 	.word	0x007e9c54
  543c58:	009460ec 	.word	0x009460ec
  543c5c:	00802e2c 	.word	0x00802e2c
  543c60:	00802df8 	.word	0x00802df8

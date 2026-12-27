/* _Z22showTransactionSuccessb
 * showTransactionSuccess(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28631
 * Address: 0x00543c64  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:showTransactionSuccess
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28631
 * Status: analysis listing
 */

00543c64 <_Z22showTransactionSuccessb>:
  543c64:	e59f2068 	ldr	r2, [pc, #104]	; 543cd4 <_Z22showTransactionSuccessb+0x70>
  543c68:	e3073afc 	movw	r3, #31484	; 0x7afc
  543c6c:	e92d4010 	push	{r4, lr}
  543c70:	e79f2002 	ldr	r2, [pc, r2]
  543c74:	e3500000 	cmp	r0, #0	; 0x0
  543c78:	e3403001 	movt	r3, #1	; 0x1
  543c7c:	e5922000 	ldr	r2, [r2]
  543c80:	e7920003 	ldr	r0, [r2, r3]
  543c84:	1a00000e 	bne	543cc4 <_Z22showTransactionSuccessb+0x60>
  543c88:	e3500000 	cmp	r0, #0	; 0x0
  543c8c:	0a000008 	beq	543cb4 <_Z22showTransactionSuccessb+0x50>
  543c90:	eb0007c9 	bl	545bbc <_ZN14InGameAppStore19GetTransactionErrorEv>
  543c94:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  543c98:	e34f3fff 	movt	r3, #65535	; 0xffff
  543c9c:	e1500003 	cmp	r0, r3
  543ca0:	aa000003 	bge	543cb4 <_Z22showTransactionSuccessb+0x50>
  543ca4:	e59f002c 	ldr	r0, [pc, #44]	; 543cd8 <_Z22showTransactionSuccessb+0x74>
  543ca8:	e08f0000 	add	r0, pc, r0
  543cac:	e8bd4010 	pop	{r4, lr}
  543cb0:	eaffffa7 	b	543b54 <_Z27showTransactionResultDialogPKc>
  543cb4:	e59f0020 	ldr	r0, [pc, #32]	; 543cdc <_Z22showTransactionSuccessb+0x78>
  543cb8:	e08f0000 	add	r0, pc, r0
  543cbc:	e8bd4010 	pop	{r4, lr}
  543cc0:	eaffffa3 	b	543b54 <_Z27showTransactionResultDialogPKc>
  543cc4:	e59f0014 	ldr	r0, [pc, #20]	; 543ce0 <_Z22showTransactionSuccessb+0x7c>
  543cc8:	e08f0000 	add	r0, pc, r0
  543ccc:	e8bd4010 	pop	{r4, lr}
  543cd0:	eaffff9f 	b	543b54 <_Z27showTransactionResultDialogPKc>
  543cd4:	00946014 	.word	0x00946014
  543cd8:	00802d94 	.word	0x00802d94
  543cdc:	00802da0 	.word	0x00802da0
  543ce0:	00802d5c 	.word	0x00802d5c

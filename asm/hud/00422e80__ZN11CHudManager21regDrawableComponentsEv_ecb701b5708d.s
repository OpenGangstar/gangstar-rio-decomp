/* _ZN11CHudManager21regDrawableComponentsEv
 * CHudManager::regDrawableComponents()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8628
 * Address: 0x00422e80  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 8628
 * Status: analysis listing
 */

00422e80 <_ZN11CHudManager21regDrawableComponentsEv>:
  422e80:	e92d4070 	push	{r4, r5, r6, lr}
  422e84:	e5903100 	ldr	r3, [r0, #256]
  422e88:	e5902104 	ldr	r2, [r0, #260]
  422e8c:	e1a05000 	mov	r5, r0
  422e90:	e59f10fc 	ldr	r1, [pc, #252]	; 422f94 <_ZN11CHudManager21regDrawableComponentsEv+0x114>
  422e94:	e0632002 	rsb	r2, r3, r2
  422e98:	e79f1001 	ldr	r1, [pc, r1]
  422e9c:	e1b02122 	lsrs	r2, r2, #2
  422ea0:	e5916000 	ldr	r6, [r1]
  422ea4:	0a00000c 	beq	422edc <_ZN11CHudManager21regDrawableComponentsEv+0x5c>
  422ea8:	e3a04000 	mov	r4, #0	; 0x0
  422eac:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  422eb0:	e1a00006 	mov	r0, r6
  422eb4:	e2844001 	add	r4, r4, #1	; 0x1
  422eb8:	e3530000 	cmp	r3, #0	; 0x0
  422ebc:	e2831004 	add	r1, r3, #4	; 0x4
  422ec0:	01a01003 	moveq	r1, r3
  422ec4:	ebfdd5a7 	bl	398568 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  422ec8:	e5953100 	ldr	r3, [r5, #256]
  422ecc:	e5952104 	ldr	r2, [r5, #260]
  422ed0:	e0632002 	rsb	r2, r3, r2
  422ed4:	e1540142 	cmp	r4, r2, asr #2
  422ed8:	3afffff3 	bcc	422eac <_ZN11CHudManager21regDrawableComponentsEv+0x2c>
  422edc:	e59510cc 	ldr	r1, [r5, #204]
  422ee0:	e1a00006 	mov	r0, r6
  422ee4:	e3510000 	cmp	r1, #0	; 0x0
  422ee8:	12811004 	addne	r1, r1, #4	; 0x4
  422eec:	ebfdd59d 	bl	398568 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  422ef0:	e59510d4 	ldr	r1, [r5, #212]
  422ef4:	e1a00006 	mov	r0, r6
  422ef8:	e3510000 	cmp	r1, #0	; 0x0
  422efc:	12811004 	addne	r1, r1, #4	; 0x4
  422f00:	ebfdd598 	bl	398568 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  422f04:	e59510d0 	ldr	r1, [r5, #208]
  422f08:	e1a00006 	mov	r0, r6
  422f0c:	e3510000 	cmp	r1, #0	; 0x0
  422f10:	12811004 	addne	r1, r1, #4	; 0x4
  422f14:	ebfdd593 	bl	398568 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  422f18:	e59510d8 	ldr	r1, [r5, #216]
  422f1c:	e1a00006 	mov	r0, r6
  422f20:	e3510000 	cmp	r1, #0	; 0x0
  422f24:	12811004 	addne	r1, r1, #4	; 0x4
  422f28:	ebfdd58e 	bl	398568 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  422f2c:	e59510dc 	ldr	r1, [r5, #220]
  422f30:	e1a00006 	mov	r0, r6
  422f34:	e3510000 	cmp	r1, #0	; 0x0
  422f38:	12811004 	addne	r1, r1, #4	; 0x4
  422f3c:	ebfdd589 	bl	398568 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  422f40:	e59510e4 	ldr	r1, [r5, #228]
  422f44:	e1a00006 	mov	r0, r6
  422f48:	e3510000 	cmp	r1, #0	; 0x0
  422f4c:	12811004 	addne	r1, r1, #4	; 0x4
  422f50:	ebfdd584 	bl	398568 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  422f54:	e59510f0 	ldr	r1, [r5, #240]
  422f58:	e1a00006 	mov	r0, r6
  422f5c:	e3510000 	cmp	r1, #0	; 0x0
  422f60:	12811004 	addne	r1, r1, #4	; 0x4
  422f64:	ebfdd57f 	bl	398568 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  422f68:	e59510e0 	ldr	r1, [r5, #224]
  422f6c:	e1a00006 	mov	r0, r6
  422f70:	e3510000 	cmp	r1, #0	; 0x0
  422f74:	12811004 	addne	r1, r1, #4	; 0x4
  422f78:	ebfdd57a 	bl	398568 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  422f7c:	e59510f4 	ldr	r1, [r5, #244]
  422f80:	e1a00006 	mov	r0, r6
  422f84:	e3510000 	cmp	r1, #0	; 0x0
  422f88:	12811004 	addne	r1, r1, #4	; 0x4
  422f8c:	e8bd4070 	pop	{r4, r5, r6, lr}
  422f90:	eafdd574 	b	398568 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  422f94:	00a66dec 	.word	0x00a66dec

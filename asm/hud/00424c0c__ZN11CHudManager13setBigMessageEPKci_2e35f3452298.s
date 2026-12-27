/* _ZN11CHudManager13setBigMessageEPKci
 * CHudManager::setBigMessage(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11906
 * Address: 0x00424c0c  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 11906
 * Status: analysis listing
 */

00424c0c <_ZN11CHudManager13setBigMessageEPKci>:
  424c0c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  424c10:	e59f40e8 	ldr	r4, [pc, #232]	; 424d00 <_ZN11CHudManager13setBigMessageEPKci+0xf4>
  424c14:	e59f50e8 	ldr	r5, [pc, #232]	; 424d04 <_ZN11CHudManager13setBigMessageEPKci+0xf8>
  424c18:	e1a08001 	mov	r8, r1
  424c1c:	e08f4004 	add	r4, pc, r4
  424c20:	e1a07002 	mov	r7, r2
  424c24:	e794a005 	ldr	sl, [r4, r5]
  424c28:	e59a3000 	ldr	r3, [sl]
  424c2c:	e3130001 	tst	r3, #1	; 0x1
  424c30:	0a00000c 	beq	424c68 <_ZN11CHudManager13setBigMessageEPKci+0x5c>
  424c34:	e59f60cc 	ldr	r6, [pc, #204]	; 424d08 <_ZN11CHudManager13setBigMessageEPKci+0xfc>
  424c38:	e7946006 	ldr	r6, [r4, r6]
  424c3c:	e5960004 	ldr	r0, [r6, #4]
  424c40:	e3500000 	cmp	r0, #0	; 0x0
  424c44:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  424c48:	e7945005 	ldr	r5, [r4, r5]
  424c4c:	e5953000 	ldr	r3, [r5]
  424c50:	e3130001 	tst	r3, #1	; 0x1
  424c54:	0a000018 	beq	424cbc <_ZN11CHudManager13setBigMessageEPKci+0xb0>
  424c58:	e1a01008 	mov	r1, r8
  424c5c:	e1a02007 	mov	r2, r7
  424c60:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  424c64:	ea0660b5 	b	5bcf40 <_ZN16InGameTextLayout13setBigMessageEPKci>
  424c68:	e1a0000a 	mov	r0, sl
  424c6c:	ebfd3091 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  424c70:	e3500000 	cmp	r0, #0	; 0x0
  424c74:	0affffee 	beq	424c34 <_ZN11CHudManager13setBigMessageEPKci+0x28>
  424c78:	e59f6088 	ldr	r6, [pc, #136]	; 424d08 <_ZN11CHudManager13setBigMessageEPKci+0xfc>
  424c7c:	e7949006 	ldr	r9, [r4, r6]
  424c80:	e1a00009 	mov	r0, r9
  424c84:	eb0654ef 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  424c88:	e1a0000a 	mov	r0, sl
  424c8c:	ebfd3137 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  424c90:	e59f3074 	ldr	r3, [pc, #116]	; 424d0c <_ZN11CHudManager13setBigMessageEPKci+0x100>
  424c94:	e1a00009 	mov	r0, r9
  424c98:	e7941003 	ldr	r1, [r4, r3]
  424c9c:	e59f306c 	ldr	r3, [pc, #108]	; 424d10 <_ZN11CHudManager13setBigMessageEPKci+0x104>
  424ca0:	e7942003 	ldr	r2, [r4, r3]
  424ca4:	ebfd2f5d 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  424ca8:	e7946006 	ldr	r6, [r4, r6]
  424cac:	e5960004 	ldr	r0, [r6, #4]
  424cb0:	e3500000 	cmp	r0, #0	; 0x0
  424cb4:	1affffe3 	bne	424c48 <_ZN11CHudManager13setBigMessageEPKci+0x3c>
  424cb8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  424cbc:	e1a00005 	mov	r0, r5
  424cc0:	ebfd307c 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  424cc4:	e3500000 	cmp	r0, #0	; 0x0
  424cc8:	05960004 	ldreq	r0, [r6, #4]
  424ccc:	0affffe1 	beq	424c58 <_ZN11CHudManager13setBigMessageEPKci+0x4c>
  424cd0:	e1a00006 	mov	r0, r6
  424cd4:	eb0654db 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  424cd8:	e1a00005 	mov	r0, r5
  424cdc:	ebfd3123 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  424ce0:	e59f3024 	ldr	r3, [pc, #36]	; 424d0c <_ZN11CHudManager13setBigMessageEPKci+0x100>
  424ce4:	e1a00006 	mov	r0, r6
  424ce8:	e7941003 	ldr	r1, [r4, r3]
  424cec:	e59f301c 	ldr	r3, [pc, #28]	; 424d10 <_ZN11CHudManager13setBigMessageEPKci+0x104>
  424cf0:	e7942003 	ldr	r2, [r4, r3]
  424cf4:	ebfd2f49 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  424cf8:	e5960004 	ldr	r0, [r6, #4]
  424cfc:	eaffffd5 	b	424c58 <_ZN11CHudManager13setBigMessageEPKci+0x4c>
  424d00:	00a60888 	.word	0x00a60888
  424d04:	00000fd4 	.word	0x00000fd4
  424d08:	00002a7c 	.word	0x00002a7c
  424d0c:	00003998 	.word	0x00003998
  424d10:	00001838 	.word	0x00001838

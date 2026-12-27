/* _ZN11CHudManager13setBigMessageEii
 * CHudManager::setBigMessage(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34839
 * Address: 0x00424b04  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 34839
 * Status: analysis listing
 */

00424b04 <_ZN11CHudManager13setBigMessageEii>:
  424b04:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  424b08:	e59f40e8 	ldr	r4, [pc, #232]	; 424bf8 <_ZN11CHudManager13setBigMessageEii+0xf4>
  424b0c:	e59f50e8 	ldr	r5, [pc, #232]	; 424bfc <_ZN11CHudManager13setBigMessageEii+0xf8>
  424b10:	e1a08001 	mov	r8, r1
  424b14:	e08f4004 	add	r4, pc, r4
  424b18:	e1a07002 	mov	r7, r2
  424b1c:	e794a005 	ldr	sl, [r4, r5]
  424b20:	e59a3000 	ldr	r3, [sl]
  424b24:	e3130001 	tst	r3, #1	; 0x1
  424b28:	0a00000c 	beq	424b60 <_ZN11CHudManager13setBigMessageEii+0x5c>
  424b2c:	e59f60cc 	ldr	r6, [pc, #204]	; 424c00 <_ZN11CHudManager13setBigMessageEii+0xfc>
  424b30:	e7946006 	ldr	r6, [r4, r6]
  424b34:	e5960004 	ldr	r0, [r6, #4]
  424b38:	e3500000 	cmp	r0, #0	; 0x0
  424b3c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  424b40:	e7945005 	ldr	r5, [r4, r5]
  424b44:	e5953000 	ldr	r3, [r5]
  424b48:	e3130001 	tst	r3, #1	; 0x1
  424b4c:	0a000018 	beq	424bb4 <_ZN11CHudManager13setBigMessageEii+0xb0>
  424b50:	e1a01008 	mov	r1, r8
  424b54:	e1a02007 	mov	r2, r7
  424b58:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  424b5c:	ea065f4a 	b	5bc88c <_ZN16InGameTextLayout18setMissionCompleteEii>
  424b60:	e1a0000a 	mov	r0, sl
  424b64:	ebfd30d3 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  424b68:	e3500000 	cmp	r0, #0	; 0x0
  424b6c:	0affffee 	beq	424b2c <_ZN11CHudManager13setBigMessageEii+0x28>
  424b70:	e59f6088 	ldr	r6, [pc, #136]	; 424c00 <_ZN11CHudManager13setBigMessageEii+0xfc>
  424b74:	e7949006 	ldr	r9, [r4, r6]
  424b78:	e1a00009 	mov	r0, r9
  424b7c:	eb065531 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  424b80:	e1a0000a 	mov	r0, sl
  424b84:	ebfd3179 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  424b88:	e59f3074 	ldr	r3, [pc, #116]	; 424c04 <_ZN11CHudManager13setBigMessageEii+0x100>
  424b8c:	e1a00009 	mov	r0, r9
  424b90:	e7941003 	ldr	r1, [r4, r3]
  424b94:	e59f306c 	ldr	r3, [pc, #108]	; 424c08 <_ZN11CHudManager13setBigMessageEii+0x104>
  424b98:	e7942003 	ldr	r2, [r4, r3]
  424b9c:	ebfd2f9f 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  424ba0:	e7946006 	ldr	r6, [r4, r6]
  424ba4:	e5960004 	ldr	r0, [r6, #4]
  424ba8:	e3500000 	cmp	r0, #0	; 0x0
  424bac:	1affffe3 	bne	424b40 <_ZN11CHudManager13setBigMessageEii+0x3c>
  424bb0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  424bb4:	e1a00005 	mov	r0, r5
  424bb8:	ebfd30be 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  424bbc:	e3500000 	cmp	r0, #0	; 0x0
  424bc0:	05960004 	ldreq	r0, [r6, #4]
  424bc4:	0affffe1 	beq	424b50 <_ZN11CHudManager13setBigMessageEii+0x4c>
  424bc8:	e1a00006 	mov	r0, r6
  424bcc:	eb06551d 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  424bd0:	e1a00005 	mov	r0, r5
  424bd4:	ebfd3165 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  424bd8:	e59f3024 	ldr	r3, [pc, #36]	; 424c04 <_ZN11CHudManager13setBigMessageEii+0x100>
  424bdc:	e1a00006 	mov	r0, r6
  424be0:	e7941003 	ldr	r1, [r4, r3]
  424be4:	e59f301c 	ldr	r3, [pc, #28]	; 424c08 <_ZN11CHudManager13setBigMessageEii+0x104>
  424be8:	e7942003 	ldr	r2, [r4, r3]
  424bec:	ebfd2f8b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  424bf0:	e5960004 	ldr	r0, [r6, #4]
  424bf4:	eaffffd5 	b	424b50 <_ZN11CHudManager13setBigMessageEii+0x4c>
  424bf8:	00a60990 	.word	0x00a60990
  424bfc:	00000fd4 	.word	0x00000fd4
  424c00:	00002a7c 	.word	0x00002a7c
  424c04:	00003998 	.word	0x00003998
  424c08:	00001838 	.word	0x00001838

/* _ZN11CHudManager10setMessageEii
 * CHudManager::setMessage(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5709
 * Address: 0x00424d14  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 5709
 * Status: analysis listing
 */

00424d14 <_ZN11CHudManager10setMessageEii>:
  424d14:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  424d18:	e59f40e8 	ldr	r4, [pc, #232]	; 424e08 <_ZN11CHudManager10setMessageEii+0xf4>
  424d1c:	e59f50e8 	ldr	r5, [pc, #232]	; 424e0c <_ZN11CHudManager10setMessageEii+0xf8>
  424d20:	e1a08001 	mov	r8, r1
  424d24:	e08f4004 	add	r4, pc, r4
  424d28:	e1a07002 	mov	r7, r2
  424d2c:	e794a005 	ldr	sl, [r4, r5]
  424d30:	e59a3000 	ldr	r3, [sl]
  424d34:	e3130001 	tst	r3, #1	; 0x1
  424d38:	0a00000c 	beq	424d70 <_ZN11CHudManager10setMessageEii+0x5c>
  424d3c:	e59f60cc 	ldr	r6, [pc, #204]	; 424e10 <_ZN11CHudManager10setMessageEii+0xfc>
  424d40:	e7946006 	ldr	r6, [r4, r6]
  424d44:	e5960004 	ldr	r0, [r6, #4]
  424d48:	e3500000 	cmp	r0, #0	; 0x0
  424d4c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  424d50:	e7945005 	ldr	r5, [r4, r5]
  424d54:	e5953000 	ldr	r3, [r5]
  424d58:	e3130001 	tst	r3, #1	; 0x1
  424d5c:	0a000018 	beq	424dc4 <_ZN11CHudManager10setMessageEii+0xb0>
  424d60:	e1a01008 	mov	r1, r8
  424d64:	e1a02007 	mov	r2, r7
  424d68:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  424d6c:	ea06609f 	b	5bcff0 <_ZN16InGameTextLayout12setObjectiveEii>
  424d70:	e1a0000a 	mov	r0, sl
  424d74:	ebfd304f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  424d78:	e3500000 	cmp	r0, #0	; 0x0
  424d7c:	0affffee 	beq	424d3c <_ZN11CHudManager10setMessageEii+0x28>
  424d80:	e59f6088 	ldr	r6, [pc, #136]	; 424e10 <_ZN11CHudManager10setMessageEii+0xfc>
  424d84:	e7949006 	ldr	r9, [r4, r6]
  424d88:	e1a00009 	mov	r0, r9
  424d8c:	eb0654ad 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  424d90:	e1a0000a 	mov	r0, sl
  424d94:	ebfd30f5 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  424d98:	e59f3074 	ldr	r3, [pc, #116]	; 424e14 <_ZN11CHudManager10setMessageEii+0x100>
  424d9c:	e1a00009 	mov	r0, r9
  424da0:	e7941003 	ldr	r1, [r4, r3]
  424da4:	e59f306c 	ldr	r3, [pc, #108]	; 424e18 <_ZN11CHudManager10setMessageEii+0x104>
  424da8:	e7942003 	ldr	r2, [r4, r3]
  424dac:	ebfd2f1b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  424db0:	e7946006 	ldr	r6, [r4, r6]
  424db4:	e5960004 	ldr	r0, [r6, #4]
  424db8:	e3500000 	cmp	r0, #0	; 0x0
  424dbc:	1affffe3 	bne	424d50 <_ZN11CHudManager10setMessageEii+0x3c>
  424dc0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  424dc4:	e1a00005 	mov	r0, r5
  424dc8:	ebfd303a 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  424dcc:	e3500000 	cmp	r0, #0	; 0x0
  424dd0:	05960004 	ldreq	r0, [r6, #4]
  424dd4:	0affffe1 	beq	424d60 <_ZN11CHudManager10setMessageEii+0x4c>
  424dd8:	e1a00006 	mov	r0, r6
  424ddc:	eb065499 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  424de0:	e1a00005 	mov	r0, r5
  424de4:	ebfd30e1 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  424de8:	e59f3024 	ldr	r3, [pc, #36]	; 424e14 <_ZN11CHudManager10setMessageEii+0x100>
  424dec:	e1a00006 	mov	r0, r6
  424df0:	e7941003 	ldr	r1, [r4, r3]
  424df4:	e59f301c 	ldr	r3, [pc, #28]	; 424e18 <_ZN11CHudManager10setMessageEii+0x104>
  424df8:	e7942003 	ldr	r2, [r4, r3]
  424dfc:	ebfd2f07 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  424e00:	e5960004 	ldr	r0, [r6, #4]
  424e04:	eaffffd5 	b	424d60 <_ZN11CHudManager10setMessageEii+0x4c>
  424e08:	00a60780 	.word	0x00a60780
  424e0c:	00000fd4 	.word	0x00000fd4
  424e10:	00002a7c 	.word	0x00002a7c
  424e14:	00003998 	.word	0x00003998
  424e18:	00001838 	.word	0x00001838

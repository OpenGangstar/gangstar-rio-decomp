/* _ZN11CHudManager15setMissionTitleEi
 * CHudManager::setMissionTitle(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8564
 * Address: 0x00424e1c  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 8564
 * Status: analysis listing
 */

00424e1c <_ZN11CHudManager15setMissionTitleEi>:
  424e1c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  424e20:	e59f40e0 	ldr	r4, [pc, #224]	; 424f08 <_ZN11CHudManager15setMissionTitleEi+0xec>
  424e24:	e59f50e0 	ldr	r5, [pc, #224]	; 424f0c <_ZN11CHudManager15setMissionTitleEi+0xf0>
  424e28:	e1a07001 	mov	r7, r1
  424e2c:	e08f4004 	add	r4, pc, r4
  424e30:	e7948005 	ldr	r8, [r4, r5]
  424e34:	e5983000 	ldr	r3, [r8]
  424e38:	e3130001 	tst	r3, #1	; 0x1
  424e3c:	0a00000b 	beq	424e70 <_ZN11CHudManager15setMissionTitleEi+0x54>
  424e40:	e59f60c8 	ldr	r6, [pc, #200]	; 424f10 <_ZN11CHudManager15setMissionTitleEi+0xf4>
  424e44:	e7946006 	ldr	r6, [r4, r6]
  424e48:	e5960004 	ldr	r0, [r6, #4]
  424e4c:	e3500000 	cmp	r0, #0	; 0x0
  424e50:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  424e54:	e7945005 	ldr	r5, [r4, r5]
  424e58:	e5953000 	ldr	r3, [r5]
  424e5c:	e3130001 	tst	r3, #1	; 0x1
  424e60:	0a000017 	beq	424ec4 <_ZN11CHudManager15setMissionTitleEi+0xa8>
  424e64:	e1a01007 	mov	r1, r7
  424e68:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  424e6c:	ea0660b1 	b	5bd138 <_ZN16InGameTextLayout15setMissionTitleEi>
  424e70:	e1a00008 	mov	r0, r8
  424e74:	ebfd300f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  424e78:	e3500000 	cmp	r0, #0	; 0x0
  424e7c:	0affffef 	beq	424e40 <_ZN11CHudManager15setMissionTitleEi+0x24>
  424e80:	e59f6088 	ldr	r6, [pc, #136]	; 424f10 <_ZN11CHudManager15setMissionTitleEi+0xf4>
  424e84:	e794a006 	ldr	sl, [r4, r6]
  424e88:	e1a0000a 	mov	r0, sl
  424e8c:	eb06546d 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  424e90:	e1a00008 	mov	r0, r8
  424e94:	ebfd30b5 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  424e98:	e59f3074 	ldr	r3, [pc, #116]	; 424f14 <_ZN11CHudManager15setMissionTitleEi+0xf8>
  424e9c:	e1a0000a 	mov	r0, sl
  424ea0:	e7941003 	ldr	r1, [r4, r3]
  424ea4:	e59f306c 	ldr	r3, [pc, #108]	; 424f18 <_ZN11CHudManager15setMissionTitleEi+0xfc>
  424ea8:	e7942003 	ldr	r2, [r4, r3]
  424eac:	ebfd2edb 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  424eb0:	e7946006 	ldr	r6, [r4, r6]
  424eb4:	e5960004 	ldr	r0, [r6, #4]
  424eb8:	e3500000 	cmp	r0, #0	; 0x0
  424ebc:	1affffe4 	bne	424e54 <_ZN11CHudManager15setMissionTitleEi+0x38>
  424ec0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  424ec4:	e1a00005 	mov	r0, r5
  424ec8:	ebfd2ffa 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  424ecc:	e3500000 	cmp	r0, #0	; 0x0
  424ed0:	05960004 	ldreq	r0, [r6, #4]
  424ed4:	0affffe2 	beq	424e64 <_ZN11CHudManager15setMissionTitleEi+0x48>
  424ed8:	e1a00006 	mov	r0, r6
  424edc:	eb065459 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  424ee0:	e1a00005 	mov	r0, r5
  424ee4:	ebfd30a1 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  424ee8:	e59f3024 	ldr	r3, [pc, #36]	; 424f14 <_ZN11CHudManager15setMissionTitleEi+0xf8>
  424eec:	e1a00006 	mov	r0, r6
  424ef0:	e7941003 	ldr	r1, [r4, r3]
  424ef4:	e59f301c 	ldr	r3, [pc, #28]	; 424f18 <_ZN11CHudManager15setMissionTitleEi+0xfc>
  424ef8:	e7942003 	ldr	r2, [r4, r3]
  424efc:	ebfd2ec7 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  424f00:	e5960004 	ldr	r0, [r6, #4]
  424f04:	eaffffd6 	b	424e64 <_ZN11CHudManager15setMissionTitleEi+0x48>
  424f08:	00a60678 	.word	0x00a60678
  424f0c:	00000fd4 	.word	0x00000fd4
  424f10:	00002a7c 	.word	0x00002a7c
  424f14:	00003998 	.word	0x00003998
  424f18:	00001838 	.word	0x00001838

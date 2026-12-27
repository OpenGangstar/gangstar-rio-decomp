/* _ZN13ScriptManager11hideCarNameEv
 * ScriptManager::hideCarName()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34746
 * Address: 0x00557c00  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 34746
 * Status: analysis listing
 */

00557c00 <_ZN13ScriptManager11hideCarNameEv>:
  557c00:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  557c04:	e59f4090 	ldr	r4, [pc, #144]	; 557c9c <_ZN13ScriptManager11hideCarNameEv+0x9c>
  557c08:	e59f3090 	ldr	r3, [pc, #144]	; 557ca0 <_ZN13ScriptManager11hideCarNameEv+0xa0>
  557c0c:	e08f4004 	add	r4, pc, r4
  557c10:	e7946003 	ldr	r6, [r4, r3]
  557c14:	e5963000 	ldr	r3, [r6]
  557c18:	e3130001 	tst	r3, #1	; 0x1
  557c1c:	0a000009 	beq	557c48 <_ZN13ScriptManager11hideCarNameEv+0x48>
  557c20:	e59f507c 	ldr	r5, [pc, #124]	; 557ca4 <_ZN13ScriptManager11hideCarNameEv+0xa4>
  557c24:	e7943005 	ldr	r3, [r4, r5]
  557c28:	e5933004 	ldr	r3, [r3, #4]
  557c2c:	e3530000 	cmp	r3, #0	; 0x0
  557c30:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  557c34:	ebf8e374 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  557c38:	e3e01000 	mvn	r1, #0	; 0x0
  557c3c:	e5900004 	ldr	r0, [r0, #4]
  557c40:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  557c44:	ea01958d 	b	5bd280 <_ZN16InGameTextLayout10setCarNameEi>
  557c48:	e1a00006 	mov	r0, r6
  557c4c:	ebf86499 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  557c50:	e3500000 	cmp	r0, #0	; 0x0
  557c54:	0afffff1 	beq	557c20 <_ZN13ScriptManager11hideCarNameEv+0x20>
  557c58:	e59f5044 	ldr	r5, [pc, #68]	; 557ca4 <_ZN13ScriptManager11hideCarNameEv+0xa4>
  557c5c:	e7947005 	ldr	r7, [r4, r5]
  557c60:	e1a00007 	mov	r0, r7
  557c64:	eb0188f7 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  557c68:	e1a00006 	mov	r0, r6
  557c6c:	ebf8653f 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  557c70:	e59f3030 	ldr	r3, [pc, #48]	; 557ca8 <_ZN13ScriptManager11hideCarNameEv+0xa8>
  557c74:	e1a00007 	mov	r0, r7
  557c78:	e7941003 	ldr	r1, [r4, r3]
  557c7c:	e59f3028 	ldr	r3, [pc, #40]	; 557cac <_ZN13ScriptManager11hideCarNameEv+0xac>
  557c80:	e7942003 	ldr	r2, [r4, r3]
  557c84:	ebf86365 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  557c88:	e7943005 	ldr	r3, [r4, r5]
  557c8c:	e5933004 	ldr	r3, [r3, #4]
  557c90:	e3530000 	cmp	r3, #0	; 0x0
  557c94:	1affffe6 	bne	557c34 <_ZN13ScriptManager11hideCarNameEv+0x34>
  557c98:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  557c9c:	0092d898 	.word	0x0092d898
  557ca0:	00000fd4 	.word	0x00000fd4
  557ca4:	00002a7c 	.word	0x00002a7c
  557ca8:	00003998 	.word	0x00003998
  557cac:	00001838 	.word	0x00001838

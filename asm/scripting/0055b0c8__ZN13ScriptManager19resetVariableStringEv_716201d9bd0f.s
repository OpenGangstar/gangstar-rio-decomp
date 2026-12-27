/* _ZN13ScriptManager19resetVariableStringEv
 * ScriptManager::resetVariableString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33241
 * Address: 0x0055b0c8  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 33241
 * Status: analysis listing
 */

0055b0c8 <_ZN13ScriptManager19resetVariableStringEv>:
  55b0c8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  55b0cc:	e59f40a8 	ldr	r4, [pc, #168]	; 55b17c <_ZN13ScriptManager19resetVariableStringEv+0xb4>
  55b0d0:	e3e03000 	mvn	r3, #0	; 0x0
  55b0d4:	e5803720 	str	r3, [r0, #1824]
  55b0d8:	e5803824 	str	r3, [r0, #2084]
  55b0dc:	e08f4004 	add	r4, pc, r4
  55b0e0:	e59f3098 	ldr	r3, [pc, #152]	; 55b180 <_ZN13ScriptManager19resetVariableStringEv+0xb8>
  55b0e4:	e7946003 	ldr	r6, [r4, r3]
  55b0e8:	e3a03000 	mov	r3, #0	; 0x0
  55b0ec:	e580371c 	str	r3, [r0, #1820]
  55b0f0:	e5963000 	ldr	r3, [r6]
  55b0f4:	e3130001 	tst	r3, #1	; 0x1
  55b0f8:	0a00000a 	beq	55b128 <_ZN13ScriptManager19resetVariableStringEv+0x60>
  55b0fc:	e59f5080 	ldr	r5, [pc, #128]	; 55b184 <_ZN13ScriptManager19resetVariableStringEv+0xbc>
  55b100:	e7943005 	ldr	r3, [r4, r5]
  55b104:	e5933004 	ldr	r3, [r3, #4]
  55b108:	e3530000 	cmp	r3, #0	; 0x0
  55b10c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  55b110:	ebf8d63d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  55b114:	e59f106c 	ldr	r1, [pc, #108]	; 55b188 <_ZN13ScriptManager19resetVariableStringEv+0xc0>
  55b118:	e08f1001 	add	r1, pc, r1
  55b11c:	e5900004 	ldr	r0, [r0, #4]
  55b120:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  55b124:	ea018a1b 	b	5bd998 <_ZN16InGameTextLayout15setRacePositionEPKc>
  55b128:	e1a00006 	mov	r0, r6
  55b12c:	ebf85761 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  55b130:	e3500000 	cmp	r0, #0	; 0x0
  55b134:	0afffff0 	beq	55b0fc <_ZN13ScriptManager19resetVariableStringEv+0x34>
  55b138:	e59f5044 	ldr	r5, [pc, #68]	; 55b184 <_ZN13ScriptManager19resetVariableStringEv+0xbc>
  55b13c:	e7947005 	ldr	r7, [r4, r5]
  55b140:	e1a00007 	mov	r0, r7
  55b144:	eb017bbf 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  55b148:	e1a00006 	mov	r0, r6
  55b14c:	ebf85807 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  55b150:	e59f3034 	ldr	r3, [pc, #52]	; 55b18c <_ZN13ScriptManager19resetVariableStringEv+0xc4>
  55b154:	e1a00007 	mov	r0, r7
  55b158:	e7941003 	ldr	r1, [r4, r3]
  55b15c:	e59f302c 	ldr	r3, [pc, #44]	; 55b190 <_ZN13ScriptManager19resetVariableStringEv+0xc8>
  55b160:	e7942003 	ldr	r2, [r4, r3]
  55b164:	ebf8562d 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  55b168:	e7943005 	ldr	r3, [r4, r5]
  55b16c:	e5933004 	ldr	r3, [r3, #4]
  55b170:	e3530000 	cmp	r3, #0	; 0x0
  55b174:	1affffe5 	bne	55b110 <_ZN13ScriptManager19resetVariableStringEv+0x48>
  55b178:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  55b17c:	0092a3c8 	.word	0x0092a3c8
  55b180:	00000fd4 	.word	0x00000fd4
  55b184:	00002a7c 	.word	0x00002a7c
  55b188:	008193cc 	.word	0x008193cc
  55b18c:	00003998 	.word	0x00003998
  55b190:	00001838 	.word	0x00001838

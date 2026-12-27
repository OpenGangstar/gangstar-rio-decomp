/* _ZN13ScriptManager13unloadScriptsEv
 * ScriptManager::unloadScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28579
 * Address: 0x005541cc  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 28579
 * Status: analysis listing
 */

005541cc <_ZN13ScriptManager13unloadScriptsEv>:
  5541cc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5541d0:	e3a0a000 	mov	sl, #0	; 0x0
  5541d4:	e2806e45 	add	r6, r0, #1104	; 0x450
  5541d8:	e1a09000 	mov	r9, r0
  5541dc:	e1a0800a 	mov	r8, sl
  5541e0:	e2866008 	add	r6, r6, #8	; 0x8
  5541e4:	e4960004 	ldr	r0, [r6], #4
  5541e8:	e3500000 	cmp	r0, #0	; 0x0
  5541ec:	0a000016 	beq	55424c <_ZN13ScriptManager13unloadScriptsEv+0x80>
  5541f0:	e5963014 	ldr	r3, [r6, #20]
  5541f4:	e3530000 	cmp	r3, #0	; 0x0
  5541f8:	da000011 	ble	554244 <_ZN13ScriptManager13unloadScriptsEv+0x78>
  5541fc:	e3a04000 	mov	r4, #0	; 0x0
  554200:	ea000000 	b	554208 <_ZN13ScriptManager13unloadScriptsEv+0x3c>
  554204:	e5160004 	ldr	r0, [r6, #-4]
  554208:	e7905104 	ldr	r5, [r0, r4, lsl #2]
  55420c:	e0807104 	add	r7, r0, r4, lsl #2
  554210:	e2844001 	add	r4, r4, #1	; 0x1
  554214:	e2550000 	subs	r0, r5, #0	; 0x0
  554218:	0a000002 	beq	554228 <_ZN13ScriptManager13unloadScriptsEv+0x5c>
  55421c:	ebfcb9fd 	bl	482a18 <_ZN6ScriptD1Ev>
  554220:	e1a00005 	mov	r0, r5
  554224:	ebf8e10e 	bl	38c664 <_ZdlPv>
  554228:	e5878000 	str	r8, [r7]
  55422c:	e5963014 	ldr	r3, [r6, #20]
  554230:	e1530004 	cmp	r3, r4
  554234:	cafffff2 	bgt	554204 <_ZN13ScriptManager13unloadScriptsEv+0x38>
  554238:	e5160004 	ldr	r0, [r6, #-4]
  55423c:	e3500000 	cmp	r0, #0	; 0x0
  554240:	0a000000 	beq	554248 <_ZN13ScriptManager13unloadScriptsEv+0x7c>
  554244:	ebf8e108 	bl	38c66c <_ZdaPv>
  554248:	e5068004 	str	r8, [r6, #-4]
  55424c:	e28aa001 	add	sl, sl, #1	; 0x1
  554250:	e5868008 	str	r8, [r6, #8]
  554254:	e35a0003 	cmp	sl, #3	; 0x3
  554258:	e5868014 	str	r8, [r6, #20]
  55425c:	1affffe0 	bne	5541e4 <_ZN13ScriptManager13unloadScriptsEv+0x18>
  554260:	e5990538 	ldr	r0, [r9, #1336]
  554264:	e3500000 	cmp	r0, #0	; 0x0
  554268:	0a000000 	beq	554270 <_ZN13ScriptManager13unloadScriptsEv+0xa4>
  55426c:	ebf8e0fe 	bl	38c66c <_ZdaPv>
  554270:	e3a03000 	mov	r3, #0	; 0x0
  554274:	e5893538 	str	r3, [r9, #1336]
  554278:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

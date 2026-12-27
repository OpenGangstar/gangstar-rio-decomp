/* _ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE
 * ScriptManager::getScriptFromName(char const*, Script::eType) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31031
 * Address: 0x00556734  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 31031
 * Status: analysis listing
 */

00556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>:
  556734:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  556738:	e1a05000 	mov	r5, r0
  55673c:	e2827f47 	add	r7, r2, #284	; 0x11c
  556740:	e3a0000f 	mov	r0, #15	; 0xf
  556744:	e1a06002 	mov	r6, r2
  556748:	e1a08001 	mov	r8, r1
  55674c:	ebf86ec5 	bl	372268 <_ZN3glf21AndroidSetClearFramesEi>
  556750:	e7953107 	ldr	r3, [r5, r7, lsl #2]
  556754:	e3530000 	cmp	r3, #0	; 0x0
  556758:	da000016 	ble	5567b8 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE+0x84>
  55675c:	e2866f45 	add	r6, r6, #276	; 0x114
  556760:	e3a04000 	mov	r4, #0	; 0x0
  556764:	e2866002 	add	r6, r6, #2	; 0x2
  556768:	ea000002 	b	556778 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE+0x44>
  55676c:	e7953107 	ldr	r3, [r5, r7, lsl #2]
  556770:	e1530004 	cmp	r3, r4
  556774:	da00000f 	ble	5567b8 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE+0x84>
  556778:	e7953106 	ldr	r3, [r5, r6, lsl #2]
  55677c:	e1a00005 	mov	r0, r5
  556780:	e1a0a104 	lsl	sl, r4, #2
  556784:	e7931104 	ldr	r1, [r3, r4, lsl #2]
  556788:	e2844001 	add	r4, r4, #1	; 0x1
  55678c:	eb00122b 	bl	55b040 <_ZNK13ScriptManager13getScriptNameEPK6Script>
  556790:	e1a01008 	mov	r1, r8
  556794:	ebf868a7 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  556798:	e3500000 	cmp	r0, #0	; 0x0
  55679c:	1afffff2 	bne	55676c <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE+0x38>
  5567a0:	e59f3018 	ldr	r3, [pc, #24]	; 5567c0 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE+0x8c>
  5567a4:	e79f3003 	ldr	r3, [pc, r3]
  5567a8:	e5838000 	str	r8, [r3]
  5567ac:	e7953106 	ldr	r3, [r5, r6, lsl #2]
  5567b0:	e793000a 	ldr	r0, [r3, sl]
  5567b4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5567b8:	e3a00000 	mov	r0, #0	; 0x0
  5567bc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5567c0:	00930a3c 	.word	0x00930a3c

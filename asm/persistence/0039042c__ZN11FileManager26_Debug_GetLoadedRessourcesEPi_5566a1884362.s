/* _ZN11FileManager26_Debug_GetLoadedRessourcesEPi
 * FileManager::_Debug_GetLoadedRessources(int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16574
 * Address: 0x0039042c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 16574
 * Status: analysis listing
 */

0039042c <_ZN11FileManager26_Debug_GetLoadedRessourcesEPi>:
  39042c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  390430:	e5902000 	ldr	r2, [r0]
  390434:	e1a03000 	mov	r3, r0
  390438:	e5924000 	ldr	r4, [r2]
  39043c:	e3540000 	cmp	r4, #0	; 0x0
  390440:	d3a00000 	movle	r0, #0	; 0x0
  390444:	da00000c 	ble	39047c <_ZN11FileManager26_Debug_GetLoadedRessourcesEPi+0x50>
  390448:	e3a02000 	mov	r2, #0	; 0x0
  39044c:	e1a00002 	mov	r0, r2
  390450:	e593c008 	ldr	ip, [r3, #8]
  390454:	e08cc202 	add	ip, ip, r2, lsl #4
  390458:	e5dcc00c 	ldrb	ip, [ip, #12]
  39045c:	e35c0000 	cmp	ip, #0	; 0x0
  390460:	17812100 	strne	r2, [r1, r0, lsl #2]
  390464:	e2822001 	add	r2, r2, #1	; 0x1
  390468:	12800001 	addne	r0, r0, #1	; 0x1
  39046c:	1593c000 	ldrne	ip, [r3]
  390470:	159c4000 	ldrne	r4, [ip]
  390474:	e1520004 	cmp	r2, r4
  390478:	bafffff4 	blt	390450 <_ZN11FileManager26_Debug_GetLoadedRessourcesEPi+0x24>
  39047c:	e8bd0010 	pop	{r4}
  390480:	e12fff1e 	bx	lr

/* _ZN9MenuFlashC2ER7MenuMgrPKcS3_
 * MenuFlash::MenuFlash(MenuMgr&, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13550
 * Address: 0x005b94ac  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13550
 * Status: analysis listing
 */

005b94ac <_ZN9MenuFlashC2ER7MenuMgrPKcS3_>:
  5b94ac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5b94b0:	e59f4048 	ldr	r4, [pc, #72]	; 5b9500 <_ZN9MenuFlashC2ER7MenuMgrPKcS3_+0x54>
  5b94b4:	e1a05000 	mov	r5, r0
  5b94b8:	e1a06001 	mov	r6, r1
  5b94bc:	e1a08002 	mov	r8, r2
  5b94c0:	e1a07003 	mov	r7, r3
  5b94c4:	eb11880b 	bl	a1b4f8 <_ZN7gameswf7FlashFXC2Ev>
  5b94c8:	e59fc034 	ldr	ip, [pc, #52]	; 5b9504 <_ZN9MenuFlashC2ER7MenuMgrPKcS3_+0x58>
  5b94cc:	e08f4004 	add	r4, pc, r4
  5b94d0:	e5856110 	str	r6, [r5, #272]
  5b94d4:	e1a01008 	mov	r1, r8
  5b94d8:	e1a02007 	mov	r2, r7
  5b94dc:	e794c00c 	ldr	ip, [r4, ip]
  5b94e0:	e1a00005 	mov	r0, r5
  5b94e4:	e28c3070 	add	r3, ip, #112	; 0x70
  5b94e8:	e28cc008 	add	ip, ip, #8	; 0x8
  5b94ec:	e58530ec 	str	r3, [r5, #236]
  5b94f0:	e585c000 	str	ip, [r5]
  5b94f4:	eb00009d 	bl	5b9770 <_ZN9MenuFlash4LoadEPKcS1_>
  5b94f8:	e1a00005 	mov	r0, r5
  5b94fc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5b9500:	008cbfd8 	.word	0x008cbfd8
  5b9504:	0000189c 	.word	0x0000189c

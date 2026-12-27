/* _ZN9MenuFlashC1ER7MenuMgrPKcS3_
 * MenuFlash::MenuFlash(MenuMgr&, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2253
 * Address: 0x005b9508  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2253
 * Status: analysis listing
 */

005b9508 <_ZN9MenuFlashC1ER7MenuMgrPKcS3_>:
  5b9508:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5b950c:	e59f4048 	ldr	r4, [pc, #72]	; 5b955c <_ZN9MenuFlashC1ER7MenuMgrPKcS3_+0x54>
  5b9510:	e1a05000 	mov	r5, r0
  5b9514:	e1a06001 	mov	r6, r1
  5b9518:	e1a08002 	mov	r8, r2
  5b951c:	e1a07003 	mov	r7, r3
  5b9520:	eb1187f4 	bl	a1b4f8 <_ZN7gameswf7FlashFXC2Ev>
  5b9524:	e59fc034 	ldr	ip, [pc, #52]	; 5b9560 <_ZN9MenuFlashC1ER7MenuMgrPKcS3_+0x58>
  5b9528:	e08f4004 	add	r4, pc, r4
  5b952c:	e5856110 	str	r6, [r5, #272]
  5b9530:	e1a01008 	mov	r1, r8
  5b9534:	e1a02007 	mov	r2, r7
  5b9538:	e794c00c 	ldr	ip, [r4, ip]
  5b953c:	e1a00005 	mov	r0, r5
  5b9540:	e28c3070 	add	r3, ip, #112	; 0x70
  5b9544:	e28cc008 	add	ip, ip, #8	; 0x8
  5b9548:	e58530ec 	str	r3, [r5, #236]
  5b954c:	e585c000 	str	ip, [r5]
  5b9550:	eb000086 	bl	5b9770 <_ZN9MenuFlash4LoadEPKcS1_>
  5b9554:	e1a00005 	mov	r0, r5
  5b9558:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5b955c:	008cbf7c 	.word	0x008cbf7c
  5b9560:	0000189c 	.word	0x0000189c

/* _ZN9MenuFlashD2Ev
 * MenuFlash::~MenuFlash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4066
 * Address: 0x005b96bc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4066
 * Status: analysis listing
 */

005b96bc <_ZN9MenuFlashD2Ev>:
  5b96bc:	e59f2034 	ldr	r2, [pc, #52]	; 5b96f8 <_ZN9MenuFlashD2Ev+0x3c>
  5b96c0:	e59f3034 	ldr	r3, [pc, #52]	; 5b96fc <_ZN9MenuFlashD2Ev+0x40>
  5b96c4:	e08f2002 	add	r2, pc, r2
  5b96c8:	e92d4010 	push	{r4, lr}
  5b96cc:	e7923003 	ldr	r3, [r2, r3]
  5b96d0:	e1a04000 	mov	r4, r0
  5b96d4:	e2832070 	add	r2, r3, #112	; 0x70
  5b96d8:	e2833008 	add	r3, r3, #8	; 0x8
  5b96dc:	e58020ec 	str	r2, [r0, #236]
  5b96e0:	e5803000 	str	r3, [r0]
  5b96e4:	eb00002f 	bl	5b97a8 <_ZN9MenuFlash6UnloadEv>
  5b96e8:	e1a00004 	mov	r0, r4
  5b96ec:	ebffff12 	bl	5b933c <_ZN7gameswf7FlashFXD2Ev>
  5b96f0:	e1a00004 	mov	r0, r4
  5b96f4:	e8bd8010 	pop	{r4, pc}
  5b96f8:	008cbde0 	.word	0x008cbde0
  5b96fc:	0000189c 	.word	0x0000189c

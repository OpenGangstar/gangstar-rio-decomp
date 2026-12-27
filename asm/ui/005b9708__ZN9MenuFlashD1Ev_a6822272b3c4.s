/* _ZN9MenuFlashD1Ev
 * MenuFlash::~MenuFlash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19945
 * Address: 0x005b9708  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19945
 * Status: analysis listing
 */

005b9708 <_ZN9MenuFlashD1Ev>:
  5b9708:	e59f2034 	ldr	r2, [pc, #52]	; 5b9744 <_ZN9MenuFlashD1Ev+0x3c>
  5b970c:	e59f3034 	ldr	r3, [pc, #52]	; 5b9748 <_ZN9MenuFlashD1Ev+0x40>
  5b9710:	e08f2002 	add	r2, pc, r2
  5b9714:	e92d4010 	push	{r4, lr}
  5b9718:	e7923003 	ldr	r3, [r2, r3]
  5b971c:	e1a04000 	mov	r4, r0
  5b9720:	e2832070 	add	r2, r3, #112	; 0x70
  5b9724:	e2833008 	add	r3, r3, #8	; 0x8
  5b9728:	e58020ec 	str	r2, [r0, #236]
  5b972c:	e5803000 	str	r3, [r0]
  5b9730:	eb00001c 	bl	5b97a8 <_ZN9MenuFlash6UnloadEv>
  5b9734:	e1a00004 	mov	r0, r4
  5b9738:	ebfffeff 	bl	5b933c <_ZN7gameswf7FlashFXD2Ev>
  5b973c:	e1a00004 	mov	r0, r4
  5b9740:	e8bd8010 	pop	{r4, pc}
  5b9744:	008cbd94 	.word	0x008cbd94
  5b9748:	0000189c 	.word	0x0000189c

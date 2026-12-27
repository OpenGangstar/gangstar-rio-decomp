/* _ZN23CLowResCitySceneManagerD1Ev
 * CLowResCitySceneManager::~CLowResCitySceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24468
 * Address: 0x004956fc  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24468
 * Status: analysis listing
 */

004956fc <_ZN23CLowResCitySceneManagerD1Ev>:
  4956fc:	e92d4070 	push	{r4, r5, r6, lr}
  495700:	e59f5050 	ldr	r5, [pc, #80]	; 495758 <_ZN23CLowResCitySceneManagerD1Ev+0x5c>
  495704:	e59f3050 	ldr	r3, [pc, #80]	; 49575c <_ZN23CLowResCitySceneManagerD1Ev+0x60>
  495708:	e1a04000 	mov	r4, r0
  49570c:	e08f5005 	add	r5, pc, r5
  495710:	e5900170 	ldr	r0, [r0, #368]
  495714:	e7953003 	ldr	r3, [r5, r3]
  495718:	e3500000 	cmp	r0, #0	; 0x0
  49571c:	e28320bc 	add	r2, r3, #188	; 0xbc
  495720:	e5842184 	str	r2, [r4, #388]
  495724:	e2832010 	add	r2, r3, #16	; 0x10
  495728:	e283309c 	add	r3, r3, #156	; 0x9c
  49572c:	e5842000 	str	r2, [r4]
  495730:	e5843180 	str	r3, [r4, #384]
  495734:	0a000000 	beq	49573c <_ZN23CLowResCitySceneManagerD1Ev+0x40>
  495738:	ebfbdb6f 	bl	38c4fc <_Z10GlitchFreePv>
  49573c:	e59f101c 	ldr	r1, [pc, #28]	; 495760 <_ZN23CLowResCitySceneManagerD1Ev+0x64>
  495740:	e1a00004 	mov	r0, r4
  495744:	e7951001 	ldr	r1, [r5, r1]
  495748:	e2811004 	add	r1, r1, #4	; 0x4
  49574c:	ebff59cb 	bl	46be80 <_ZN19CCustomSceneManagerD2Ev>
  495750:	e1a00004 	mov	r0, r4
  495754:	e8bd8070 	pop	{r4, r5, r6, pc}
  495758:	009efd98 	.word	0x009efd98
  49575c:	00002aa8 	.word	0x00002aa8
  495760:	00004778 	.word	0x00004778

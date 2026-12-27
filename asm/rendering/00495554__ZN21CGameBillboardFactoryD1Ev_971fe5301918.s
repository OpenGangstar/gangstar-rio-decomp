/* _ZN21CGameBillboardFactoryD1Ev
 * CGameBillboardFactory::~CGameBillboardFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 537
 * Address: 0x00495554  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameBillboardFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 537
 * Status: analysis listing
 */

00495554 <_ZN21CGameBillboardFactoryD1Ev>:
  495554:	e59f3024 	ldr	r3, [pc, #36]	; 495580 <_ZN21CGameBillboardFactoryD1Ev+0x2c>
  495558:	e59f2024 	ldr	r2, [pc, #36]	; 495584 <_ZN21CGameBillboardFactoryD1Ev+0x30>
  49555c:	e08f3003 	add	r3, pc, r3
  495560:	e92d4010 	push	{r4, lr}
  495564:	e7932002 	ldr	r2, [r3, r2]
  495568:	e1a04000 	mov	r4, r0
  49556c:	e2822008 	add	r2, r2, #8	; 0x8
  495570:	e5802000 	str	r2, [r0]
  495574:	eb0de478 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  495578:	e1a00004 	mov	r0, r4
  49557c:	e8bd8010 	pop	{r4, pc}
  495580:	009eff48 	.word	0x009eff48
  495584:	00002358 	.word	0x00002358

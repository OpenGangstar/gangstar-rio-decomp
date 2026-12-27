/* _ZN21CGameBillboardFactory11createSceneERKN6glitch7collada16CColladaDatabaseE
 * CGameBillboardFactory::createScene(glitch::collada::CColladaDatabase const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34940
 * Address: 0x00455558  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameBillboardFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34940
 * Status: analysis listing
 */

00455558 <_ZN21CGameBillboardFactory11createSceneERKN6glitch7collada16CColladaDatabaseE>:
  455558:	e59f1058 	ldr	r1, [pc, #88]	; 4555b8 <_ZN21CGameBillboardFactory11createSceneERKN6glitch7collada16CColladaDatabaseE+0x60>
  45555c:	e3a03001 	mov	r3, #1	; 0x1
  455560:	e92d4070 	push	{r4, r5, r6, lr}
  455564:	e08f1001 	add	r1, pc, r1
  455568:	e1a04000 	mov	r4, r0
  45556c:	e1a05002 	mov	r5, r2
  455570:	e3a00f73 	mov	r0, #460	; 0x1cc
  455574:	e3a02030 	mov	r2, #48	; 0x30
  455578:	ebfcdb4b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  45557c:	e1a01005 	mov	r1, r5
  455580:	e3a02000 	mov	r2, #0	; 0x0
  455584:	e1a06000 	mov	r6, r0
  455588:	eb005fab 	bl	46d43c <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE>
  45558c:	e3560000 	cmp	r6, #0	; 0x0
  455590:	e5846000 	str	r6, [r4]
  455594:	0a000005 	beq	4555b0 <_ZN21CGameBillboardFactory11createSceneERKN6glitch7collada16CColladaDatabaseE+0x58>
  455598:	e5963000 	ldr	r3, [r6]
  45559c:	e3a01001 	mov	r1, #1	; 0x1
  4555a0:	e513000c 	ldr	r0, [r3, #-12]
  4555a4:	e2800004 	add	r0, r0, #4	; 0x4
  4555a8:	e0860000 	add	r0, r6, r0
  4555ac:	ebfcc5a3 	bl	386c40 <__aeabi_uwrite8+0x610>
  4555b0:	e1a00004 	mov	r0, r4
  4555b4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4555b8:	008e20ec 	.word	0x008e20ec

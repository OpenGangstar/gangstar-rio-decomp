/* _ZN13ScriptManager19reachRunningCommandEi
 * ScriptManager::reachRunningCommand(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23383
 * Address: 0x00557624  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 23383
 * Status: analysis listing
 */

00557624 <_ZN13ScriptManager19reachRunningCommandEi>:
  557624:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  557628:	e1a04000 	mov	r4, r0
  55762c:	e5900470 	ldr	r0, [r0, #1136]
  557630:	e3a03002 	mov	r3, #2	; 0x2
  557634:	e59f1084 	ldr	r1, [pc, #132]	; 5576c0 <_ZN13ScriptManager19reachRunningCommandEi+0x9c>
  557638:	e3002909 	movw	r2, #2313	; 0x909
  55763c:	e08f1001 	add	r1, pc, r1
  557640:	e1a00310 	lsl	r0, r0, r3
  557644:	ebf8d318 	bl	38c2ac <_Z11CustomAllocjPKcii>
  557648:	e1a07000 	mov	r7, r0
  55764c:	e5940470 	ldr	r0, [r4, #1136]
  557650:	e3500000 	cmp	r0, #0	; 0x0
  557654:	da000014 	ble	5576ac <_ZN13ScriptManager19reachRunningCommandEi+0x88>
  557658:	e3a03000 	mov	r3, #0	; 0x0
  55765c:	e1a05003 	mov	r5, r3
  557660:	e5942458 	ldr	r2, [r4, #1112]
  557664:	e7922103 	ldr	r2, [r2, r3, lsl #2]
  557668:	e2833001 	add	r3, r3, #1	; 0x1
  55766c:	e592101c 	ldr	r1, [r2, #28]
  557670:	e3510002 	cmp	r1, #2	; 0x2
  557674:	07872105 	streq	r2, [r7, r5, lsl #2]
  557678:	02855001 	addeq	r5, r5, #1	; 0x1
  55767c:	05940470 	ldreq	r0, [r4, #1136]
  557680:	e1530000 	cmp	r3, r0
  557684:	bafffff5 	blt	557660 <_ZN13ScriptManager19reachRunningCommandEi+0x3c>
  557688:	e3550000 	cmp	r5, #0	; 0x0
  55768c:	0a000006 	beq	5576ac <_ZN13ScriptManager19reachRunningCommandEi+0x88>
  557690:	e1a06007 	mov	r6, r7
  557694:	e3a04000 	mov	r4, #0	; 0x0
  557698:	e2844001 	add	r4, r4, #1	; 0x1
  55769c:	e4960004 	ldr	r0, [r6], #4
  5576a0:	ebfcae11 	bl	482eec <_ZN6Script11nextCommandEv>
  5576a4:	e1540005 	cmp	r4, r5
  5576a8:	1afffffa 	bne	557698 <_ZN13ScriptManager19reachRunningCommandEi+0x74>
  5576ac:	e3570000 	cmp	r7, #0	; 0x0
  5576b0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  5576b4:	e1a00007 	mov	r0, r7
  5576b8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5576bc:	eaf8d3ea 	b	38c66c <_ZdaPv>
  5576c0:	007f4560 	.word	0x007f4560

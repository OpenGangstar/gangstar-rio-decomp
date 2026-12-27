/* _ZN7DayTime11stateChangeEv
 * DayTime::stateChange()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5042
 * Address: 0x005d7634  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 5042
 * Status: analysis listing
 */

005d7634 <_ZN7DayTime11stateChangeEv>:
  5d7634:	e92d4010 	push	{r4, lr}
  5d7638:	e1a04000 	mov	r4, r0
  5d763c:	e5900180 	ldr	r0, [r0, #384]
  5d7640:	e3500000 	cmp	r0, #0	; 0x0
  5d7644:	0a000005 	beq	5d7660 <_ZN7DayTime11stateChangeEv+0x2c>
  5d7648:	e5941008 	ldr	r1, [r4, #8]
  5d764c:	e3510003 	cmp	r1, #3	; 0x3
  5d7650:	13a01000 	movne	r1, #0	; 0x0
  5d7654:	03a01001 	moveq	r1, #1	; 0x1
  5d7658:	e8bd4010 	pop	{r4, lr}
  5d765c:	eafa70df 	b	4739e0 <_ZN21CustomSkyBoxSceneNode13setNightStateEb>
  5d7660:	e59f0020 	ldr	r0, [pc, #32]	; 5d7688 <_ZN7DayTime11stateChangeEv+0x54>
  5d7664:	e3a010a6 	mov	r1, #166	; 0xa6
  5d7668:	e59f201c 	ldr	r2, [pc, #28]	; 5d768c <_ZN7DayTime11stateChangeEv+0x58>
  5d766c:	e59f301c 	ldr	r3, [pc, #28]	; 5d7690 <_ZN7DayTime11stateChangeEv+0x5c>
  5d7670:	e08f0000 	add	r0, pc, r0
  5d7674:	e08f2002 	add	r2, pc, r2
  5d7678:	e08f3003 	add	r3, pc, r3
  5d767c:	ebf6673f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d7680:	e5940180 	ldr	r0, [r4, #384]
  5d7684:	eaffffef 	b	5d7648 <_ZN7DayTime11stateChangeEv+0x14>
  5d7688:	00752724 	.word	0x00752724
  5d768c:	0077ae1c 	.word	0x0077ae1c
  5d7690:	00752758 	.word	0x00752758

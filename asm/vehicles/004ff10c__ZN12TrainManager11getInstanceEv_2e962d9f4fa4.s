/* _ZN12TrainManager11getInstanceEv
 * TrainManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23136
 * Address: 0x004ff10c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23136
 * Status: analysis listing
 */

004ff10c <_ZN12TrainManager11getInstanceEv>:
  4ff10c:	e92d4070 	push	{r4, r5, r6, lr}
  4ff110:	e59f405c 	ldr	r4, [pc, #92]	; 4ff174 <_ZN12TrainManager11getInstanceEv+0x68>
  4ff114:	e08f4004 	add	r4, pc, r4
  4ff118:	e5943000 	ldr	r3, [r4]
  4ff11c:	e3130001 	tst	r3, #1	; 0x1
  4ff120:	0a000002 	beq	4ff130 <_ZN12TrainManager11getInstanceEv+0x24>
  4ff124:	e59f004c 	ldr	r0, [pc, #76]	; 4ff178 <_ZN12TrainManager11getInstanceEv+0x6c>
  4ff128:	e08f0000 	add	r0, pc, r0
  4ff12c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ff130:	e1a00004 	mov	r0, r4
  4ff134:	ebf9c75f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4ff138:	e3500000 	cmp	r0, #0	; 0x0
  4ff13c:	0afffff8 	beq	4ff124 <_ZN12TrainManager11getInstanceEv+0x18>
  4ff140:	e59f5034 	ldr	r5, [pc, #52]	; 4ff17c <_ZN12TrainManager11getInstanceEv+0x70>
  4ff144:	e08f5005 	add	r5, pc, r5
  4ff148:	e1a00005 	mov	r0, r5
  4ff14c:	ebffff87 	bl	4fef70 <_ZN12TrainManagerC1Ev>
  4ff150:	e1a00004 	mov	r0, r4
  4ff154:	ebf9c805 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4ff158:	e59f3020 	ldr	r3, [pc, #32]	; 4ff180 <_ZN12TrainManager11getInstanceEv+0x74>
  4ff15c:	e1a00005 	mov	r0, r5
  4ff160:	e79f1003 	ldr	r1, [pc, r3]
  4ff164:	e59f3018 	ldr	r3, [pc, #24]	; 4ff184 <_ZN12TrainManager11getInstanceEv+0x78>
  4ff168:	e79f2003 	ldr	r2, [pc, r3]
  4ff16c:	ebf9c62b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4ff170:	eaffffeb 	b	4ff124 <_ZN12TrainManager11getInstanceEv+0x18>
  4ff174:	00b2f3a8 	.word	0x00b2f3a8
  4ff178:	00b2f3a8 	.word	0x00b2f3a8
  4ff17c:	00b2f38c 	.word	0x00b2f38c
  4ff180:	00987984 	.word	0x00987984
  4ff184:	00987b74 	.word	0x00987b74

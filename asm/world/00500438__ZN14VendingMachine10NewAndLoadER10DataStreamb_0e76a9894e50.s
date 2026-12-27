/* _ZN14VendingMachine10NewAndLoadER10DataStreamb
 * VendingMachine::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5773
 * Address: 0x00500438  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:VendingMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5773
 * Status: analysis listing
 */

00500438 <_ZN14VendingMachine10NewAndLoadER10DataStreamb>:
  500438:	e59f206c 	ldr	r2, [pc, #108]	; 5004ac <_ZN14VendingMachine10NewAndLoadER10DataStreamb+0x74>
  50043c:	e59f306c 	ldr	r3, [pc, #108]	; 5004b0 <_ZN14VendingMachine10NewAndLoadER10DataStreamb+0x78>
  500440:	e08f2002 	add	r2, pc, r2
  500444:	e92d4030 	push	{r4, r5, lr}
  500448:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  50044c:	e28d4004 	add	r4, sp, #4	; 0x4
  500450:	e7923003 	ldr	r3, [r2, r3]
  500454:	e1a05001 	mov	r5, r1
  500458:	e1a01000 	mov	r1, r0
  50045c:	e1a00004 	mov	r0, r4
  500460:	e283300c 	add	r3, r3, #12	; 0xc
  500464:	e3a02000 	mov	r2, #0	; 0x0
  500468:	e58d3038 	str	r3, [sp, #56]
  50046c:	e58d2018 	str	r2, [sp, #24]
  500470:	e58d3008 	str	r3, [sp, #8]
  500474:	e58d2010 	str	r2, [sp, #16]
  500478:	e58d2014 	str	r2, [sp, #20]
  50047c:	e58d302c 	str	r3, [sp, #44]
  500480:	e58d3034 	str	r3, [sp, #52]
  500484:	ebfe8f52 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  500488:	e1a01005 	mov	r1, r5
  50048c:	e1a00004 	mov	r0, r4
  500490:	eb000007 	bl	5004b4 <_ZN14VendingMachine10NewAndLoadERKN7Structs14VendingMachineEb>
  500494:	e1a05000 	mov	r5, r0
  500498:	e1a00004 	mov	r0, r4
  50049c:	ebfe42f0 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  5004a0:	e1a00005 	mov	r0, r5
  5004a4:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  5004a8:	e8bd8030 	pop	{r4, r5, pc}
  5004ac:	00985064 	.word	0x00985064
  5004b0:	000041b8 	.word	0x000041b8

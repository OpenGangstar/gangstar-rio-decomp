/* _ZN7DayTime3GetEv
 * DayTime::Get()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25932
 * Address: 0x003a676c  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 25932
 * Status: analysis listing
 */

003a676c <_ZN7DayTime3GetEv>:
  3a676c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3a6770:	e59f4068 	ldr	r4, [pc, #104]	; 3a67e0 <_ZN7DayTime3GetEv+0x74>
  3a6774:	e59f3068 	ldr	r3, [pc, #104]	; 3a67e4 <_ZN7DayTime3GetEv+0x78>
  3a6778:	e08f4004 	add	r4, pc, r4
  3a677c:	e7946003 	ldr	r6, [r4, r3]
  3a6780:	e5963000 	ldr	r3, [r6]
  3a6784:	e3130001 	tst	r3, #1	; 0x1
  3a6788:	0a000002 	beq	3a6798 <_ZN7DayTime3GetEv+0x2c>
  3a678c:	e59f5054 	ldr	r5, [pc, #84]	; 3a67e8 <_ZN7DayTime3GetEv+0x7c>
  3a6790:	e7940005 	ldr	r0, [r4, r5]
  3a6794:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3a6798:	e1a00006 	mov	r0, r6
  3a679c:	ebff29c5 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  3a67a0:	e3500000 	cmp	r0, #0	; 0x0
  3a67a4:	0afffff8 	beq	3a678c <_ZN7DayTime3GetEv+0x20>
  3a67a8:	e59f5038 	ldr	r5, [pc, #56]	; 3a67e8 <_ZN7DayTime3GetEv+0x7c>
  3a67ac:	e7947005 	ldr	r7, [r4, r5]
  3a67b0:	e1a00007 	mov	r0, r7
  3a67b4:	eb08a926 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  3a67b8:	e1a00006 	mov	r0, r6
  3a67bc:	ebff2a6b 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  3a67c0:	e59f3024 	ldr	r3, [pc, #36]	; 3a67ec <_ZN7DayTime3GetEv+0x80>
  3a67c4:	e1a00007 	mov	r0, r7
  3a67c8:	e7941003 	ldr	r1, [r4, r3]
  3a67cc:	e59f301c 	ldr	r3, [pc, #28]	; 3a67f0 <_ZN7DayTime3GetEv+0x84>
  3a67d0:	e7942003 	ldr	r2, [r4, r3]
  3a67d4:	ebff2891 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  3a67d8:	e7940005 	ldr	r0, [r4, r5]
  3a67dc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3a67e0:	00aded2c 	.word	0x00aded2c
  3a67e4:	00002a20 	.word	0x00002a20
  3a67e8:	000037d8 	.word	0x000037d8
  3a67ec:	00003878 	.word	0x00003878
  3a67f0:	00001838 	.word	0x00001838

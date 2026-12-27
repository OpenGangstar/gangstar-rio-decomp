/* _ZN22RandomEncounterManager4initEv
 * RandomEncounterManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28391
 * Address: 0x00481818  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 28391
 * Status: analysis listing
 */

00481818 <_ZN22RandomEncounterManager4initEv>:
  481818:	e59f1118 	ldr	r1, [pc, #280]	; 481938 <_ZN22RandomEncounterManager4initEv+0x120>
  48181c:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  481820:	e08f1001 	add	r1, pc, r1
  481824:	eb000048 	bl	48194c <_ZN22RandomEncounterManager4loadEPKc>
  481828:	e59fb10c 	ldr	fp, [pc, #268]	; 48193c <_ZN22RandomEncounterManager4initEv+0x124>
  48182c:	e59fa10c 	ldr	sl, [pc, #268]	; 481940 <_ZN22RandomEncounterManager4initEv+0x128>
  481830:	e3a08001 	mov	r8, #1	; 0x1
  481834:	e59f9108 	ldr	r9, [pc, #264]	; 481944 <_ZN22RandomEncounterManager4initEv+0x12c>
  481838:	e3a07000 	mov	r7, #0	; 0x0
  48183c:	e59f6104 	ldr	r6, [pc, #260]	; 481948 <_ZN22RandomEncounterManager4initEv+0x130>
  481840:	e08fb00b 	add	fp, pc, fp
  481844:	e08f6006 	add	r6, pc, r6
  481848:	e3570003 	cmp	r7, #3	; 0x3
  48184c:	0a00001e 	beq	4818cc <_ZN22RandomEncounterManager4initEv+0xb4>
  481850:	e796000a 	ldr	r0, [r6, sl]
  481854:	e1a01007 	mov	r1, r7
  481858:	eb057120 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  48185c:	e2504000 	subs	r4, r0, #0	; 0x0
  481860:	1a000003 	bne	481874 <_ZN22RandomEncounterManager4initEv+0x5c>
  481864:	ea000016 	b	4818c4 <_ZN22RandomEncounterManager4initEv+0xac>
  481868:	e3550000 	cmp	r5, #0	; 0x0
  48186c:	e1a04005 	mov	r4, r5
  481870:	0a000013 	beq	4818c4 <_ZN22RandomEncounterManager4initEv+0xac>
  481874:	e594304c 	ldr	r3, [r4, #76]
  481878:	e5945014 	ldr	r5, [r4, #20]
  48187c:	e5933010 	ldr	r3, [r3, #16]
  481880:	e243301c 	sub	r3, r3, #28	; 0x1c
  481884:	e3530001 	cmp	r3, #1	; 0x1
  481888:	8afffff6 	bhi	481868 <_ZN22RandomEncounterManager4initEv+0x50>
  48188c:	e1a01004 	mov	r1, r4
  481890:	e796000a 	ldr	r0, [r6, sl]
  481894:	eb056f5c 	bl	5dd60c <_ZN17GameObjectManager6RemoveEP11LevelObject>
  481898:	e7963009 	ldr	r3, [r6, r9]
  48189c:	e5d33000 	ldrb	r3, [r3]
  4818a0:	e3530000 	cmp	r3, #0	; 0x0
  4818a4:	1a00001e 	bne	481924 <_ZN22RandomEncounterManager4initEv+0x10c>
  4818a8:	e1a01004 	mov	r1, r4
  4818ac:	e796000a 	ldr	r0, [r6, sl]
  4818b0:	e3a02003 	mov	r2, #3	; 0x3
  4818b4:	e1a04005 	mov	r4, r5
  4818b8:	eb0570e6 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4818bc:	e3550000 	cmp	r5, #0	; 0x0
  4818c0:	1affffeb 	bne	481874 <_ZN22RandomEncounterManager4initEv+0x5c>
  4818c4:	e3580004 	cmp	r8, #4	; 0x4
  4818c8:	ca000002 	bgt	4818d8 <_ZN22RandomEncounterManager4initEv+0xc0>
  4818cc:	e2877001 	add	r7, r7, #1	; 0x1
  4818d0:	e2888001 	add	r8, r8, #1	; 0x1
  4818d4:	eaffffdb 	b	481848 <_ZN22RandomEncounterManager4initEv+0x30>
  4818d8:	e796000a 	ldr	r0, [r6, sl]
  4818dc:	e3a01003 	mov	r1, #3	; 0x3
  4818e0:	eb0570fe 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  4818e4:	e3500000 	cmp	r0, #0	; 0x0
  4818e8:	1a000003 	bne	4818fc <_ZN22RandomEncounterManager4initEv+0xe4>
  4818ec:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4818f0:	e3540000 	cmp	r4, #0	; 0x0
  4818f4:	e1a00004 	mov	r0, r4
  4818f8:	0a000008 	beq	481920 <_ZN22RandomEncounterManager4initEv+0x108>
  4818fc:	e590304c 	ldr	r3, [r0, #76]
  481900:	e5904014 	ldr	r4, [r0, #20]
  481904:	e5933010 	ldr	r3, [r3, #16]
  481908:	e353001c 	cmp	r3, #28	; 0x1c
  48190c:	1afffff7 	bne	4818f0 <_ZN22RandomEncounterManager4initEv+0xd8>
  481910:	eb00aad9 	bl	4ac47c <_ZN12ParentMarker13setupChildrenEv>
  481914:	e3540000 	cmp	r4, #0	; 0x0
  481918:	e1a00004 	mov	r0, r4
  48191c:	1afffff6 	bne	4818fc <_ZN22RandomEncounterManager4initEv+0xe4>
  481920:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  481924:	e1a0000b 	mov	r0, fp
  481928:	e5941030 	ldr	r1, [r4, #48]
  48192c:	e1a02007 	mov	r2, r7
  481930:	eb120d74 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  481934:	eaffffdb 	b	4818a8 <_ZN22RandomEncounterManager4initEv+0x90>
  481938:	008b72a4 	.word	0x008b72a4
  48193c:	008b729c 	.word	0x008b729c
  481940:	00003600 	.word	0x00003600
  481944:	00001f98 	.word	0x00001f98
  481948:	00a03c60 	.word	0x00a03c60

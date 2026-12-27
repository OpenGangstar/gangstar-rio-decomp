/* _ZN17GameObjectManager5PrintEv
 * GameObjectManager::Print()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6516
 * Address: 0x005df900  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 6516
 * Status: analysis listing
 */

005df900 <_ZN17GameObjectManager5PrintEv>:
  5df900:	e92d4070 	push	{r4, r5, r6, lr}
  5df904:	e59f406c 	ldr	r4, [pc, #108]	; 5df978 <_ZN17GameObjectManager5PrintEv+0x78>
  5df908:	e1a05000 	mov	r5, r0
  5df90c:	e3a01000 	mov	r1, #0	; 0x0
  5df910:	e08f4004 	add	r4, pc, r4
  5df914:	e1a00004 	mov	r0, r4
  5df918:	eb0c957a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5df91c:	e285004c 	add	r0, r5, #76	; 0x4c
  5df920:	ebf7aad0 	bl	3ca468 <_ZNK14GameObjectList5PrintEv>
  5df924:	e1a00004 	mov	r0, r4
  5df928:	e3a01001 	mov	r1, #1	; 0x1
  5df92c:	eb0c9575 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5df930:	e285005c 	add	r0, r5, #92	; 0x5c
  5df934:	ebf7aacb 	bl	3ca468 <_ZNK14GameObjectList5PrintEv>
  5df938:	e1a00004 	mov	r0, r4
  5df93c:	e3a01002 	mov	r1, #2	; 0x2
  5df940:	eb0c9570 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5df944:	e285006c 	add	r0, r5, #108	; 0x6c
  5df948:	ebf7aac6 	bl	3ca468 <_ZNK14GameObjectList5PrintEv>
  5df94c:	e1a00004 	mov	r0, r4
  5df950:	e3a01003 	mov	r1, #3	; 0x3
  5df954:	eb0c956b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5df958:	e285007c 	add	r0, r5, #124	; 0x7c
  5df95c:	ebf7aac1 	bl	3ca468 <_ZNK14GameObjectList5PrintEv>
  5df960:	e1a00004 	mov	r0, r4
  5df964:	e3a01004 	mov	r1, #4	; 0x4
  5df968:	eb0c9566 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5df96c:	e285008c 	add	r0, r5, #140	; 0x8c
  5df970:	e8bd4070 	pop	{r4, r5, r6, lr}
  5df974:	eaf7aabb 	b	3ca468 <_ZNK14GameObjectList5PrintEv>
  5df978:	007734a4 	.word	0x007734a4

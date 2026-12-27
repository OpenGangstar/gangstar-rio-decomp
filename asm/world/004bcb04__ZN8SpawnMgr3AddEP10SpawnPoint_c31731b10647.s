/* _ZN8SpawnMgr3AddEP10SpawnPoint
 * SpawnMgr::Add(SpawnPoint*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8439
 * Address: 0x004bcb04  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8439
 * Status: analysis listing
 */

004bcb04 <_ZN8SpawnMgr3AddEP10SpawnPoint>:
  4bcb04:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  4bcb08:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4bcb0c:	e28d3008 	add	r3, sp, #8	; 0x8
  4bcb10:	e2800a0e 	add	r0, r0, #57344	; 0xe000
  4bcb14:	e28000ac 	add	r0, r0, #172	; 0xac
  4bcb18:	e5231004 	str	r1, [r3, #-4]!
  4bcb1c:	e1a01003 	mov	r1, r3
  4bcb20:	eb015d7b 	bl	514114 <_ZNSt6vectorIP10SpawnPoint13GameAllocatorIS1_EE9push_backERKS1_>
  4bcb24:	e28dd00c 	add	sp, sp, #12	; 0xc
  4bcb28:	e8bd8000 	pop	{pc}

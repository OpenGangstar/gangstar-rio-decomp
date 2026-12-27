/* _ZN17GameObjectManager17removeListenerIdxEi
 * GameObjectManager::removeListenerIdx(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23715
 * Address: 0x005df520  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 23715
 * Status: analysis listing
 */

005df520 <_ZN17GameObjectManager17removeListenerIdxEi>:
  5df520:	e1a03000 	mov	r3, r0
  5df524:	e92d4030 	push	{r4, r5, lr}
  5df528:	e5900040 	ldr	r0, [r0, #64]
  5df52c:	e5932044 	ldr	r2, [r3, #68]
  5df530:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5df534:	e0602002 	rsb	r2, r0, r2
  5df538:	e1a02142 	asr	r2, r2, #2
  5df53c:	e082c102 	add	ip, r2, r2, lsl #2
  5df540:	e08cc20c 	add	ip, ip, ip, lsl #4
  5df544:	e08cc40c 	add	ip, ip, ip, lsl #8
  5df548:	e08cc80c 	add	ip, ip, ip, lsl #16
  5df54c:	e082208c 	add	r2, r2, ip, lsl #1
  5df550:	e3520000 	cmp	r2, #0	; 0x0
  5df554:	da000010 	ble	5df59c <_ZN17GameObjectManager17removeListenerIdxEi+0x7c>
  5df558:	e242e001 	sub	lr, r2, #1	; 0x1
  5df55c:	e0811081 	add	r1, r1, r1, lsl #1
  5df560:	e28d500c 	add	r5, sp, #12	; 0xc
  5df564:	e3a0c000 	mov	ip, #0	; 0x0
  5df568:	e08e208e 	add	r2, lr, lr, lsl #1
  5df56c:	e0804101 	add	r4, r0, r1, lsl #2
  5df570:	e0800102 	add	r0, r0, r2, lsl #2
  5df574:	e8900007 	ldm	r0, {r0, r1, r2}
  5df578:	e8840007 	stm	r4, {r0, r1, r2}
  5df57c:	e58dc00c 	str	ip, [sp, #12]
  5df580:	e58dc010 	str	ip, [sp, #16]
  5df584:	e2830040 	add	r0, r3, #64	; 0x40
  5df588:	e1a0100e 	mov	r1, lr
  5df58c:	e895000c 	ldm	r5, {r2, r3}
  5df590:	e58dc014 	str	ip, [sp, #20]
  5df594:	e58dc000 	str	ip, [sp]
  5df598:	eb00042b 	bl	5e064c <_ZNSt6vectorIN17GameObjectManager23LevelObjectListenerInfoE13GameAllocatorIS1_EE6resizeEjS1_>
  5df59c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5df5a0:	e8bd8030 	pop	{r4, r5, pc}

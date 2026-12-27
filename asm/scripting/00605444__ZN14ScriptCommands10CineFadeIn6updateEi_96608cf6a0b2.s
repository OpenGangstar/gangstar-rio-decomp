/* _ZN14ScriptCommands10CineFadeIn6updateEi
 * ScriptCommands::CineFadeIn::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33729
 * Address: 0x00605444  Size: 0x1e4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33729
 * Status: analysis listing
 */

00605444 <_ZN14ScriptCommands10CineFadeIn6updateEi>:
  605444:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  605448:	e59f41b4 	ldr	r4, [pc, #436]	; 605604 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1c0>
  60544c:	e59f61b4 	ldr	r6, [pc, #436]	; 605608 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1c4>
  605450:	e1a05000 	mov	r5, r0
  605454:	e08f4004 	add	r4, pc, r4
  605458:	e1a07001 	mov	r7, r1
  60545c:	e7943006 	ldr	r3, [r4, r6]
  605460:	e5d33000 	ldrb	r3, [r3]
  605464:	e3530000 	cmp	r3, #0	; 0x0
  605468:	1a00001b 	bne	6054dc <_ZN14ScriptCommands10CineFadeIn6updateEi+0x98>
  60546c:	e5953010 	ldr	r3, [r5, #16]
  605470:	e3530000 	cmp	r3, #0	; 0x0
  605474:	da000025 	ble	605510 <_ZN14ScriptCommands10CineFadeIn6updateEi+0xcc>
  605478:	e59f818c 	ldr	r8, [pc, #396]	; 60560c <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1c8>
  60547c:	e30f3c19 	movw	r3, #64537	; 0xfc19
  605480:	e34f3fff 	movt	r3, #65535	; 0xffff
  605484:	e794a008 	ldr	sl, [r4, r8]
  605488:	e59a2000 	ldr	r2, [sl]
  60548c:	e1520003 	cmp	r2, r3
  605490:	0a000021 	beq	60551c <_ZN14ScriptCommands10CineFadeIn6updateEi+0xd8>
  605494:	e3520000 	cmp	r2, #0	; 0x0
  605498:	da00002d 	ble	605554 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x110>
  60549c:	e7943006 	ldr	r3, [r4, r6]
  6054a0:	e5d33000 	ldrb	r3, [r3]
  6054a4:	e3530000 	cmp	r3, #0	; 0x0
  6054a8:	1a00004c 	bne	6055e0 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x19c>
  6054ac:	e7943008 	ldr	r3, [r4, r8]
  6054b0:	e0677002 	rsb	r7, r7, r2
  6054b4:	e0670407 	rsb	r0, r7, r7, lsl #8
  6054b8:	e5837000 	str	r7, [r3]
  6054bc:	e59f314c 	ldr	r3, [pc, #332]	; 605610 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1cc>
  6054c0:	e5951010 	ldr	r1, [r5, #16]
  6054c4:	e7944003 	ldr	r4, [r4, r3]
  6054c8:	ebf5f018 	bl	381530 <__aeabi_idiv>
  6054cc:	e3a03000 	mov	r3, #0	; 0x0
  6054d0:	e5840000 	str	r0, [r4]
  6054d4:	e1a00003 	mov	r0, r3
  6054d8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  6054dc:	e59f3128 	ldr	r3, [pc, #296]	; 60560c <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1c8>
  6054e0:	e59f012c 	ldr	r0, [pc, #300]	; 605614 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1d0>
  6054e4:	e5951010 	ldr	r1, [r5, #16]
  6054e8:	e7942003 	ldr	r2, [r4, r3]
  6054ec:	e08f0000 	add	r0, pc, r0
  6054f0:	e59f3118 	ldr	r3, [pc, #280]	; 605610 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1cc>
  6054f4:	e5922000 	ldr	r2, [r2]
  6054f8:	e7943003 	ldr	r3, [r4, r3]
  6054fc:	e5933000 	ldr	r3, [r3]
  605500:	eb0bfe80 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  605504:	e5953010 	ldr	r3, [r5, #16]
  605508:	e3530000 	cmp	r3, #0	; 0x0
  60550c:	caffffd9 	bgt	605478 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x34>
  605510:	e1a00005 	mov	r0, r5
  605514:	eb000044 	bl	60562c <_ZN14ScriptCommands10CineFadeIn4initEv>
  605518:	ea00001a 	b	605588 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x144>
  60551c:	e7943006 	ldr	r3, [r4, r6]
  605520:	e5d33000 	ldrb	r3, [r3]
  605524:	e3530000 	cmp	r3, #0	; 0x0
  605528:	1a000028 	bne	6055d0 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x18c>
  60552c:	e59f10dc 	ldr	r1, [pc, #220]	; 605610 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1cc>
  605530:	e3a000ff 	mov	r0, #255	; 0xff
  605534:	e7942008 	ldr	r2, [r4, r8]
  605538:	e3a03000 	mov	r3, #0	; 0x0
  60553c:	e7941001 	ldr	r1, [r4, r1]
  605540:	e5810000 	str	r0, [r1]
  605544:	e1a00003 	mov	r0, r3
  605548:	e5951010 	ldr	r1, [r5, #16]
  60554c:	e5821000 	str	r1, [r2]
  605550:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  605554:	e7943006 	ldr	r3, [r4, r6]
  605558:	e5d33000 	ldrb	r3, [r3]
  60555c:	e3530000 	cmp	r3, #0	; 0x0
  605560:	1a000023 	bne	6055f4 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1b0>
  605564:	e59f20a4 	ldr	r2, [pc, #164]	; 605610 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1cc>
  605568:	e30f3c19 	movw	r3, #64537	; 0xfc19
  60556c:	e7941008 	ldr	r1, [r4, r8]
  605570:	e34f3fff 	movt	r3, #65535	; 0xffff
  605574:	e7942002 	ldr	r2, [r4, r2]
  605578:	e5813000 	str	r3, [r1]
  60557c:	e5823000 	str	r3, [r2]
  605580:	ebf96e45 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  605584:	ebf971dc 	bl	461cfc <_ZN12StoryManager20missionResumeFadeOutEv>
  605588:	ebf62da4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60558c:	ebfd44de 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  605590:	e3500000 	cmp	r0, #0	; 0x0
  605594:	1a00000a 	bne	6055c4 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x180>
  605598:	e59f3078 	ldr	r3, [pc, #120]	; 605618 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1d4>
  60559c:	e7943003 	ldr	r3, [r4, r3]
  6055a0:	e5d33000 	ldrb	r3, [r3]
  6055a4:	e3530000 	cmp	r3, #0	; 0x0
  6055a8:	1a000005 	bne	6055c4 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x180>
  6055ac:	ebf61551 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  6055b0:	ebf87503 	bl	4229c4 <_ZN11CHudManager4showEv>
  6055b4:	ebf6154f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  6055b8:	ebf87c6c 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  6055bc:	ebf6154d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  6055c0:	ebf87629 	bl	422e6c <_ZN11CHudManager6unlockEv>
  6055c4:	e3a03001 	mov	r3, #1	; 0x1
  6055c8:	e1a00003 	mov	r0, r3
  6055cc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  6055d0:	e59f0044 	ldr	r0, [pc, #68]	; 60561c <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1d8>
  6055d4:	e08f0000 	add	r0, pc, r0
  6055d8:	eb0bfe4a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6055dc:	eaffffd2 	b	60552c <_ZN14ScriptCommands10CineFadeIn6updateEi+0xe8>
  6055e0:	e59f0038 	ldr	r0, [pc, #56]	; 605620 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1dc>
  6055e4:	e08f0000 	add	r0, pc, r0
  6055e8:	eb0bfe46 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6055ec:	e59a2000 	ldr	r2, [sl]
  6055f0:	eaffffad 	b	6054ac <_ZN14ScriptCommands10CineFadeIn6updateEi+0x68>
  6055f4:	e59f0028 	ldr	r0, [pc, #40]	; 605624 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x1e0>
  6055f8:	e08f0000 	add	r0, pc, r0
  6055fc:	eb0bfe41 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  605600:	eaffffd7 	b	605564 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x120>
  605604:	00880050 	.word	0x00880050
  605608:	000044e4 	.word	0x000044e4
  60560c:	00000db4 	.word	0x00000db4
  605610:	000015a4 	.word	0x000015a4
  605614:	0074eaf4 	.word	0x0074eaf4
  605618:	0000469c 	.word	0x0000469c
  60561c:	0074ea58 	.word	0x0074ea58
  605620:	0074ea68 	.word	0x0074ea68
  605624:	0074ea44 	.word	0x0074ea44

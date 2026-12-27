/* _ZN16InGameTextLayout23showXtraMissionCompleteEbPKN7Structs7MissionE
 * InGameTextLayout::showXtraMissionComplete(bool, Structs::Mission const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20159
 * Address: 0x005bc62c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20159
 * Status: analysis listing
 */

005bc62c <_ZN16InGameTextLayout23showXtraMissionCompleteEbPKN7Structs7MissionE>:
  5bc62c:	e3520000 	cmp	r2, #0	; 0x0
  5bc630:	e92d4010 	push	{r4, lr}
  5bc634:	e1a04000 	mov	r4, r0
  5bc638:	e5c01010 	strb	r1, [r0, #16]
  5bc63c:	08bd8010 	popeq	{r4, pc}
  5bc640:	e5923030 	ldr	r3, [r2, #48]
  5bc644:	e5803014 	str	r3, [r0, #20]
  5bc648:	e5923008 	ldr	r3, [r2, #8]
  5bc64c:	e30b2015 	movw	r2, #45077	; 0xb015
  5bc650:	e5802020 	str	r2, [r0, #32]
  5bc654:	e30b2014 	movw	r2, #45076	; 0xb014
  5bc658:	e580201c 	str	r2, [r0, #28]
  5bc65c:	e5803018 	str	r3, [r0, #24]
  5bc660:	ebfa920d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5bc664:	ebfa978b 	bl	462498 <_ZNK12StoryManager20getMaxWavesSucceededEv>
  5bc668:	e5840024 	str	r0, [r4, #36]
  5bc66c:	ebfa920a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5bc670:	ebfa978a 	bl	4624a0 <_ZNK12StoryManager20getBestWavesSurvivedEv>
  5bc674:	e5840028 	str	r0, [r4, #40]
  5bc678:	e8bd8010 	pop	{r4, pc}

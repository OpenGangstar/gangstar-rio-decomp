/* _ZN12SoundManager6unInitEv
 * SoundManager::unInit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7705
 * Address: 0x00540e78  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 7705
 * Status: analysis listing
 */

00540e78 <_ZN12SoundManager6unInitEv>:
  540e78:	e59030c4 	ldr	r3, [r0, #196]
  540e7c:	e92d4010 	push	{r4, lr}
  540e80:	e3130002 	tst	r3, #2	; 0x2
  540e84:	e1a04000 	mov	r4, r0
  540e88:	08bd8010 	popeq	{r4, pc}
  540e8c:	eb00020c 	bl	5416c4 <_ZN12SoundManager13stopAllSoundsEv>
  540e90:	e59430c4 	ldr	r3, [r4, #196]
  540e94:	e3c33002 	bic	r3, r3, #2	; 0x2
  540e98:	e58430c4 	str	r3, [r4, #196]
  540e9c:	e8bd8010 	pop	{r4, pc}

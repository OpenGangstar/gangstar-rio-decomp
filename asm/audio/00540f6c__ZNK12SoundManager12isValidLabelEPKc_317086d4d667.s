/* _ZNK12SoundManager12isValidLabelEPKc
 * SoundManager::isValidLabel(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23600
 * Address: 0x00540f6c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 23600
 * Status: analysis listing
 */

00540f6c <_ZNK12SoundManager12isValidLabelEPKc>:
  540f6c:	e92d4010 	push	{r4, lr}
  540f70:	e2800004 	add	r0, r0, #4	; 0x4
  540f74:	eb100a70 	bl	94393c <_ZNK3vox15VoxSoundPackXML11GetSoundUidEPKc>
  540f78:	e3500000 	cmp	r0, #0	; 0x0
  540f7c:	d3a00000 	movle	r0, #0	; 0x0
  540f80:	c3a00001 	movgt	r0, #1	; 0x1
  540f84:	e8bd8010 	pop	{r4, pc}

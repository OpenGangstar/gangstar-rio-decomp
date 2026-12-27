/* _ZN12SoundManager25setDefaultVolumesIfNotSetEv
 * SoundManager::setDefaultVolumesIfNotSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1229
 * Address: 0x00542720  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 1229
 * Status: analysis listing
 */

00542720 <_ZN12SoundManager25setDefaultVolumesIfNotSetEv>:
  542720:	e92d4010 	push	{r4, lr}
  542724:	e5d03150 	ldrb	r3, [r0, #336]
  542728:	e1a04000 	mov	r4, r0
  54272c:	e3530000 	cmp	r3, #0	; 0x0
  542730:	0a000012 	beq	542780 <_ZN12SoundManager25setDefaultVolumesIfNotSetEv+0x60>
  542734:	e5d43151 	ldrb	r3, [r4, #337]
  542738:	e3530000 	cmp	r3, #0	; 0x0
  54273c:	0a000007 	beq	542760 <_ZN12SoundManager25setDefaultVolumesIfNotSetEv+0x40>
  542740:	e5d43152 	ldrb	r3, [r4, #338]
  542744:	e3530000 	cmp	r3, #0	; 0x0
  542748:	18bd8010 	popne	{r4, pc}
  54274c:	e30c1ccd 	movw	r1, #52429	; 0xcccd
  542750:	e1a00004 	mov	r0, r4
  542754:	e3431f4c 	movt	r1, #16204	; 0x3f4c
  542758:	e8bd4010 	pop	{r4, lr}
  54275c:	eaffff48 	b	542484 <_ZN12SoundManager14setMusicVolumeEf>
  542760:	e30c1ccd 	movw	r1, #52429	; 0xcccd
  542764:	e1a00004 	mov	r0, r4
  542768:	e3431f4c 	movt	r1, #16204	; 0x3f4c
  54276c:	ebffffbc 	bl	542664 <_ZN12SoundManager12setVfxVolumeEf>
  542770:	e5d43152 	ldrb	r3, [r4, #338]
  542774:	e3530000 	cmp	r3, #0	; 0x0
  542778:	18bd8010 	popne	{r4, pc}
  54277c:	eafffff2 	b	54274c <_ZN12SoundManager25setDefaultVolumesIfNotSetEv+0x2c>
  542780:	e30c1ccd 	movw	r1, #52429	; 0xcccd
  542784:	e3431f4c 	movt	r1, #16204	; 0x3f4c
  542788:	ebffff8a 	bl	5425b8 <_ZN12SoundManager12setSfxVolumeEf>
  54278c:	eaffffe8 	b	542734 <_ZN12SoundManager25setDefaultVolumesIfNotSetEv+0x14>

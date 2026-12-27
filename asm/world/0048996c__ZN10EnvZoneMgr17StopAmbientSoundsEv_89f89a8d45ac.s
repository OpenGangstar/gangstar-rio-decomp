/* _ZN10EnvZoneMgr17StopAmbientSoundsEv
 * EnvZoneMgr::StopAmbientSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31155
 * Address: 0x0048996c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31155
 * Status: analysis listing
 */

0048996c <_ZN10EnvZoneMgr17StopAmbientSoundsEv>:
  48996c:	e92d4010 	push	{r4, lr}
  489970:	e1a04000 	mov	r4, r0
  489974:	e5900000 	ldr	r0, [r0]
  489978:	e3500000 	cmp	r0, #0	; 0x0
  48997c:	0a000001 	beq	489988 <_ZN10EnvZoneMgr17StopAmbientSoundsEv+0x1c>
  489980:	e3a01000 	mov	r1, #0	; 0x0
  489984:	ebfffd9e 	bl	489004 <_ZN7EnvZone10DeactivateEi>
  489988:	e5940004 	ldr	r0, [r4, #4]
  48998c:	e3500000 	cmp	r0, #0	; 0x0
  489990:	08bd8010 	popeq	{r4, pc}
  489994:	e3a01000 	mov	r1, #0	; 0x0
  489998:	e8bd4010 	pop	{r4, lr}
  48999c:	eafffd98 	b	489004 <_ZN7EnvZone10DeactivateEi>

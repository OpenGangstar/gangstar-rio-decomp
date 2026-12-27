/* _ZN7EnvZone10DeactivateEi
 * EnvZone::Deactivate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13157
 * Address: 0x00489004  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 13157
 * Status: analysis listing
 */

00489004 <_ZN7EnvZone10DeactivateEi>:
  489004:	e92d4070 	push	{r4, r5, r6, lr}
  489008:	e1a04000 	mov	r4, r0
  48900c:	ebfc1f47 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  489010:	e59430b4 	ldr	r3, [r4, #180]
  489014:	e513300c 	ldr	r3, [r3, #-12]
  489018:	e3530000 	cmp	r3, #0	; 0x0
  48901c:	028440b8 	addeq	r4, r4, #184	; 0xb8
  489020:	e1a05000 	mov	r5, r0
  489024:	1a000003 	bne	489038 <_ZN7EnvZone10DeactivateEi+0x34>
  489028:	e1a00005 	mov	r0, r5
  48902c:	e1a01004 	mov	r1, r4
  489030:	e8bd4070 	pop	{r4, r5, r6, lr}
  489034:	ea02e085 	b	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  489038:	e28440b8 	add	r4, r4, #184	; 0xb8
  48903c:	e1a01004 	mov	r1, r4
  489040:	eb02e4e6 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  489044:	e3500000 	cmp	r0, #0	; 0x0
  489048:	0a000005 	beq	489064 <_ZN7EnvZone10DeactivateEi+0x60>
  48904c:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  489050:	e1a00005 	mov	r0, r5
  489054:	e1a01004 	mov	r1, r4
  489058:	e3432e4c 	movt	r2, #15948	; 0x3e4c
  48905c:	eb02e118 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  489060:	eafffff0 	b	489028 <_ZN7EnvZone10DeactivateEi+0x24>
  489064:	e1a00005 	mov	r0, r5
  489068:	e1a01004 	mov	r1, r4
  48906c:	eb02ea28 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  489070:	e3500000 	cmp	r0, #0	; 0x0
  489074:	0affffeb 	beq	489028 <_ZN7EnvZone10DeactivateEi+0x24>
  489078:	eafffff3 	b	48904c <_ZN7EnvZone10DeactivateEi+0x48>

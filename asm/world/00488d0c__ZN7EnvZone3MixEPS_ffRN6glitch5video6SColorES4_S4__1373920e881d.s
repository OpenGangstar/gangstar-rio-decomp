/* _ZN7EnvZone3MixEPS_ffRN6glitch5video6SColorES4_S4_
 * EnvZone::Mix(EnvZone*, float, float, glitch::video::SColor&, glitch::video::SColor&, glitch::video::SColor&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17685
 * Address: 0x00488d0c  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 17685
 * Status: analysis listing
 */

00488d0c <_ZN7EnvZone3MixEPS_ffRN6glitch5video6SColorES4_S4_>:
  488d0c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  488d10:	e24dd004 	sub	sp, sp, #4	; 0x4
  488d14:	e1a04001 	mov	r4, r1
  488d18:	e1a05000 	mov	r5, r0
  488d1c:	e1a08002 	mov	r8, r2
  488d20:	e1a06003 	mov	r6, r3
  488d24:	e59da028 	ldr	sl, [sp, #40]
  488d28:	e59d902c 	ldr	r9, [sp, #44]
  488d2c:	e59db030 	ldr	fp, [sp, #48]
  488d30:	ebfc1ffe 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  488d34:	e3540000 	cmp	r4, #0	; 0x0
  488d38:	01a04005 	moveq	r4, r5
  488d3c:	e1a07000 	mov	r7, r0
  488d40:	0a000009 	beq	488d6c <_ZN7EnvZone3MixEPS_ffRN6glitch5video6SColorES4_S4_+0x60>
  488d44:	e28510b4 	add	r1, r5, #180	; 0xb4
  488d48:	e28400b4 	add	r0, r4, #180	; 0xb4
  488d4c:	eb000ed7 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  488d50:	e28410b8 	add	r1, r4, #184	; 0xb8
  488d54:	e3500000 	cmp	r0, #0	; 0x0
  488d58:	e1a00007 	mov	r0, r7
  488d5c:	03a065fe 	moveq	r6, #1065353216	; 0x3f800000
  488d60:	01a08006 	moveq	r8, r6
  488d64:	e1a02008 	mov	r2, r8
  488d68:	eb02e5ab 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  488d6c:	e1a00007 	mov	r0, r7
  488d70:	e28510b8 	add	r1, r5, #184	; 0xb8
  488d74:	e1a02006 	mov	r2, r6
  488d78:	eb02e5a7 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  488d7c:	e1a0000a 	mov	r0, sl
  488d80:	e28410a0 	add	r1, r4, #160	; 0xa0
  488d84:	e28520a0 	add	r2, r5, #160	; 0xa0
  488d88:	e1a03006 	mov	r3, r6
  488d8c:	eb051a06 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  488d90:	e1a00009 	mov	r0, r9
  488d94:	e28410a4 	add	r1, r4, #164	; 0xa4
  488d98:	e28520a4 	add	r2, r5, #164	; 0xa4
  488d9c:	e1a03006 	mov	r3, r6
  488da0:	eb051a01 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  488da4:	e1a0000b 	mov	r0, fp
  488da8:	e28410a8 	add	r1, r4, #168	; 0xa8
  488dac:	e28520a8 	add	r2, r5, #168	; 0xa8
  488db0:	e1a03006 	mov	r3, r6
  488db4:	e28dd004 	add	sp, sp, #4	; 0x4
  488db8:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  488dbc:	ea0519fa 	b	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>

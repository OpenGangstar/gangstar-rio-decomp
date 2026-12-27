/* _ZN7EnvZone18SwitchAmbientSoundEb
 * EnvZone::SwitchAmbientSound(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31471
 * Address: 0x00488dc0  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 31471
 * Status: analysis listing
 */

00488dc0 <_ZN7EnvZone18SwitchAmbientSoundEb>:
  488dc0:	e92d4070 	push	{r4, r5, r6, lr}
  488dc4:	e59030ac 	ldr	r3, [r0, #172]
  488dc8:	e59020b0 	ldr	r2, [r0, #176]
  488dcc:	e1a04000 	mov	r4, r0
  488dd0:	e1a01003 	mov	r1, r3
  488dd4:	e513500c 	ldr	r5, [r3, #-12]
  488dd8:	e1a00002 	mov	r0, r2
  488ddc:	e512600c 	ldr	r6, [r2, #-12]
  488de0:	e1550006 	cmp	r5, r6
  488de4:	31a02005 	movcc	r2, r5
  488de8:	21a02006 	movcs	r2, r6
  488dec:	ebfb9fc8 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  488df0:	e3500000 	cmp	r0, #0	; 0x0
  488df4:	1a000001 	bne	488e00 <_ZN7EnvZone18SwitchAmbientSoundEb+0x40>
  488df8:	e1560005 	cmp	r6, r5
  488dfc:	08bd8070 	popeq	{r4, r5, r6, pc}
  488e00:	e59f3020 	ldr	r3, [pc, #32]	; 488e28 <_ZN7EnvZone18SwitchAmbientSoundEb+0x68>
  488e04:	e1a00004 	mov	r0, r4
  488e08:	e79f5003 	ldr	r5, [pc, r3]
  488e0c:	e5951000 	ldr	r1, [r5]
  488e10:	eb00007b 	bl	489004 <_ZN7EnvZone10DeactivateEi>
  488e14:	e1a00004 	mov	r0, r4
  488e18:	e5951000 	ldr	r1, [r5]
  488e1c:	e3a02001 	mov	r2, #1	; 0x1
  488e20:	e8bd4070 	pop	{r4, r5, r6, lr}
  488e24:	ea000000 	b	488e2c <_ZN7EnvZone8ActivateEib>
  488e28:	009fd89c 	.word	0x009fd89c

/* _ZN10EnvZoneMgr17StartAmbientSoundEv
 * EnvZoneMgr::StartAmbientSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8370
 * Address: 0x00489954  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8370
 * Status: analysis listing
 */

00489954 <_ZN10EnvZoneMgr17StartAmbientSoundEv>:
  489954:	e5900004 	ldr	r0, [r0, #4]
  489958:	e3500000 	cmp	r0, #0	; 0x0
  48995c:	012fff1e 	bxeq	lr
  489960:	e3a01efa 	mov	r1, #4000	; 0xfa0
  489964:	e3a02000 	mov	r2, #0	; 0x0
  489968:	eafffd2f 	b	488e2c <_ZN7EnvZone8ActivateEib>

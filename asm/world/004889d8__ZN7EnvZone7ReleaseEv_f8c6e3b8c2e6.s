/* _ZN7EnvZone7ReleaseEv
 * EnvZone::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8866
 * Address: 0x004889d8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 8866
 * Status: analysis listing
 */

004889d8 <_ZN7EnvZone7ReleaseEv>:
  4889d8:	e92d4010 	push	{r4, lr}
  4889dc:	e1a04000 	mov	r4, r0
  4889e0:	eb0001d0 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4889e4:	e1a01004 	mov	r1, r4
  4889e8:	eb000452 	bl	489b38 <_ZN10EnvZoneMgr6RemoveEP7EnvZone>
  4889ec:	e1a00004 	mov	r0, r4
  4889f0:	e8bd4010 	pop	{r4, lr}
  4889f4:	eafd0843 	b	3cab08 <_ZN11LevelObject7ReleaseEv>

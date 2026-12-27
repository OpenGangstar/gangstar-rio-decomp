/* _ZN9GS3DStuff6unloadEv
 * GS3DStuff::unload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28723
 * Address: 0x003aaff8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 28723
 * Status: analysis listing
 */

003aaff8 <_ZN9GS3DStuff6unloadEv>:
  3aaff8:	e92d4010 	push	{r4, lr}
  3aaffc:	ebff974b 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3ab000:	eb0659af 	bl	5416c4 <_ZN12SoundManager13stopAllSoundsEv>
  3ab004:	e8bd4010 	pop	{r4, lr}
  3ab008:	ea06da8d 	b	561a44 <_Z15DeinitAllInOnesv>

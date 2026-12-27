/* _ZNK19SunOcclusionManager9GetVolumeEi
 * SunOcclusionManager::GetVolume(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7872
 * Address: 0x00512fcc  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 7872
 * Status: analysis listing
 */

00512fcc <_ZNK19SunOcclusionManager9GetVolumeEi>:
  512fcc:	e590301c 	ldr	r3, [r0, #28]
  512fd0:	e590c020 	ldr	ip, [r0, #32]
  512fd4:	ea000003 	b	512fe8 <_ZNK19SunOcclusionManager9GetVolumeEi+0x1c>
  512fd8:	e4930004 	ldr	r0, [r3], #4
  512fdc:	e5902030 	ldr	r2, [r0, #48]
  512fe0:	e1510002 	cmp	r1, r2
  512fe4:	012fff1e 	bxeq	lr
  512fe8:	e15c0003 	cmp	ip, r3
  512fec:	1afffff9 	bne	512fd8 <_ZNK19SunOcclusionManager9GetVolumeEi+0xc>
  512ff0:	e3a00000 	mov	r0, #0	; 0x0
  512ff4:	e12fff1e 	bx	lr

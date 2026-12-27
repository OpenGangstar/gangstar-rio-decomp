/* _ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE
 * CLightFactory::createMaterial(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SMaterial*, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35566
 * Address: 0x0046cca8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35566
 * Status: analysis listing
 */

0046cca8 <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE>:
  46cca8:	e92d4010 	push	{r4, lr}
  46ccac:	e24dd008 	sub	sp, sp, #8	; 0x8
  46ccb0:	e1a04000 	mov	r4, r0
  46ccb4:	e59dc010 	ldr	ip, [sp, #16]
  46ccb8:	e58dc000 	str	ip, [sp]
  46ccbc:	e59dc014 	ldr	ip, [sp, #20]
  46ccc0:	e58dc004 	str	ip, [sp, #4]
  46ccc4:	eb0e8849 	bl	80edf0 <_ZN6glitch7collada15CColladaFactory14createMaterialERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_9SMaterialEPNS0_14CRootSceneNodeE>
  46ccc8:	e1a00004 	mov	r0, r4
  46cccc:	e28dd008 	add	sp, sp, #8	; 0x8
  46ccd0:	e8bd8010 	pop	{r4, pc}

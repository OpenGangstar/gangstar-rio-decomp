/* _ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE
 * CLightFactory::createMaterialRenderer(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SEffect*, char const*, char const*, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8805
 * Address: 0x0046ccd4  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8805
 * Status: analysis listing
 */

0046ccd4 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE>:
  46ccd4:	e92d4010 	push	{r4, lr}
  46ccd8:	e24dd010 	sub	sp, sp, #16	; 0x10
  46ccdc:	e1a04000 	mov	r4, r0
  46cce0:	e59dc018 	ldr	ip, [sp, #24]
  46cce4:	e58dc000 	str	ip, [sp]
  46cce8:	e59dc01c 	ldr	ip, [sp, #28]
  46ccec:	e58dc004 	str	ip, [sp, #4]
  46ccf0:	e59dc020 	ldr	ip, [sp, #32]
  46ccf4:	e58dc008 	str	ip, [sp, #8]
  46ccf8:	e59dc024 	ldr	ip, [sp, #36]
  46ccfc:	e58dc00c 	str	ip, [sp, #12]
  46cd00:	eb0e8780 	bl	80eb08 <_ZN6glitch7collada15CColladaFactory22createMaterialRendererERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_7SEffectEPKcSB_PNS0_14CRootSceneNodeE>
  46cd04:	e1a00004 	mov	r0, r4
  46cd08:	e28dd010 	add	sp, sp, #16	; 0x10
  46cd0c:	e8bd8010 	pop	{r4, pc}

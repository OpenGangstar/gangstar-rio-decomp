/* _ZN13CLightFactory11createSceneERKN6glitch7collada16CColladaDatabaseE
 * CLightFactory::createScene(glitch::collada::CColladaDatabase const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19093
 * Address: 0x0046c88c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19093
 * Status: analysis listing
 */

0046c88c <_ZN13CLightFactory11createSceneERKN6glitch7collada16CColladaDatabaseE>:
  46c88c:	e92d4010 	push	{r4, lr}
  46c890:	e1a04000 	mov	r4, r0
  46c894:	eb0e8c85 	bl	80fab0 <_ZN6glitch7collada15CColladaFactory11createSceneERKNS0_16CColladaDatabaseE>
  46c898:	e1a00004 	mov	r0, r4
  46c89c:	e8bd8010 	pop	{r4, pc}

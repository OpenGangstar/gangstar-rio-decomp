// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=0
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// CustomSkyBoxSceneNode::render() has 1992 bytes in place of 1940.
// This function has a file of its own because GCC's inlining limits and the order of the assertion blocks depend on the
// other functions in the file. The extern templates stand for instantiations in the rest of the original file.

#include "CustomSkyBoxSceneNode.h"

namespace glitch {
inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    object->drop();
}
}

extern template glitch::scene::IMesh *boost::intrusive_ptr<glitch::scene::IMesh>::operator->() const;
extern template boost::intrusive_ptr<glitch::scene::IMesh>::~intrusive_ptr();

// Draws the sky and everything that hangs in it with a far plane of its own and the far part of the depth range.
void CustomSkyBoxSceneNode::render(void *)
{
    using namespace glitch;
    video::IVideoDriver *driver = Application::s_application->getVideoDriver();
    scene::ICameraSceneNode *camera = CameraManager::getInstance()->getCamera();
    driver->setOption(2, false);
    if (!camera)
        return;

    if (gDrawSkybox) {
        driver->setDepthRange(g_midZVal, 1.0f);
        setVisible(true);
        camera->setFarValue(306000.0f);
        camera->render(0);

        core::vector3d<float> position = camera->getAbsolutePosition();
        position.Z = 0.0f;
        core::vector3d<float> target = camera->getTarget();
        target.Z = 0.0f;
        core::vector3d<float> direction = target - position;
        direction.normalize();
        skyNode->setRotation(core::quaternion(0.0f, 0.0f, static_cast<float>(atan2(direction.Y, direction.X))));
        skyNode->setScale(core::vector3d<float>(1.0f, 2.0f, 1.0f));
        setPosition(position);
        const float aspect = camera->getAspectRatio();
        setScale(core::vector3d<float>(120000.0f, 120000.0f, 120000.0f * aspect));

        if (sun) {
            sun->setVisible(sun->getHeight() > -50.0f);
            sun->setPositionHack();
        }
        if (!sun->isTrulyVisible() && moon) {
            moon->setVisible(true);
            moon->setPositionHack();
            moon->setVisible(moon->getHeight() > -50.0f);
        }
        updateAbsolutePosition(false);
        scene::SAnimateAndUpdateAbsolutePositionTraversal traversal(0.0f);
        traversal.traverse(this);

        void *const firstPass = reinterpret_cast<void *>(1);
        skyNode->render(firstPass);
        if (sun && sun->isTrulyVisible())
            static_cast<scene::IBillboard *>(sun.operator->())->render(firstPass);
        if (moon && moon->isTrulyVisible())
            static_cast<scene::IBillboard *>(moon.operator->())->render(firstPass);

        driver->setOption(2, true);
        int count = meshNodes.size();
        for (int i = 0; i < count; ++i) {
            boost::intrusive_ptr<scene::IMesh> mesh = meshNodes[i]->getMesh();
            for (unsigned int buffer = 0; buffer < mesh->getMeshBufferCount(); ++buffer)
                meshNodes[i]->render(reinterpret_cast<void *>(buffer + 1));
        }
        driver->setOption(2, false);
        if (unknown_170)
            unknown_170->render(firstPass);
        if (cityNode)
            cityNode->render(firstPass);

        camera->setFarValue(GetHiResFarPlaneDistance());
        camera->render(0);
        driver->setDepthRange(0.0f, g_midZVal);
        setVisible(false);
        if (sun)
            sun->setVisible(false);
        if (moon)
            moon->setVisible(false);
    } else {
        camera->setFarValue(GetHiResFarPlaneDistance());
        camera->render(0);
        driver->setDepthRange(0.0f, g_midZVal);
    }
}

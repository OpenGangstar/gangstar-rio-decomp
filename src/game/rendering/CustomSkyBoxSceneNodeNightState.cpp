// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-ipa-cp --param large-unit-insns=0 --param inline-unit-growth=19
// This function has a file of its own because GCC's inlining limits and the order of the assertion blocks depend on the
// other functions in the file. The extern templates stand for instantiations in the rest of the original file.
// ~intrusive_ptr<CVertexStreams> is only declared because retail calls it.

#include "CustomSkyBoxSceneNode.h"

namespace boost {
template <> intrusive_ptr<glitch::video::CVertexStreams>::~intrusive_ptr();
}

extern template boost::intrusive_ptr<const glitch::video::CVertexStreams>::~intrusive_ptr();
extern template glitch::scene::IMesh *boost::intrusive_ptr<glitch::scene::IMesh>::operator->() const;
extern template glitch::scene::CMeshBuffer *boost::intrusive_ptr<glitch::scene::CMeshBuffer>::operator->() const;
extern template glitch::video::CVertexStreams *boost::intrusive_ptr<glitch::video::CVertexStreams>::operator->() const;
extern template glitch::video::IBuffer *boost::intrusive_ptr<glitch::video::IBuffer>::operator->() const;

// Moves the vertices of the city down at night and back up by day.
void CustomSkyBoxSceneNode::setNightState(bool night)
{
    using namespace glitch;
    if (!cityNode || nightState == night)
        return;

    nightState = night;
    video::IVideoDriver *driver = GetVideoDriver();
    float offset = night ? 0.125f : 0.0f;
    // The name is inferred; retail restores the option after the smart pointers are released.
    struct OptionGuard {
        OptionGuard(video::IVideoDriver *driver) : driver(driver), saved(driver->getOption(1))
        {
            driver->setOption(1, false);
        }
        ~OptionGuard() { driver->setOption(1, saved); }

        video::IVideoDriver *driver;
        bool saved;
    } guard(driver);

    boost::intrusive_ptr<scene::IMesh> mesh = cityNode->getMesh();
    boost::intrusive_ptr<scene::CMeshBuffer> buffer(mesh->getMeshBuffer(0));
    boost::intrusive_ptr<video::CVertexStreams> streams = buffer->getVertexStreams();
    video::SVertexStream *stream = streams->getStream(video::EVA_UNKNOWN_1);
    unsigned char *data =
        static_cast<unsigned char *>(stream->buffer->map(video::EBMA_UNKNOWN_5)) + stream->offset;

    for (unsigned int i = 0; i < boost::intrusive_ptr<const video::CVertexStreams>(buffer->getVertexStreams())->getVertexCount(); ++i)
        reinterpret_cast<core::vector3d<float> *>(data + i * stream->stride)->Y = offset + cityVertexHeights[i].Y;

    if (data)
        stream->buffer->unmap();
}

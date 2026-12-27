// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-ipa-cp --param large-unit-insns=0 --param inline-unit-growth=1000
// This function has a file of its own because GCC's inlining limits and the order of the assertion blocks depend on the
// other functions in the file. The extern templates stand for instantiations in the rest of the original file.
// ~intrusive_ptr<CVertexStreams> is only declared because retail calls it.

#include "CustomSkyBoxSceneNode.h"

namespace boost {
template <> intrusive_ptr<glitch::video::CVertexStreams>::~intrusive_ptr();
}

extern template glitch::scene::IMesh *boost::intrusive_ptr<glitch::scene::IMesh>::operator->() const;

// Gives every vertex of the two cities one of two colors: the first above the horizon, the second below it.
void CustomSkyBoxSceneNode::setCityColor(glitch::video::SColor *colors)
{
    using namespace glitch;
    if (cityNode) {
        boost::intrusive_ptr<scene::IMesh> mesh = cityNode->getMesh();
        boost::intrusive_ptr<scene::CMeshBuffer> buffer = mesh->getMeshBuffer(0);
        boost::intrusive_ptr<video::CVertexStreams> streams = buffer->getVertexStreams();
        video::SVertexStream *stream = streams->getStream(video::EVA_COLOR0);
        unsigned char *data =
            static_cast<unsigned char *>(stream->buffer->map(video::EBMA_UNKNOWN_5)) + stream->offset;
        const video::SVertexStream *positionStream = buffer->getVertexStreams()->getStreams();
        const unsigned char *positions = positionStream->buffer->getData() + positionStream->offset;
        for (unsigned int i = 0; i < boost::intrusive_ptr<const video::CVertexStreams>(buffer->getVertexStreams())->getVertexCount(); ++i) {
            const core::vector3d<float> *position =
                reinterpret_cast<const core::vector3d<float> *>(positions + i * positionStream->stride);
            *reinterpret_cast<video::SColor *>(data + i * stream->stride) = colors[position->Z >= 0.0f ? 0 : 1];
        }
        if (data)
            stream->buffer->unmap();
    }
    if (unknown_170) {
        boost::intrusive_ptr<scene::IMesh> mesh = unknown_170->getMesh();
        boost::intrusive_ptr<scene::CMeshBuffer> buffer = mesh->getMeshBuffer(0);
        boost::intrusive_ptr<video::CVertexStreams> streams = buffer->getVertexStreams();
        video::SVertexStream *stream = streams->getStream(video::EVA_COLOR0);
        unsigned char *data =
            static_cast<unsigned char *>(stream->buffer->map(video::EBMA_UNKNOWN_5)) + stream->offset;
        const video::SVertexStream *positionStream = buffer->getVertexStreams()->getStreams();
        const unsigned char *positions = positionStream->buffer->getData() + positionStream->offset;
        for (unsigned int i = 0; i < boost::intrusive_ptr<const video::CVertexStreams>(buffer->getVertexStreams())->getVertexCount(); ++i) {
            const core::vector3d<float> *position =
                reinterpret_cast<const core::vector3d<float> *>(positions + i * positionStream->stride);
            *reinterpret_cast<video::SColor *>(data + i * stream->stride) = colors[position->Z >= 0.0f ? 0 : 1];
        }
        if (data)
            stream->buffer->unmap();
    }
}

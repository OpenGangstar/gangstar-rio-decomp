// Movie playback was left empty on Android; the Java side plays videos.
class MediaPlayerAndroid {
public:
    virtual void playMovie(const char *name);
    virtual void playMovie();
    virtual void stopMovie();
    virtual void pauseMovie();
    virtual bool isFinish();
};

void MediaPlayerAndroid::playMovie(const char *)
{
}

void MediaPlayerAndroid::playMovie()
{
}

void MediaPlayerAndroid::stopMovie()
{
}

void MediaPlayerAndroid::pauseMovie()
{
}

bool MediaPlayerAndroid::isFinish()
{
    return true;
}

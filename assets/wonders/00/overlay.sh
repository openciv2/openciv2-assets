# The finishing step: clip.mp4 (Gemini Omni's 8-second shot) -> wonder00.mp4 (11 s).
# The last frame held 3 s more, darkened from 2.2 s; the sound padded to 11 s and
# faded out.  No words: OpenCiv2 draws the wonder's name, then its effect, over the
# movie as it plays, in the game's language (src/platform/video.c: the caption, in
# Uncial Antiqua, at the times this movie once had them set in its picture: the
# name from 2.6 s to 6.4 s, the effect from 6.6 s to 10.4 s).  Run with ffmpeg in
# $FF, clip.mp4 as /w/in.mp4 (out: /w/out.mp4).
FF=$(python -c "import imageio_ffmpeg;print(imageio_ffmpeg.get_ffmpeg_exe())")
$FF -loglevel error -y -i /w/in.mp4 -filter_complex "[0:v]tpad=stop_mode=clone:stop_duration=3,eq=eval=frame:brightness='-0.16*min(1,max(0,(t-2.2)/1.2))':saturation='1-0.2*min(1,max(0,(t-2.2)/1.2))',fade=t=out:st=10.4:d=0.6[v];[0:a]apad=whole_dur=11,afade=t=out:st=9.4:d=1.6[a]" -map "[v]" -map "[a]" -t 11 -c:v libx264 -crf 20 -preset slow -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart /w/out.mp4

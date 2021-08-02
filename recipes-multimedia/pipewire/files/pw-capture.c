/* 
 * Copyright 2021 RDK Management
 * Licensed under the MIT License
 *
 * Permission is hereby granted, free of charge, to any person obtaining a
 * copy of this software and associated documentation files (the "Software"),
 * to deal in the Software without restriction, including without limitation
 * the rights to use, copy, modify, merge, publish, distribute, sublicense,
 * and/or sell copies of the Software, and to permit persons to whom the
 * Software is furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice (including the next
 * paragraph) shall be included in all copies or substantial portions of the
 * Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
 * THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
 * FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
 * DEALINGS IN THE SOFTWARE.
 */

/**
# This file contains code written by Wim Taymans.
# Copyright © 2018 Wim Taymans
# Licensed under the MIT License
**/

#include <spa/param/video/format-utils.h>
#include <spa/debug/types.h>
#include <spa/param/video/type-info.h>
 
#include <pipewire/pipewire.h>

static void on_process(void *userdata);
static void on_param_changed(void *userdata, uint32_t id, const struct spa_pod *param);
int main(int argc, char *argv[]);
void current_time(  char *sys_time);

struct data {
        struct pw_main_loop *loop;
        struct pw_stream *stream;
 
        struct spa_video_info format;
};

char acfilename[50] = { 0 };

static void on_process(void *userdata)
{
        struct data *data = userdata;
        struct pw_buffer *b;
        struct spa_buffer *buf;
        FILE* pFile;

	if( '\0' != acfilename[0] )
	{
            pFile = fopen(acfilename, "a+"); 

            if ((b = pw_stream_dequeue_buffer(data->stream)) == NULL) {
                pw_log_warn("out of buffers: %m");
                return;
            }

            buf = b->buffer;

            if (buf->datas[0].data == NULL)
                return;
 
	    fwrite(buf->datas[0].data,buf->datas[0].chunk->size,1,pFile);
	
	    fclose(pFile);
            
	    pw_stream_queue_buffer(data->stream, b);
	}
}
 
static void on_param_changed(void *userdata, uint32_t id, const struct spa_pod *param)
{
        struct data *data = userdata;
	struct pw_stream *stream = data->stream;
        uint8_t params_buffer[1024];
        struct spa_pod_builder b = SPA_POD_BUILDER_INIT(params_buffer, sizeof(params_buffer));
        const struct spa_pod *params[5];

 
        if (param == NULL || id != SPA_PARAM_Format)
                return;
 
        if (spa_format_parse(param,
                        &data->format.media_type,
                        &data->format.media_subtype) < 0)
                return;
 
        if (data->format.media_type != SPA_MEDIA_TYPE_video )
                return;
 
        if( data->format.media_subtype == SPA_MEDIA_SUBTYPE_raw )	
	{
	    if( spa_format_video_raw_parse(param, &data->format.info.raw) >= 0 )
	    {
                printf("got video format:\n");
                printf("  format: %d (%s)\n", data->format.info.raw.format,
                        spa_debug_type_find_name(spa_type_video_format,
                                data->format.info.raw.format));
                printf("  size: %dx%d\n", data->format.info.raw.size.width,
                        data->format.info.raw.size.height);
                printf("  framerate: %d/%d\n", data->format.info.raw.framerate.num,
                        data->format.info.raw.framerate.denom);
	    }
	}

        if( data->format.media_subtype == SPA_MEDIA_SUBTYPE_h264 )
        {
            if( spa_format_video_h264_parse(param, &data->format.info.h264) >= 0 )
            {
                printf("got video format: H264\n");
/*                printf("  format: %d (%s)\n", data->format.info.h264.stream_format,
                        spa_debug_type_find_name(spa_type_video_format,
                                data->format.info.h264.stream_format));*/
                printf("  size: %dx%d\n", data->format.info.h264.size.width,
                        data->format.info.h264.size.height);
                printf("  framerate: %d/%d\n", data->format.info.h264.framerate.num,
                        data->format.info.h264.framerate.denom);
            }
        }
               /* a SPA_TYPE_OBJECT_ParamBuffers object defines the acceptable size,
         * number, stride etc of the buffers */

        params[0] = spa_pod_builder_add_object(&b,
                SPA_TYPE_OBJECT_ParamBuffers, SPA_PARAM_Buffers,
                SPA_PARAM_BUFFERS_dataType, SPA_POD_CHOICE_FLAGS_Int((1<<SPA_DATA_MemPtr)));

                /* we are done */
        pw_stream_update_params(stream, params, 1);

}
 
static const struct pw_stream_events stream_events = {
        PW_VERSION_STREAM_EVENTS,
        .param_changed = on_param_changed,
        .process = on_process,
};
 
int main(int argc, char *argv[])
{
        struct data data = { 0, };
        const struct spa_pod *params[1];
        uint8_t buffer[1024];
        struct spa_pod_builder b = SPA_POD_BUILDER_INIT(buffer, sizeof(buffer));
	char sys_time[25] = { 0 };
 
        pw_init(&argc, &argv);
 
	current_time( &sys_time );

	sprintf( acfilename, "/tmp/pipewire%s.h264", &sys_time );

	printf("\n File Name %s\n",acfilename);

        data.loop = pw_main_loop_new(NULL);
 
        data.stream = pw_stream_new_simple(
                        pw_main_loop_get_loop(data.loop),
                        "video-capture",
                        pw_properties_new(
                                PW_KEY_MEDIA_TYPE, "Video",
                                PW_KEY_MEDIA_CATEGORY, "Capture",
                                PW_KEY_MEDIA_ROLE, "Camera",
                                NULL),
                        &stream_events,
                        &data);

#if 0
        params[0] = spa_pod_builder_add_object(&b,
                SPA_TYPE_OBJECT_Format, SPA_PARAM_EnumFormat,
                SPA_FORMAT_mediaType,       SPA_POD_Id(SPA_MEDIA_TYPE_video),
                SPA_FORMAT_mediaSubtype,    SPA_POD_Id(SPA_MEDIA_SUBTYPE_raw),
                SPA_FORMAT_VIDEO_format,    SPA_POD_CHOICE_ENUM_Id(7,
                                                SPA_VIDEO_FORMAT_RGB,
                                                SPA_VIDEO_FORMAT_RGB,
                                                SPA_VIDEO_FORMAT_RGBA,
                                                SPA_VIDEO_FORMAT_RGBx,
                                                SPA_VIDEO_FORMAT_BGRx,
                                                SPA_VIDEO_FORMAT_YUY2,
                                                SPA_VIDEO_FORMAT_I420),
                SPA_FORMAT_VIDEO_size,      SPA_POD_CHOICE_RANGE_Rectangle(
                                                &SPA_RECTANGLE(320, 240),
                                                &SPA_RECTANGLE(32, 32),
                                                &SPA_RECTANGLE(3280, 2464)),
                SPA_FORMAT_VIDEO_framerate, SPA_POD_CHOICE_RANGE_Fraction(
                                                &SPA_FRACTION(25, 1),
                                                &SPA_FRACTION(0, 1),
                                                &SPA_FRACTION(1000, 1)));
#endif

        params[0] = spa_pod_builder_add_object(&b,
                SPA_TYPE_OBJECT_Format, SPA_PARAM_EnumFormat,
                SPA_FORMAT_mediaType,       SPA_POD_Id(SPA_MEDIA_TYPE_video),
                SPA_FORMAT_mediaSubtype,    SPA_POD_Id(SPA_MEDIA_SUBTYPE_h264),
                SPA_FORMAT_VIDEO_format,   SPA_POD_Id(SPA_VIDEO_FORMAT_ENCODED),
                SPA_FORMAT_VIDEO_size,      SPA_POD_Rectangle(&SPA_RECTANGLE(320, 240)),
                SPA_FORMAT_VIDEO_framerate, SPA_POD_CHOICE_RANGE_Fraction(
                                                &SPA_FRACTION(25, 1),
                                                &SPA_FRACTION(0, 1),
                                                &SPA_FRACTION(1000, 1)));
 
        pw_stream_connect(data.stream,
                          PW_DIRECTION_INPUT,
                          argc > 1 ? (uint32_t)atoi(argv[1]) : PW_ID_ANY,
                          PW_STREAM_FLAG_AUTOCONNECT |
                          PW_STREAM_FLAG_MAP_BUFFERS,
                          params, 1);
 
        pw_main_loop_run(data.loop);
 
        pw_stream_destroy(data.stream);
        pw_main_loop_destroy(data.loop);
 
        return 0;
}

void current_time(  char *sys_time)
{
    time_t time_now;
    struct tm *timeinfo;

    if ( NULL != sys_time )
    {
        time( &time_now );
        timeinfo = localtime( &time_now );

        strftime( sys_time, 21, "%F:%T", timeinfo );  //Setting format of time
    }
}

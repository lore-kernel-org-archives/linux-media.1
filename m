Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583359;
	b=OnkVUoS46avgY6SPUHNmk9fPqbKI9ipM9js0BGGmc6T/PEEUY2rGYaff4mJz7HlDxViJ
	 trCS0jlCKSPRQgPJWGey23wZGb/4BNeHggJaHirhfY3sCt90gK1V1YMALs3c43qJ1aoj1
	 iVWfkhudQMoUKs/GaoHNzIkjl1TrOEaBOfsusRWncc22i+y0Y1D/gRLYSknnIPPCssqWg
	 wxB/0cXqQmoVjAKZfH/RefXzbFHdHEWlSTzb26yLbxwolOLDhXCC4J0Lny4RId5Z5x0T9
	 ARUvaZNJehKIiPZu4NEtIGR+8H4ka+FoTthEnY7l0vDFJGJy7/dX5IMJ6Ev+OaDFzBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583359;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=tDYxnRG1qPKqN4dY+jU4aTS5HqJs8t1rtPk25YOKXt4=;
	b=jvDQH9VcZtgNxQ/8R+hikVjsO8Vr+Uksq27hxQ0zKEmKV9FSyX6J5Rjx014dIdFi9U1j
	 6bJAla5N6wwDCJXNzb5mfZWFZ4YQ+bp+Gi/4/SeBbz0QNyxiYT69e6DoMqdrlYmL/WjUn
	 EXN4kyZRgt3Q+DkFkZ/z/pCvheXjste5y2T/wwH5GUoScrOmeiTUEOL7s9ZtDJn91JsJk
	 niWyOfg4q/GruD/QscYTVB4MUKs0rOIHDi0maWEh/SqxOeX4KhzCE0kYZZTGx4SRHgxG9
	 kl1tp2e0ViKtwC3LxRxqraaEMBDY2INwECkQcMIdQtI0ea43o3Fnz6RoCWhPcTUaYig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=i150nS2D;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5051E606A32D;
	Fri, 18 Dec 2026 08:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5051E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=i150nS2D
Received: from ideasonboard.com (unknown [IPv6:2001:b07:6462:5de2:520d:d7a3:63ca:99e8])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 7DFFE145C;
	Fri, 18 Dec 2026 09:39:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797583184;
	bh=DkoAPHfozvRhIpgtvyYuYCsguDuNJg2vwXQPyVTbg/U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=i150nS2DjhmSdGXkban6KgXeVPyOLLXmIcSYzblSOu6IbNpUTYsdRGpkyKAWxvOOR
	 WeBp0N5inUCjxUp68aMNytsIHcKJUYK4bB1psOwgaWr4GRVTKVTEk+Q7KBLyVlptEM
	 q2SYc/wjjJRfOXHEMOzGY4OXFzjHprOIkV4JaNOE=
Date: Fri, 18 Dec 2026 09:42:31 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Jai Luthra <jai.luthra@ideasonboard.com>
Cc: Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Tomasz Figa <tfiga@chromium.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Hans Verkuil <hans@jjverkuil.nl>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	Naushir Patuck <naush@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Paul Elder <paul.elder@ideasonboard.com>, linux-media@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 4/5] media: platform: broadcom: Add bcm2835-isp driver
Message-ID: <ayTse8pw5k2a9hL8@zed>
References: <20261118-b4-vchiq-isp-v7-0-b8c81d193abf@ideasonboard.com>
 <20261118-b4-vchiq-isp-v7-4-b8c81d193abf@ideasonboard.com>
 <ax-rbSt2rNoq3bYY@zed>
 <179753354930.199878.6617830684316040779@freya>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179753354930.199878.6617830684316040779@freya>

Hi Jai

On Fri, Dec 18, 2026 at 12:22:29AM +0530, Jai Luthra wrote:
> Hi Jacopo,
>
> Quoting Jacopo Mondi (2026-12-14 15:44:50)
> > Hi Jai, a few more nitpicks while having worked a bit more on the
> > driver
> >
>
> Thanks for the second-pass of review. I've fixed most of the nits, except
> some, mostly those that deal with the firmware. Only quoting those below:
>

Thanks for addressing my comments

> > On Wed, Nov 18, 2026 at 11:38:17PM +0530, Jai Luthra wrote:
> > > From: Naushir Patuck <naush@raspberrypi.com>
> > >
> > > The BCM2835 ISP is a fixed-function hardware block that performs image
> > > processing on Bayer, RGB, and YUV frames. It produces two processed
> > > video outputs at different resolutions and can generate statistics for
> > > Bayer inputs. The hardware is not accessible directly, so this driver
> > > programs it through the VCHIQ MMAL interface.
> > >
> > > As the topology cannot be represented as a simple V4L2 M2M device, we
> > > register a media device with 5 video nodes: one output (sink), two
> > > capture (processed frames), one metadata capture (statistics), and one
> > > metadata output (config parameters). The VCHIQ firmware supports two
> > > concurrent users, so instantiate two identical media graphs.
> > >
> > > ISP configuration uses the V4L2 extensible parameters framework through
> > > the dedicated params node, allowing userspace to batch multiple
> > > parameter blocks (black level, gamma, CCM, lens shading, etc.) in a
> > > single buffer that is applied on the next frame boundary.
> > >
> > > Signed-off-by: Naushir Patuck <naush@raspberrypi.com>
> > > Co-developed-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > > Co-developed-by: Jai Luthra <jai.luthra@ideasonboard.com>
> > > Signed-off-by: Jai Luthra <jai.luthra@ideasonboard.com>
> > > Tested-by: Paul Elder <paul.elder@ideasonboard.com>
> > > Reviewed-by: Paul Elder <paul.elder@ideasonboard.com>
> > > ---
> > > Changes in v6:
> > > - Update usage of vc_sm_cma_int_handle() which is now renamed to
> > >   vc_sm_cma_get_vc_handle()
> > > Changes in v5:
> > > - Fix warnings reported by media-ci (coccinelle, smatch etc.)
> > >   - Use struct_group() around the fields we want to memcpy from UAPI param
> > >     struct to the anonymous structs inside mmal_parameter_isp_parameters
> > >   - Don't use complicated pointer arithmetic and instead write
> > >     mmal_param->_mmal_substruct.update = 1 explicitly
> > >   - Only check for IS_ERR and not IS_ERR_OR_NULL for output of
> > >     vb2_core_expbuf_dmabuf()
> > >   - Check node->id against array bounds
> > > Changes in v4:
> > > - Set ISP_NUM_INSTANCES to 1 until we have proper support for
> > >   multiplexing ISP instances (Laurent)
> > > - Add a new struct mmal_parameter_isp_parameters {} in mmal-parameters.h
> > >   to send combined updates the firmware (Dave)
> > > - Rework bcm2835-isp-params.c to use the above and save expensive
> > >   messages over IPC boundary (Dave)
> > > - Test if the firmware supports the single struct, and fail with an
> > >   error message asking the user to update their firmware if not (Dave)
> > > - Check for retval of isp_set_param() and print error messages if it
> > >   fails
> > > - Various cleanups and suggestions (Paul)
> > > ---
> > >  Documentation/admin-guide/media/bcm2835-isp.dot    |   14 +
> > >  Documentation/admin-guide/media/bcm2835-isp.rst    |   78 +
> > >  Documentation/admin-guide/media/v4l-drivers.rst    |    1 +
> > >  .../userspace-api/media/v4l/meta-formats.rst       |    1 +
> > >  .../media/v4l/metafmt-bcm2835-isp.rst              |  108 ++
> > >  MAINTAINERS                                        |    9 +
> > >  drivers/media/platform/broadcom/Kconfig            |    1 +
> > >  drivers/media/platform/broadcom/Makefile           |    1 +
> > >  .../media/platform/broadcom/bcm2835-isp/Kconfig    |   15 +
> > >  .../media/platform/broadcom/bcm2835-isp/Makefile   |    4 +
> > >  .../broadcom/bcm2835-isp/bcm2835-isp-common.h      |   50 +
> > >  .../broadcom/bcm2835-isp/bcm2835-isp-fmts.h        |  558 ++++++++
> > >  .../broadcom/bcm2835-isp/bcm2835-isp-params.c      |  516 +++++++
> > >  .../broadcom/bcm2835-isp/bcm2835-v4l2-isp.c        | 1494 ++++++++++++++++++++
> > >  drivers/media/v4l2-core/v4l2-ioctl.c               |    2 +
> > >  include/linux/raspberrypi/mmal-parameters.h        |  155 +-
> > >  include/uapi/linux/media/broadcom/bcm2835-isp.h    |  530 +++++++
> > >  include/uapi/linux/videodev2.h                     |    2 +
> > >  18 files changed, 3527 insertions(+), 12 deletions(-)
> > >
> > > diff --git a/Documentation/admin-guide/media/bcm2835-isp.dot b/Documentation/admin-guide/media/bcm2835-isp.dot
> > > new file mode 100644
> > > index 000000000000..cda3defe2d99
> > > --- /dev/null
> > > +++ b/Documentation/admin-guide/media/bcm2835-isp.dot
>
> ...
>
> >
> > > +V4L2 extensible parameters framework using a dedicated params node.
> > > +
> > > +The media topology registered by the driver is represented below:
> > > +
> > > +.. _bcm2835-isp-topology:
> > > +
> > > +.. kernel-figure:: bcm2835-isp.dot
> > > +    :alt:   Diagram of the default media pipeline topology
> > > +    :align: center
> > > +
> > > +The media graph registers the following video device nodes:
> > > +
> > > +- bcm2835-isp-output0: output device that queues frames to the ISP input.
> > > +- bcm2835-isp-capture0: capture device for the main processed output.
> > > +- bcm2835-isp-capture1: capture device for the secondary processed output.
> > > +- bcm2835-isp-stats2: metadata capture device for ISP statistics.
> >
> > why is this 'stats2' ? where are stats0 and stats1 ?
> >
> > Same question for output0, there are no other outputs what does the 0
> > means ?
> >
>
> The numbers are mostly to match with the MMAL instance port numbers, but I
> agree stats2 is a bit odd. Ah maybe I should directly set node->name and
> drop node->id altogether.
>
> > Also, and this might be just me, yes it's a V4L2 output device, but
> > naming the node where frames are input to 'output' is not ideal imho.
> > I would be fine with 'input' here, but I'll let you decide if it's
> > worth it or not
> >
>
> I see for PiSP we use the input/output terminology for userspace, so I
> think we can switch it to that here too for consistency.
>
> While I am avoiding changes that break userspace between downstream and
> upstream, but in this case we have already diverged for the node names
> before. (And unicam is also using different node names)
>

Thanks, aligning to pisp I think it's nice.

> >
> > > +- bcm2835-isp-params: metadata output device for ISP configuration parameters.
> > > +
> > > +bcm2835-isp-output0
> > > +-------------------
> > > +
> > > +Frames to be processed by the ISP are queued to `bcm2835-isp-output0`. Supported
> > > +input formats include Bayer, RGB, and YUV.
> > > +
> > > +bcm2835-isp-capture0, bcm2835-isp-capture1
> > > +------------------------------------------
> > > +
> > > +The two capture devices return processed images in YUV or RGB formats. The
> > > +secondary output is typically used for a lower-resolution stream.
> > > +
> > > +bcm2835-isp-stats2
> > > +------------------
> > > +
> > > +The `bcm2835-isp-stats2` node provides per-frame statistics for Bayer inputs as
> > > +metadata buffers. The metadata format is described at
> > > +:ref:`v4l2-meta-fmt-bcm2835-isp-stats`.
> > > +
> > > +bcm2835-isp-params
> > > +------------------
> > > +
> > > +The `bcm2835-isp-params` node accepts configuration buffers that define the ISP
> > > +processing parameters to apply on the next frame boundary. The metadata format
> > > +is described at :ref:`v4l2-meta-fmt-bcm2835-isp-params`.
>
> ...
>
> > > +/*
> > > + * Maximum frame dimension of 16384 pixels.  Even though the ISP runs in tiles,
> > > + * have a sensible limit so that we do not create an excessive number of tiles
> > > + * to process.
> > > + */
> > > +#define MAX_DIM 16384U
> >
> > I would make this explicit _WIDTH and _HEIGHT
> >
>
> Why? I don't see the point given this is anyway arbitrary.

Ah, I thought it came directly from the fw interface

> If there were some hardware constraints for width or height specifically it
> would make more sense.
>

I see

> > > +/*
> > > + * Minimum frame dimension of 64 pixels.  Anything lower, and the tiling
> > > + * algorithm may not be able to cope when applying filter context.
> > > + */
> > > +#define MIN_DIM 64U
> > > +
> > > +/* Timeout for stop_streaming to allow all buffers to return */
> > > +#define COMPLETE_TIMEOUT (2 * HZ)
> >
> > That's quite a timeout, but if it involves firmware, I won't bother
> > asking the reasons behind it
> >
>
> Everything involves the firmware, the driver is mostly a V4L2 abstraction
> layer :-)
>
> > > +
> > > +/* Per-queue, driver-specific private data */
> > > +struct bcm2835_isp_q_data {
> >
> > This really is the node format
> >
> > > +	/*
> > > +	 * These parameters should be treated as gospel, with everything else
> > > +	 * being determined from them.
> > > +	 */
> >
> > I fail to get what this actually means
> >
>
> I'm of course not the original author, but I guess this means we derive all
> MMAL port settings using the values popoulated in this struct as the
> ultimate source of truth.
>
> I'll drop the existing comments and replace it with this on top:
>
> /* Current active V4L2 format for the node, used to configure the MMAL port. */

Thanks

>
> As for renaming the struct, if Raspberry Pi folks call this q_data
> consistently, which they do, I'm happy with that. Bikeshedding on naming
> of an internal struct for a decade old device seems a bit pointless :-)
>

Well, it might be, but let's at least agree bcm2835_isp_q_data is not
that expressive as a name :)

> > > +	unsigned int bytesperline;
> > > +	unsigned int width;
> > > +	unsigned int height;
> > > +	unsigned int sizeimage;
> > > +	enum v4l2_colorspace colorspace;
> > > +	enum v4l2_ycbcr_encoding ycbcr_enc;
> > > +	enum v4l2_xfer_func xfer_func;
> > > +	enum v4l2_quantization quantization;
> > > +	const struct bcm2835_isp_fmt *fmt;
> > > +};
>
> ...
>
> > > +
> > > +	for (i = 0; i < ARRAY_SIZE(translations); i++) {
> > > +		if (color_space == translations[i].v4l2_value)
> > > +			return translations[i].mmal_value;
> > > +	}
> > > +
> > > +	return MMAL_COLOR_SPACE_UNKNOWN;
> > > +}
> > > +
> > > +static void setup_mmal_port_format(struct bcm2835_isp_node *node,
> > > +				   struct vchiq_mmal_port *port)
> > > +{
> > > +	struct bcm2835_isp_q_data *q_data = &node->q_data;
> > > +
> > > +	port->format.encoding = q_data->fmt->mmal_fmt;
> > > +	/* Raw image format - set width/height */
> > > +	port->es.video.width = (q_data->bytesperline << 3) / q_data->fmt->depth;
> >
> > Reading get_bytesperline() and this I'm not sure I understand the fw
> > expectations on the image size, but that's unrelated to the driver,
> > I'm just curious
> >
>
> I know as much as you do :-)
>

Honestly, the handling of stride and bytesperline is the only thing
which is not clear to me, even in the last version.

> > > +	port->es.video.height = q_data->height;
> > > +	port->es.video.crop.width = q_data->width;
> > > +	port->es.video.crop.height = q_data->height;
> > > +	port->es.video.crop.x = 0;
> > > +	port->es.video.crop.y = 0;
> > > +	port->es.video.color_space = translate_color_space(q_data->colorspace);
> > > +};
> > > +
> > > +static int setup_mmal_port(struct bcm2835_isp_node *node)
> > > +{
> > > +	struct bcm2835_isp_dev *dev = node_get_dev(node);
> > > +	unsigned int enable = 1;
> > > +	int ret;
> > > +
> > > +	v4l2_dbg(2, debug, &dev->v4l2_dev, "%s: setup %s[%d]\n", __func__,
> > > +		 node->name, node->id);
> > > +
> > > +	vchiq_mmal_port_parameter_set(dev->mmal_instance, node->port,
> > > +				      MMAL_PARAMETER_ZERO_COPY, &enable,
> > > +				      sizeof(enable));
> > > +	setup_mmal_port_format(node, node->port);
> > > +	ret = vchiq_mmal_port_set_format(dev->mmal_instance, node->port);
> > > +	if (ret < 0) {
> > > +		v4l2_dbg(1, debug, &dev->v4l2_dev,
> > > +			 "%s: vchiq_mmal_port_set_format failed\n",
> > > +			 __func__);
> > > +		return ret;
> > > +	}
> > > +
> > > +	if (node->q_data.sizeimage < node->port->minimum_buffer.size) {
> > > +		v4l2_err(&dev->v4l2_dev,
> > > +			 "buffer size mismatch sizeimage %u < min size %u\n",
> > > +			 node->q_data.sizeimage,
> > > +			 node->port->minimum_buffer.size);
> > > +		return -EINVAL;
> > > +	}
> > > +
> > > +	return 0;
> > > +}
> > > +
> > > +static int bcm2835_isp_mmal_buf_cleanup(struct mmal_buffer *mmal_buf)
> > > +{
> > > +	mmal_vchi_buffer_cleanup(mmal_buf);
> > > +
> > > +	if (mmal_buf->dma_buf) {
> > > +		dma_buf_put(mmal_buf->dma_buf);
> > > +		mmal_buf->dma_buf = NULL;
> > > +	}
> > > +
> > > +	return 0;
> > > +}
> > > +
> > > +static int bcm2835_isp_node_queue_setup(struct vb2_queue *q,
> > > +					unsigned int *nbuffers,
> > > +					unsigned int *nplanes,
> > > +					unsigned int sizes[],
> > > +					struct device *alloc_devs[])
> > > +{
> > > +	struct bcm2835_isp_node *node = vb2_get_drv_priv(q);
> > > +	unsigned int size;
> > > +
> > > +	if (setup_mmal_port(node))
> > > +		return -EINVAL;
> > > +
> > > +	size = node->q_data.sizeimage;
> > > +	if (size == 0) {
> >
> > This is not possible as setup_mmal_port() checks that
> >
> >
> > 	if (node->q_data.sizeimage < node->port->minimum_buffer.size) {
> > 		return -EINVAL;
> >
>
> node->port->minimum_buffer.size and node->q_data.sizeimage (for stats) are
> all populated by values that come from firmware messages.
>
> It may be a good idea to keep these around as sanity checks, even if the
> firmware might not see much changes these days that could break it.

Ah ok, if they come from fw then it make sense to validate them

>
> ...
>
> > > +static void bcm2835_isp_node_stop_streaming(struct vb2_queue *q)
> > > +{
> > > +	struct bcm2835_isp_node *node = vb2_get_drv_priv(q);
> > > +	struct bcm2835_isp_dev *dev = node_get_dev(node);
> > > +	int ret;
> > > +
> > > +	v4l2_dbg(1, debug, &dev->v4l2_dev, "%s: node %s[%d], mmal port %p\n",
> > > +		 __func__, node->name, node->id, node->port);
> > > +
> > > +	init_completion(&dev->frame_cmplt);
> > > +
> > > +	/* Disable MMAL port - this will flush buffers back */
> > > +	ret = vchiq_mmal_port_disable(dev->mmal_instance, node->port);
> > > +	if (ret)
> > > +		v4l2_err(&dev->v4l2_dev,
> > > +			 "%s: Failed disabling %s port, ret %d\n", __func__,
> > > +			 node_is_output(node) ? "i/p" : "o/p",
> > > +			 ret);
> > > +
> > > +	while (atomic_read(&node->port->buffers_with_vpu)) {
> > > +		v4l2_dbg(1, debug, &dev->v4l2_dev,
> > > +			 "%s: Waiting for buffers to be returned - %d outstanding\n",
> > > +			 __func__, atomic_read(&node->port->buffers_with_vpu));
> > > +		ret = wait_for_completion_timeout(&dev->frame_cmplt,
> > > +						  COMPLETE_TIMEOUT);
> > > +		if (ret <= 0) {
> > > +			v4l2_err(&dev->v4l2_dev,
> > > +				 "%s: Timeout waiting for buffers to be returned - %d outstanding\n",
> > > +				 __func__,
> > > +				 atomic_read(&node->port->buffers_with_vpu));
> > > +			break;
> > > +		}
> > > +	}
> > > +
> > > +	atomic_dec(&dev->num_streaming);
> >
> > I understand it's tiny but I guess there might be a window here
> >
> > thread 1                thread 2
> >
> > atomic_dec = 1
> >                         atomic_dec = 0
> >
> > atomic_read = 0         atomic_read = 0
> >
> > I would rather use a spinlock here to protect access to
> > num_streaming by caching its value
> >
> >         unsigned int num_streaming;
> >         scoped_guard(spinlock_irq, &dev->lock) {
> >                 atomic_dec(&dev->num_streaming);
> >                 num_streaming = atomic_read(&dev->num_streaming);
> >         }
> >
> >         if (num_streaming == 0) {
> >
> >         }
> >
> > If you always protect num_streaming with the spinlock I guess you can
> > even avoid using atomic_t
> >
>
> Spinlocks seem to be an overkill, I found out about `atomic_dec_and_test`
> which seems well suited here.

Ah, even nicer yes

>
> > > +	/* If all ports disabled, then disable the component */
> > > +	if (atomic_read(&dev->num_streaming) == 0) {
> > > +		ret = bcm2835_isp_params_drop_ls_ref(dev->params);
> > > +		if (ret) {
> > > +			v4l2_err(&dev->v4l2_dev,
> > > +				 "%s: Failed dropping LS buffer, ret %d\n",
> > > +				 __func__, ret);
> > > +		}
>
> ...
>
> > > +	v4l2_dbg(1, debug, &dev->v4l2_dev,
> > > +		 "%s: Calculated bpl as %u, size %u\n", __func__,
> > > +		 q_data->bytesperline, q_data->sizeimage);
> > > +
> > > +	setup_mmal_port_format(node, node->port);
> > > +	ret = vchiq_mmal_port_set_format(dev->mmal_instance, node->port);
> > > +	if (ret) {
> > > +		v4l2_err(&dev->v4l2_dev,
> > > +			 "%s: Failed vchiq_mmal_port_set_format on port, ret %d\n",
> > > +			 __func__, ret);
> > > +		ret = -EINVAL;
> > > +	}
> > > +
> > > +	if (q_data->sizeimage < node->port->minimum_buffer.size) {
> >
> > Can this happen ?
> >
>
> <It may be a good idea to keep these around as sanity checks, even if the
> firmware doesn't really change much these days>
>

Ack

> > > +		v4l2_err(&dev->v4l2_dev,
> > > +			 "%s: Current buffer size of %u < min buf size %u - driver mismatch to MMAL\n",
> > > +			 __func__,
> > > +			 q_data->sizeimage,
> > > +			 node->port->minimum_buffer.size);
> > > +		ret = -EINVAL;
> > > +	}
> > > +
> > > +	v4l2_dbg(1, debug, &dev->v4l2_dev,
> > > +		 "%s: Set format for type %d, wxh: %dx%d, fmt: %08x, size %u\n",
> > > +		 __func__, f->type, q_data->width, q_data->height,
> > > +		 q_data->fmt->fourcc, q_data->sizeimage);
> > > +
> > > +	return ret;
> > > +}
>
> ...
>
> > > +	switch (queue->type) {
> > > +	case V4L2_BUF_TYPE_VIDEO_OUTPUT:
> > > +		vfd->device_caps = V4L2_CAP_VIDEO_OUTPUT | V4L2_CAP_STREAMING;
> > > +		node->id = index;
> > > +		node->vfl_dir = VFL_DIR_TX;
> > > +		node->name = "output";
> > > +		if (node->id >= ARRAY_SIZE(dev->component->input))
> > > +			return -EINVAL;
> >
> > How is this possible ?
> >
>
> While the number of ISP inputs and outputs are assumed to be fixed by the
> driver, the arrays for input/output nodes in dev->component are populated
> by the firmware on runtime.

What I meant is that

        ARRAY_SIZE(dev->component->input)

will always return MAX_PORT_COUNT, it doesn't give you back the number
of actually allocated ports.

There are other fields that seem to be for that purpose:

struct vchiq_mmal_component {
	bool in_use;
	bool enabled;
	u32 handle;  /* VideoCore handle for component */
	u32 inputs;  /* Number of input ports */
	u32 outputs; /* Number of output ports */
	u32 clocks;  /* Number of clock ports */
	struct vchiq_mmal_port control; /* control port */
	struct vchiq_mmal_port input[MAX_PORT_COUNT]; /* input ports */
	struct vchiq_mmal_port output[MAX_PORT_COUNT]; /* output ports */
	struct vchiq_mmal_port clock[MAX_PORT_COUNT]; /* clock ports */
	u32 client_component;	/* Used to ref back to client struct */
};

>
> Of course, I am not aware of a different number of input or output nodes
> exposed by any firmware variant for BCM2835 derivative SoCs, but I am not
> the best person on firmware questions. I will keep this around though as it
> doesn't hurt.

It doesn't, but in this way it's a bit pointless

Thanks
  j
>
> > > +		node->port = &dev->component->input[node->id];
> > > +		break;
> > > +	case V4L2_BUF_TYPE_VIDEO_CAPTURE:
> > > +		vfd->device_caps = V4L2_CAP_VIDEO_CAPTURE | V4L2_CAP_STREAMING;
> > > +		/* First Capture node starts at id 0, etc. */
> > > +		node->id = index - BCM2835_ISP_NUM_OUTPUTS;
> > > +		node->vfl_dir = VFL_DIR_RX;
> > > +		node->name = "capture";
> > > +		if (node->id >= ARRAY_SIZE(dev->component->output))
> > > +			return -EINVAL;
> > > +		node->port = &dev->component->output[node->id];
> > > +		break;
> > > +	case V4L2_BUF_TYPE_META_CAPTURE:
> > > +		vfd->device_caps = V4L2_CAP_META_CAPTURE | V4L2_CAP_STREAMING;
> > > +		node->id = index - BCM2835_ISP_NUM_OUTPUTS;
> > > +		node->vfl_dir = VFL_DIR_RX;
> > > +		node->name = "stats";
> > > +		if (node->id >= ARRAY_SIZE(dev->component->output))
> > > +			return -EINVAL;
> > > +		node->port = &dev->component->output[node->id];
> > > +		break;
> > > +	}
> > > +
> ...
>
> > > +/* Unregister one of the /dev/video<N> nodes associated with the ISP. */
> > > +static void bcm2835_unregister_node(struct bcm2835_isp_node *node)
> > > +{
> > > +	struct bcm2835_isp_dev *dev = node_get_dev(node);
> > > +
> > > +	v4l2_dbg(2, debug, &dev->v4l2_dev,
> > > +		 "Unregistering node %s[%d] device node /dev/video%d\n",
> > > +		 node->name, node->id, node->vfd.num);
> > > +
> > > +	if (node->registered) {
> > > +		video_unregister_device(&node->vfd);
> > > +		vb2_queue_release(&node->queue);
> >
> > Or use
> >                 vb2_video_unregister_device();
> >
> > That's it, mostly nitpicking, hope it's not too much of it before your
> > next version.
> >
> > Thanks
> >   j
> >
>
> Thanks,
>     Jai

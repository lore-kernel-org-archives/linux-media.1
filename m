Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533560;
	b=bGmnnVr+bMWKYsl2Z7807k9pHzQAuhYSE1WCB0FpfWR6h2H7SKtf0GWJAw2zurHACVdk
	 2znOxL2fnJRc+U1vvGGD1YnXzmQL3W15F5Vpyv3vo51KXN23V6BvLoe/Pst9HdXXAd4EJ
	 hpWEogoSOStawIg+X3482LFB+zclM4OeWoEFGX2flg4qkSdzhZvS3+7ebFC5aHB5mDkH/
	 oaP3H+LDiqpjyBiAAPfyCTP7jRP9sCweZ+59h0UFRIimoYKuhaiHH526Ek1TzTLzPkCJ4
	 y7chBXNpjYooAVCsnFoyYGjDIykcTnoXCh1kV7jMejdkXADEoHwH/U5iq0EWFHbk1Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533560;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:In-Reply-To:References:Subject:From:Cc:To:
	 Date:Message-ID:User-Agent;
	bh=UDuE5c/lhwuR7Zjs7ThfrgsJKLwsKkaga2ZFnCxwQCY=;
	b=dujzIE879FEHMb0yPLQmK3kFb8dmyettXse0dmCOGVzRNk4dumou/TEMap5pS2FDSqzJ
	 15ndk92UFcHDYr1pC0WeNPggJMw8VxO2SzxlDgE0V5hdEBBbVR1Qh7Pxri7RmWkCya0ul
	 c5wRpilqaP4dkITO4AXtECiwO+jBP34F/JmLebIVSJ4iQTee7Mry7iNaiIcZmI4T1YE+k
	 gDtFwCUKfAtNlnc47FJcRj4SC9yXWL2eSQBwWWOJ75YfIu6/sT+hx2rS0H/CiqmZMgg4C
	 eHYyZV9FHwCdfZ/Ugd+AIH9cQBMA56gepIlR7xqTSXElFI6p5ZFlexkPBlhfiMOFijQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=BtPaS0qA;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346FC606A329;
	Thu, 17 Dec 2026 18:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346FC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=BtPaS0qA
Received: from mail.ideasonboard.com (unknown [IPv6:2401:4900:1c31:3f3e:cf6e:7423:f24d:a1ef])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 31B3FC59;
	Thu, 17 Dec 2026 19:49:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797533385;
	bh=/zbcHTVNG6PHOt8SRi58akk4vm+i+TAoSDBVv9qiSZg=;
	h=In-Reply-To:References:Subject:From:Cc:To:Date:From;
	b=BtPaS0qAB+5dB8B6K78lS1+5d1Fw3iJ8rpyYqV46HdVRuu6iBc1YpMQvMUZjb+vtn
	 lBOXMPtrhEzs9sflcMAFV6U93KxqSyOLGP0rMQ2zqWirknFNzjijfG/V6KHYsXn0sH
	 2ES2q/rAG00mQgqlKYXS+8X9W17GwRn/8NazQkcQ=
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <ax-rbSt2rNoq3bYY@zed>
References: <20261118-b4-vchiq-isp-v7-0-b8c81d193abf@ideasonboard.com> <20261118-b4-vchiq-isp-v7-4-b8c81d193abf@ideasonboard.com> <ax-rbSt2rNoq3bYY@zed>
Subject: Re: [PATCH v7 4/5] media: platform: broadcom: Add bcm2835-isp driver
From: Jai Luthra <jai.luthra@ideasonboard.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Tomasz Figa <tfiga@chromium.org>, Marek Szyprowski <m.szyprowski@samsung.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, Hans Verkuil <hans@jjverkuil.nl>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Kieran Bingham <kieran.bingham@ideasonboard.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, Naushir Patuck <naush@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, Paul Elder <paul.elder@ideasonboard.com>, linux-media@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Fri, 18 Dec 2026 00:22:29 +0530
Message-ID: <179753354930.199878.6617830684316040779@freya>
User-Agent: alot/0.13.dev36+g0928cd14e

Hi Jacopo,

Quoting Jacopo Mondi (2026-12-14 15:44:50)
> Hi Jai, a few more nitpicks while having worked a bit more on the
> driver
>=20

Thanks for the second-pass of review. I've fixed most of the nits, except
some, mostly those that deal with the firmware. Only quoting those below:

> On Wed, Nov 18, 2026 at 11:38:17PM +0530, Jai Luthra wrote:
> > From: Naushir Patuck <naush@raspberrypi.com>
> >
> > The BCM2835 ISP is a fixed-function hardware block that performs image
> > processing on Bayer, RGB, and YUV frames. It produces two processed
> > video outputs at different resolutions and can generate statistics for
> > Bayer inputs. The hardware is not accessible directly, so this driver
> > programs it through the VCHIQ MMAL interface.
> >
> > As the topology cannot be represented as a simple V4L2 M2M device, we
> > register a media device with 5 video nodes: one output (sink), two
> > capture (processed frames), one metadata capture (statistics), and one
> > metadata output (config parameters). The VCHIQ firmware supports two
> > concurrent users, so instantiate two identical media graphs.
> >
> > ISP configuration uses the V4L2 extensible parameters framework through
> > the dedicated params node, allowing userspace to batch multiple
> > parameter blocks (black level, gamma, CCM, lens shading, etc.) in a
> > single buffer that is applied on the next frame boundary.
> >
> > Signed-off-by: Naushir Patuck <naush@raspberrypi.com>
> > Co-developed-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > Co-developed-by: Jai Luthra <jai.luthra@ideasonboard.com>
> > Signed-off-by: Jai Luthra <jai.luthra@ideasonboard.com>
> > Tested-by: Paul Elder <paul.elder@ideasonboard.com>
> > Reviewed-by: Paul Elder <paul.elder@ideasonboard.com>
> > ---
> > Changes in v6:
> > - Update usage of vc_sm_cma_int_handle() which is now renamed to
> >   vc_sm_cma_get_vc_handle()
> > Changes in v5:
> > - Fix warnings reported by media-ci (coccinelle, smatch etc.)
> >   - Use struct_group() around the fields we want to memcpy from UAPI pa=
ram
> >     struct to the anonymous structs inside mmal_parameter_isp_parameters
> >   - Don't use complicated pointer arithmetic and instead write
> >     mmal_param->_mmal_substruct.update =3D 1 explicitly
> >   - Only check for IS_ERR and not IS_ERR_OR_NULL for output of
> >     vb2_core_expbuf_dmabuf()
> >   - Check node->id against array bounds
> > Changes in v4:
> > - Set ISP_NUM_INSTANCES to 1 until we have proper support for
> >   multiplexing ISP instances (Laurent)
> > - Add a new struct mmal_parameter_isp_parameters {} in mmal-parameters.h
> >   to send combined updates the firmware (Dave)
> > - Rework bcm2835-isp-params.c to use the above and save expensive
> >   messages over IPC boundary (Dave)
> > - Test if the firmware supports the single struct, and fail with an
> >   error message asking the user to update their firmware if not (Dave)
> > - Check for retval of isp_set_param() and print error messages if it
> >   fails
> > - Various cleanups and suggestions (Paul)
> > ---
> >  Documentation/admin-guide/media/bcm2835-isp.dot    |   14 +
> >  Documentation/admin-guide/media/bcm2835-isp.rst    |   78 +
> >  Documentation/admin-guide/media/v4l-drivers.rst    |    1 +
> >  .../userspace-api/media/v4l/meta-formats.rst       |    1 +
> >  .../media/v4l/metafmt-bcm2835-isp.rst              |  108 ++
> >  MAINTAINERS                                        |    9 +
> >  drivers/media/platform/broadcom/Kconfig            |    1 +
> >  drivers/media/platform/broadcom/Makefile           |    1 +
> >  .../media/platform/broadcom/bcm2835-isp/Kconfig    |   15 +
> >  .../media/platform/broadcom/bcm2835-isp/Makefile   |    4 +
> >  .../broadcom/bcm2835-isp/bcm2835-isp-common.h      |   50 +
> >  .../broadcom/bcm2835-isp/bcm2835-isp-fmts.h        |  558 ++++++++
> >  .../broadcom/bcm2835-isp/bcm2835-isp-params.c      |  516 +++++++
> >  .../broadcom/bcm2835-isp/bcm2835-v4l2-isp.c        | 1494 ++++++++++++=
++++++++
> >  drivers/media/v4l2-core/v4l2-ioctl.c               |    2 +
> >  include/linux/raspberrypi/mmal-parameters.h        |  155 +-
> >  include/uapi/linux/media/broadcom/bcm2835-isp.h    |  530 +++++++
> >  include/uapi/linux/videodev2.h                     |    2 +
> >  18 files changed, 3527 insertions(+), 12 deletions(-)
> >
> > diff --git a/Documentation/admin-guide/media/bcm2835-isp.dot b/Document=
ation/admin-guide/media/bcm2835-isp.dot
> > new file mode 100644
> > index 000000000000..cda3defe2d99
> > --- /dev/null
> > +++ b/Documentation/admin-guide/media/bcm2835-isp.dot

...

>=20
> > +V4L2 extensible parameters framework using a dedicated params node.
> > +
> > +The media topology registered by the driver is represented below:
> > +
> > +.. _bcm2835-isp-topology:
> > +
> > +.. kernel-figure:: bcm2835-isp.dot
> > +    :alt:   Diagram of the default media pipeline topology
> > +    :align: center
> > +
> > +The media graph registers the following video device nodes:
> > +
> > +- bcm2835-isp-output0: output device that queues frames to the ISP inp=
ut.
> > +- bcm2835-isp-capture0: capture device for the main processed output.
> > +- bcm2835-isp-capture1: capture device for the secondary processed out=
put.
> > +- bcm2835-isp-stats2: metadata capture device for ISP statistics.
>=20
> why is this 'stats2' ? where are stats0 and stats1 ?
>=20
> Same question for output0, there are no other outputs what does the 0
> means ?
>=20

The numbers are mostly to match with the MMAL instance port numbers, but I
agree stats2 is a bit odd. Ah maybe I should directly set node->name and
drop node->id altogether.

> Also, and this might be just me, yes it's a V4L2 output device, but
> naming the node where frames are input to 'output' is not ideal imho.
> I would be fine with 'input' here, but I'll let you decide if it's
> worth it or not
>=20

I see for PiSP we use the input/output terminology for userspace, so I
think we can switch it to that here too for consistency.

While I am avoiding changes that break userspace between downstream and
upstream, but in this case we have already diverged for the node names
before. (And unicam is also using different node names)

>=20
> > +- bcm2835-isp-params: metadata output device for ISP configuration par=
ameters.
> > +
> > +bcm2835-isp-output0
> > +-------------------
> > +
> > +Frames to be processed by the ISP are queued to `bcm2835-isp-output0`.=
 Supported
> > +input formats include Bayer, RGB, and YUV.
> > +
> > +bcm2835-isp-capture0, bcm2835-isp-capture1
> > +------------------------------------------
> > +
> > +The two capture devices return processed images in YUV or RGB formats.=
 The
> > +secondary output is typically used for a lower-resolution stream.
> > +
> > +bcm2835-isp-stats2
> > +------------------
> > +
> > +The `bcm2835-isp-stats2` node provides per-frame statistics for Bayer =
inputs as
> > +metadata buffers. The metadata format is described at
> > +:ref:`v4l2-meta-fmt-bcm2835-isp-stats`.
> > +
> > +bcm2835-isp-params
> > +------------------
> > +
> > +The `bcm2835-isp-params` node accepts configuration buffers that defin=
e the ISP
> > +processing parameters to apply on the next frame boundary. The metadat=
a format
> > +is described at :ref:`v4l2-meta-fmt-bcm2835-isp-params`.

...

> > +/*
> > + * Maximum frame dimension of 16384 pixels.  Even though the ISP runs =
in tiles,
> > + * have a sensible limit so that we do not create an excessive number =
of tiles
> > + * to process.
> > + */
> > +#define MAX_DIM 16384U
>=20
> I would make this explicit _WIDTH and _HEIGHT
>=20

Why? I don't see the point given this is anyway arbitrary.
If there were some hardware constraints for width or height specifically it
would make more sense.

> > +/*
> > + * Minimum frame dimension of 64 pixels.  Anything lower, and the tili=
ng
> > + * algorithm may not be able to cope when applying filter context.
> > + */
> > +#define MIN_DIM 64U
> > +
> > +/* Timeout for stop_streaming to allow all buffers to return */
> > +#define COMPLETE_TIMEOUT (2 * HZ)
>=20
> That's quite a timeout, but if it involves firmware, I won't bother
> asking the reasons behind it
>=20

Everything involves the firmware, the driver is mostly a V4L2 abstraction
layer :-)

> > +
> > +/* Per-queue, driver-specific private data */
> > +struct bcm2835_isp_q_data {
>=20
> This really is the node format
>=20
> > +	/*
> > +	 * These parameters should be treated as gospel, with everything else
> > +	 * being determined from them.
> > +	 */
>=20
> I fail to get what this actually means
>=20

I'm of course not the original author, but I guess this means we derive all
MMAL port settings using the values popoulated in this struct as the
ultimate source of truth.

I'll drop the existing comments and replace it with this on top:

/* Current active V4L2 format for the node, used to configure the MMAL port=
. */

As for renaming the struct, if Raspberry Pi folks call this q_data
consistently, which they do, I'm happy with that. Bikeshedding on naming
of an internal struct for a decade old device seems a bit pointless :-)

> > +	unsigned int bytesperline;
> > +	unsigned int width;
> > +	unsigned int height;
> > +	unsigned int sizeimage;
> > +	enum v4l2_colorspace colorspace;
> > +	enum v4l2_ycbcr_encoding ycbcr_enc;
> > +	enum v4l2_xfer_func xfer_func;
> > +	enum v4l2_quantization quantization;
> > +	const struct bcm2835_isp_fmt *fmt;
> > +};

...

> > +
> > +	for (i =3D 0; i < ARRAY_SIZE(translations); i++) {
> > +		if (color_space =3D=3D translations[i].v4l2_value)
> > +			return translations[i].mmal_value;
> > +	}
> > +
> > +	return MMAL_COLOR_SPACE_UNKNOWN;
> > +}
> > +
> > +static void setup_mmal_port_format(struct bcm2835_isp_node *node,
> > +				   struct vchiq_mmal_port *port)
> > +{
> > +	struct bcm2835_isp_q_data *q_data =3D &node->q_data;
> > +
> > +	port->format.encoding =3D q_data->fmt->mmal_fmt;
> > +	/* Raw image format - set width/height */
> > +	port->es.video.width =3D (q_data->bytesperline << 3) / q_data->fmt->d=
epth;
>=20
> Reading get_bytesperline() and this I'm not sure I understand the fw
> expectations on the image size, but that's unrelated to the driver,
> I'm just curious
>=20

I know as much as you do :-)

> > +	port->es.video.height =3D q_data->height;
> > +	port->es.video.crop.width =3D q_data->width;
> > +	port->es.video.crop.height =3D q_data->height;
> > +	port->es.video.crop.x =3D 0;
> > +	port->es.video.crop.y =3D 0;
> > +	port->es.video.color_space =3D translate_color_space(q_data->colorspa=
ce);
> > +};
> > +
> > +static int setup_mmal_port(struct bcm2835_isp_node *node)
> > +{
> > +	struct bcm2835_isp_dev *dev =3D node_get_dev(node);
> > +	unsigned int enable =3D 1;
> > +	int ret;
> > +
> > +	v4l2_dbg(2, debug, &dev->v4l2_dev, "%s: setup %s[%d]\n", __func__,
> > +		 node->name, node->id);
> > +
> > +	vchiq_mmal_port_parameter_set(dev->mmal_instance, node->port,
> > +				      MMAL_PARAMETER_ZERO_COPY, &enable,
> > +				      sizeof(enable));
> > +	setup_mmal_port_format(node, node->port);
> > +	ret =3D vchiq_mmal_port_set_format(dev->mmal_instance, node->port);
> > +	if (ret < 0) {
> > +		v4l2_dbg(1, debug, &dev->v4l2_dev,
> > +			 "%s: vchiq_mmal_port_set_format failed\n",
> > +			 __func__);
> > +		return ret;
> > +	}
> > +
> > +	if (node->q_data.sizeimage < node->port->minimum_buffer.size) {
> > +		v4l2_err(&dev->v4l2_dev,
> > +			 "buffer size mismatch sizeimage %u < min size %u\n",
> > +			 node->q_data.sizeimage,
> > +			 node->port->minimum_buffer.size);
> > +		return -EINVAL;
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +static int bcm2835_isp_mmal_buf_cleanup(struct mmal_buffer *mmal_buf)
> > +{
> > +	mmal_vchi_buffer_cleanup(mmal_buf);
> > +
> > +	if (mmal_buf->dma_buf) {
> > +		dma_buf_put(mmal_buf->dma_buf);
> > +		mmal_buf->dma_buf =3D NULL;
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +static int bcm2835_isp_node_queue_setup(struct vb2_queue *q,
> > +					unsigned int *nbuffers,
> > +					unsigned int *nplanes,
> > +					unsigned int sizes[],
> > +					struct device *alloc_devs[])
> > +{
> > +	struct bcm2835_isp_node *node =3D vb2_get_drv_priv(q);
> > +	unsigned int size;
> > +
> > +	if (setup_mmal_port(node))
> > +		return -EINVAL;
> > +
> > +	size =3D node->q_data.sizeimage;
> > +	if (size =3D=3D 0) {
>=20
> This is not possible as setup_mmal_port() checks that
>=20
>=20
> 	if (node->q_data.sizeimage < node->port->minimum_buffer.size) {
> 		return -EINVAL;
>=20

node->port->minimum_buffer.size and node->q_data.sizeimage (for stats) are
all populated by values that come from firmware messages.

It may be a good idea to keep these around as sanity checks, even if the
firmware might not see much changes these days that could break it.

...

> > +static void bcm2835_isp_node_stop_streaming(struct vb2_queue *q)
> > +{
> > +	struct bcm2835_isp_node *node =3D vb2_get_drv_priv(q);
> > +	struct bcm2835_isp_dev *dev =3D node_get_dev(node);
> > +	int ret;
> > +
> > +	v4l2_dbg(1, debug, &dev->v4l2_dev, "%s: node %s[%d], mmal port %p\n",
> > +		 __func__, node->name, node->id, node->port);
> > +
> > +	init_completion(&dev->frame_cmplt);
> > +
> > +	/* Disable MMAL port - this will flush buffers back */
> > +	ret =3D vchiq_mmal_port_disable(dev->mmal_instance, node->port);
> > +	if (ret)
> > +		v4l2_err(&dev->v4l2_dev,
> > +			 "%s: Failed disabling %s port, ret %d\n", __func__,
> > +			 node_is_output(node) ? "i/p" : "o/p",
> > +			 ret);
> > +
> > +	while (atomic_read(&node->port->buffers_with_vpu)) {
> > +		v4l2_dbg(1, debug, &dev->v4l2_dev,
> > +			 "%s: Waiting for buffers to be returned - %d outstanding\n",
> > +			 __func__, atomic_read(&node->port->buffers_with_vpu));
> > +		ret =3D wait_for_completion_timeout(&dev->frame_cmplt,
> > +						  COMPLETE_TIMEOUT);
> > +		if (ret <=3D 0) {
> > +			v4l2_err(&dev->v4l2_dev,
> > +				 "%s: Timeout waiting for buffers to be returned - %d outstanding\=
n",
> > +				 __func__,
> > +				 atomic_read(&node->port->buffers_with_vpu));
> > +			break;
> > +		}
> > +	}
> > +
> > +	atomic_dec(&dev->num_streaming);
>=20
> I understand it's tiny but I guess there might be a window here
>=20
> thread 1                thread 2
>=20
> atomic_dec =3D 1
>                         atomic_dec =3D 0
>=20
> atomic_read =3D 0         atomic_read =3D 0
>=20
> I would rather use a spinlock here to protect access to
> num_streaming by caching its value
>=20
>         unsigned int num_streaming;
>         scoped_guard(spinlock_irq, &dev->lock) {
>                 atomic_dec(&dev->num_streaming);
>                 num_streaming =3D atomic_read(&dev->num_streaming);
>         }
>=20
>         if (num_streaming =3D=3D 0) {
>=20
>         }
>=20
> If you always protect num_streaming with the spinlock I guess you can
> even avoid using atomic_t
>=20

Spinlocks seem to be an overkill, I found out about `atomic_dec_and_test`
which seems well suited here.

> > +	/* If all ports disabled, then disable the component */
> > +	if (atomic_read(&dev->num_streaming) =3D=3D 0) {
> > +		ret =3D bcm2835_isp_params_drop_ls_ref(dev->params);
> > +		if (ret) {
> > +			v4l2_err(&dev->v4l2_dev,
> > +				 "%s: Failed dropping LS buffer, ret %d\n",
> > +				 __func__, ret);
> > +		}

...

> > +	v4l2_dbg(1, debug, &dev->v4l2_dev,
> > +		 "%s: Calculated bpl as %u, size %u\n", __func__,
> > +		 q_data->bytesperline, q_data->sizeimage);
> > +
> > +	setup_mmal_port_format(node, node->port);
> > +	ret =3D vchiq_mmal_port_set_format(dev->mmal_instance, node->port);
> > +	if (ret) {
> > +		v4l2_err(&dev->v4l2_dev,
> > +			 "%s: Failed vchiq_mmal_port_set_format on port, ret %d\n",
> > +			 __func__, ret);
> > +		ret =3D -EINVAL;
> > +	}
> > +
> > +	if (q_data->sizeimage < node->port->minimum_buffer.size) {
>=20
> Can this happen ?
>=20

<It may be a good idea to keep these around as sanity checks, even if the
firmware doesn't really change much these days>

> > +		v4l2_err(&dev->v4l2_dev,
> > +			 "%s: Current buffer size of %u < min buf size %u - driver mismatch=
 to MMAL\n",
> > +			 __func__,
> > +			 q_data->sizeimage,
> > +			 node->port->minimum_buffer.size);
> > +		ret =3D -EINVAL;
> > +	}
> > +
> > +	v4l2_dbg(1, debug, &dev->v4l2_dev,
> > +		 "%s: Set format for type %d, wxh: %dx%d, fmt: %08x, size %u\n",
> > +		 __func__, f->type, q_data->width, q_data->height,
> > +		 q_data->fmt->fourcc, q_data->sizeimage);
> > +
> > +	return ret;
> > +}

...

> > +	switch (queue->type) {
> > +	case V4L2_BUF_TYPE_VIDEO_OUTPUT:
> > +		vfd->device_caps =3D V4L2_CAP_VIDEO_OUTPUT | V4L2_CAP_STREAMING;
> > +		node->id =3D index;
> > +		node->vfl_dir =3D VFL_DIR_TX;
> > +		node->name =3D "output";
> > +		if (node->id >=3D ARRAY_SIZE(dev->component->input))
> > +			return -EINVAL;
>=20
> How is this possible ?
>=20

While the number of ISP inputs and outputs are assumed to be fixed by the
driver, the arrays for input/output nodes in dev->component are populated
by the firmware on runtime.

Of course, I am not aware of a different number of input or output nodes
exposed by any firmware variant for BCM2835 derivative SoCs, but I am not
the best person on firmware questions. I will keep this around though as it
doesn't hurt.

> > +		node->port =3D &dev->component->input[node->id];
> > +		break;
> > +	case V4L2_BUF_TYPE_VIDEO_CAPTURE:
> > +		vfd->device_caps =3D V4L2_CAP_VIDEO_CAPTURE | V4L2_CAP_STREAMING;
> > +		/* First Capture node starts at id 0, etc. */
> > +		node->id =3D index - BCM2835_ISP_NUM_OUTPUTS;
> > +		node->vfl_dir =3D VFL_DIR_RX;
> > +		node->name =3D "capture";
> > +		if (node->id >=3D ARRAY_SIZE(dev->component->output))
> > +			return -EINVAL;
> > +		node->port =3D &dev->component->output[node->id];
> > +		break;
> > +	case V4L2_BUF_TYPE_META_CAPTURE:
> > +		vfd->device_caps =3D V4L2_CAP_META_CAPTURE | V4L2_CAP_STREAMING;
> > +		node->id =3D index - BCM2835_ISP_NUM_OUTPUTS;
> > +		node->vfl_dir =3D VFL_DIR_RX;
> > +		node->name =3D "stats";
> > +		if (node->id >=3D ARRAY_SIZE(dev->component->output))
> > +			return -EINVAL;
> > +		node->port =3D &dev->component->output[node->id];
> > +		break;
> > +	}
> > +
...

> > +/* Unregister one of the /dev/video<N> nodes associated with the ISP. =
*/
> > +static void bcm2835_unregister_node(struct bcm2835_isp_node *node)
> > +{
> > +	struct bcm2835_isp_dev *dev =3D node_get_dev(node);
> > +
> > +	v4l2_dbg(2, debug, &dev->v4l2_dev,
> > +		 "Unregistering node %s[%d] device node /dev/video%d\n",
> > +		 node->name, node->id, node->vfd.num);
> > +
> > +	if (node->registered) {
> > +		video_unregister_device(&node->vfd);
> > +		vb2_queue_release(&node->queue);
>=20
> Or use
>                 vb2_video_unregister_device();
>=20
> That's it, mostly nitpicking, hope it's not too much of it before your
> next version.
>=20
> Thanks
>   j
>=20

Thanks,
    Jai

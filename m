Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804353;
	b=Ff0ov4mjoY7loNov4D6LcrzJ1bpsEMKZzPYZup8S8QCDd4xTnwqz9xwBYcIchCkZxy8P
	 9xvtvQANERAjU0xb/NgnXoew2iYX5/fE5L/4gGgX3+F6es18/Nte2uXxNavcO7VrSf+Mh
	 lBWdn2nyTYEU3/GgEDAN1RAKM6eow+Dej9+Jv3OX700b3IWnmpKQW7h14tIVZjgeuq1I9
	 lPmbRhXaILUYJJfDi/OaeYdpJuShqhvhW9JfSr+4FVoELJf04Hh227k7rt0yWROHeCZly
	 qIQkKe2cQlVVUuDU3lKONRFaL2elpoPDHBiue+nUe8K7AzSZ2DBkbx6Xr7TpPaIlIbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804353;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=Kz+7sqjFjRy+OigeH+DgfQUs0llP63B/DgMuEzoLRJ8=;
	b=teW1qIEcZt+CQuD41sm+7J+expB+g9XZvJPqo53sgAkwhydcpKf3d+msLSNKKfe2FGP/
	 t4UATTECFJH/A2TMXIRtWL29DGLKc+zU8yCdHQYsyLlnbhOhOvj6Pft4si5rRPo/QosfU
	 pwBBXfqKufKQnjv8C/0dglG7VxgbUzH6NZXerl4W+Sr8n+FsXPQoXbc8drjTk9QBK1sm+
	 Kn7Pfcvle6G00vO0hFUfAZde6K4km5ZfUhzKV9s8zZs5N1Ew9ZTtc6QuW+EglCWPgATcs
	 1kQUv/QXe9Tl0YYr3kctnN+z6tB9SvrS08fp89NPABllsnrsol66UnaYwRUZo63kXJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=DOTJzX8T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB42606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 08:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=DOTJzX8T
ARC-Seal: i=1; a=rsa-sha256; t=1796804327; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=f1MbclI9MZ4fqPzIiBeaGz7qQ6+1T5pFPSCuvzypi6MshDEF1K4p9QQKW+WCFs7JrGF21fs8zUHruL/GqIO7e5dT3rh23Q//R8g+syM/6seolU0ARjgkph8XDsCPv3HT5Ig5ENxgGXktZ2SDKZud06A8BhtikEQLZu5J6BfgWfk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796804327; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Kz+7sqjFjRy+OigeH+DgfQUs0llP63B/DgMuEzoLRJ8=; 
	b=azIaW/mBDKdKNzBV533VptdC+04F1+5fZ4SXOZNyQRzIAqk2So4GcWrcAQdM51K0mC9G9PloDw8906UKrIkkyDjzfHcmCaYOZj6L2l3t0rTzeYDzGjl6Fu2qtMvNv5mHuqp/aR7fFWUZBHDoYBWT+ofIwDHWaB5TTc20x7yyIwQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=DOTJzX8TiJIh0EUin0OmgteRFW6s4Fys31ow3qsLJdO4I2wkLfeRTQTIlUaD48yjzHgZvrf8diQebkg4kmOJZl4+xGwY5hS0+ABLc36B1gC+RiMUzpIbQvWERlFpjViXWZZXDL0n2eg0g0FOaV72z8LoLTUgaBcaPWOYZgK3fTM=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=Kz+7sqjFjRy+OigeH+DgfQUs0llP63B/DgMuEzoLRJ8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796804321409994.0216887018328;
	Wed, 9 Dec 2026 00:18:41 -0800 (PST)
Message-ID: <b8bc11bb-7e59-4b0e-805d-750abef46e84@collabora.com>
Date: Wed, 9 Dec 2026 09:18:37 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Documentation: media: Document API requirements for
 complex cameras
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 linux-media@vger.kernel.org
Cc: Hans Verkuil <hans@jjverkuil.nl>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Sakari Ailus <sakari.ailus@iki.fi>,
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
 Jai Luthra <jai.luthra@ideasonboard.com>
References: <20261123020052.2990492-1-laurent.pinchart@ideasonboard.com>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <20261123020052.2990492-1-laurent.pinchart@ideasonboard.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

Hi Laurent,

Thanks for the patch!

On 11/23/26 03:00, Laurent Pinchart wrote:
> Complex cameras use the Media Controller and V4L2 userspace APIs. While
> those APIs are standardized, their broad scope provide lots of freedom
> for drivers to expose features to applications. The lack of guidelines
> for driver developers has led to confusion, with drivers exposing
> identical features in different ways, increasing complexity for
> userspace.
> 
> Add a document that explains what API elements drivers for complex
> cameras shall or shall not expose to userspace, as well as requirements
> for suitable test implementations in userspace.
> 
> This document is a starting point and is expected to be extended over
> time to address architectural issues noticed during review. The
> userspace requirements are inspired by the DRM userspace requirements
> (Documentation/gpu/drm-uapi.rst).
> 
> Signed-off-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>

LGTM!

Reviewed-by: Michael Riesch <michael.riesch@collabora.com>


Just one clarification: Do we require that the ISP parameter and
statistics blocks are documented (e.g., in a uAPI header file)? Or does
the open-source userspace implementation count?

Best regards,
Michael

> ---
> A recent discussion regarding the tegra-video driver ([1]) reminded me
> that documentation about what APIs drivers for complex camera should
> implement is still missing. This is an attempt to start such a document.
> I have tried to keep it relatively short, and focus on the issues that
> immediately came to my mind. As the scope is large, I believe extending
> the documentation as issues arise is a good strategy.
> 
> Part of the userspace requirements is not specific to complex cameras.
> The section could be generalized and moved to a different location, but
> I wasn't sure what a suitable location could be. I would appreciate if
> this patch could get merged without first refactoring large parts of the
> V4L2 documentation :-)
> 
> [1] https://lore.kernel.org/linux-media/20261120213116.GB2472094@killaraus.ideasonboard.com
> ---
>  .../driver-api/media/complex-camera.rst       | 82 +++++++++++++++++++
>  Documentation/driver-api/media/index.rst      |  1 +
>  Documentation/driver-api/media/v4l2-isp.rst   |  6 +-
>  3 files changed, 87 insertions(+), 2 deletions(-)
>  create mode 100644 Documentation/driver-api/media/complex-camera.rst
> 
> diff --git a/Documentation/driver-api/media/complex-camera.rst b/Documentation/driver-api/media/complex-camera.rst
> new file mode 100644
> index 000000000000..a6133b11575a
> --- /dev/null
> +++ b/Documentation/driver-api/media/complex-camera.rst
> @@ -0,0 +1,82 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +.. _media_writing_complex_camera_drivers:
> +
> +Writing drivers for complex cameras
> +===================================
> +
> +Complex cameras are devices that combine camera sensors, transmitters,
> +receivers, processing elements and DMA engines in ways that require control of
> +those elements individually from userspace.
> +
> +Prime examples of such devices are "MIPI cameras" found in most phones and in
> +many laptops, where a raw camera sensor is connected to an SoC over MIPI CSI-2,
> +with the camera sensor, the CSI-2 receiver and the ISP controlled directly from
> +userspace. Such system where all the components are controlled by a firmware
> +that exposes a high-level, webcam-like API are not considered complex cameras.
> +
> +Complex cameras use the Media Controller and V4L2 userspace APIs. While those
> +APIs are standardized, their broad scope provide lots of freedom for drivers to
> +expose features to applications. This has historically led to drivers exposing
> +identical features in very different ways, increasing complexity for userspace.
> +This document defines what API elements drivers for complex cameras should
> +expose to userspace.
> +
> +
> +Architecture
> +------------
> +
> +Complex cameras are made of at least one inline processing pipeline and zero or
> +more offline processing pipelines. The inline pipelines contain at least one
> +camera sensor, one receiver and one DMA engine, and may include other elements
> +such as serializers, deserializers or inline ISPs. The offline pipelines
> +typically contain processing elements such as memory-to-memory ISPs and their
> +associated DMA engines.
> +
> +Each pipeline shall be exposed to userspace using the Media Controller API as
> +one media graph. All media entities in the graph that require software control
> +shall be exposed to userspace using the V4L2 video device API for DMA engines,
> +and the V4L2 subdevice API for all other entities.
> +
> +Camera sensor drivers shall implement the API described in
> +:ref:`media_using_camera_sensor_drivers`.
> +
> +ISP drivers, for both inline and memory-to-memory ISPs, shall expose parameters
> +and statistics using the :ref:`v4l2_isp_parameters_statistics_api`. They shall
> +not expose ISP parameters through V4L2 controls, and shall not implement ISP
> +control algorithms such as auto-exposure or auto-white balance within the
> +kernel.
> +
> +Video devices shall report the `V4L2_CAP_IO_MC` device capability (see
> +:ref:`VIDIOC_QUERYCAP`). In accordance to the principles of MC-centric drivers,
> +video devices shall not control other entities in the pipeline.
> +
> +
> +Open-source userspace requirements
> +----------------------------------
> +
> +Any addition to the Media Controller or V4L2 userspace API, regardless of its
> +nature (new or extensions to IOCTLs, new controls or events, new ISP parameters
> +or statistics formats, new media graph topologies, ...), requires a
> +corresponding open-source userspace implementation in a suitable upstream
> +project. That implementation must have been reviewed by the project and be
> +ready for merging.
> +
> +Historically, proving the design of V4L2 userspace API extensions only required
> +a test implementation in userspace, usually in the `media-ctl` or `v4l2-ctl`
> +tools and in `v4l2-compliance`. Over the years, it became clear that test tools
> +only guaranteed suitability of the APIs for test tools, not for real world use
> +cases. This has led to APIs that were cumbersome to use in userspace, or too
> +specific to a particular use case. Proper review and validation of APIs
> +therefore requires a userspace implementation in a real project.
> +
> +Furthermore, maintaining kernel drivers requires an open-source userspace
> +implementation to test changes and debug problems. As drivers need to be
> +maintained in the long term, that implementation must provide quality and
> +support guarantees that are not compatible with a one-off test project, or a
> +vendor fork of a project. The userspace implementation must therefore be part
> +of a suitable upstream project, and have been reviewed and ready for merging by
> +project maintainers.
> +
> +For complex cameras, a suitable userspace project is
> +`libcamera <https://libcamera.org>`_.
> diff --git a/Documentation/driver-api/media/index.rst b/Documentation/driver-api/media/index.rst
> index 08fc2cfc07a3..8fa6dac57994 100644
> --- a/Documentation/driver-api/media/index.rst
> +++ b/Documentation/driver-api/media/index.rst
> @@ -35,6 +35,7 @@ Documentation/userspace-api/media/index.rst
>      cec-core
>      tx-rx
>      camera-sensor
> +    complex-camera
>  
>      drivers/index
>  
> diff --git a/Documentation/driver-api/media/v4l2-isp.rst b/Documentation/driver-api/media/v4l2-isp.rst
> index 618ae614ff79..1736a1f139d8 100644
> --- a/Documentation/driver-api/media/v4l2-isp.rst
> +++ b/Documentation/driver-api/media/v4l2-isp.rst
> @@ -1,7 +1,9 @@
>  .. SPDX-License-Identifier: GPL-2.0
>  
> -V4L2 generic ISP parameters and statistics support
> -^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +.. _v4l2_isp_parameters_statistics_api:
> +
> +V4L2 generic ISP parameters and statistics API
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>  
>  Design rationale
>  ================
> 
> base-commit: b7ac871daee981f1963f632586ff9b9d898ce5dd


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986035;
	b=xymssLX7d3OaTqJnjvsnhUGg6hLEzAqUCtQY7jIKEOZxtumm7ofCL9vzoJct2I8qc15j
	 eIdIbbwbBp/BjC+6PU4uGetCpHBnztY1PP0XU8PvNHOD5IG8gHrHibH1MCDkaywbATmcL
	 6dED13euj1N4n8K0wxxIL3UwgeglCXhfScQTqH5Odq2A5ca//L068e7jZnnnl3+kuwNT5
	 Q3VXK40kPAFX0sBiNOthvEz5Mtt/GIf3AjAXp0NI0YV7EGy97bi1McUPKzCY0covL73Kp
	 kDp1wUByYJQf7u1gJQjJ6psOIB4aqgFh5x5D+Ly5Im1i47+kHNY6MV82AEcwWv65pEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986035;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+3NvDTySbuGm6OJ9lv3yHyFjAGXGFZCC7GHmk+6mjeo=;
	b=REJmeb87TGGTtLiDGIjGBYFE9IZjYwMbQ7W20gJIBffQPMe0oWu5AsGmXAdJzHXrx3OT
	 DVA/KQ2dKQYTfI8z87NJS+hcQnFL+p5g9pfybDlD1JcYv/FB4PYS+wF+VVkOS9BN8nVTQ
	 k2dxJxdslQ10iYpBuY8CMiMrSXePpPz6e7p5ApfZjSOJftfvj/PdpY4ZumiJgY8nVHdZq
	 K96xu6FGJer9GtCx90H0X9Beir9+J3NKgVVOBdGe6N/x1axJ/xK2JRdNmBJRE2jL8u/uN
	 8jYZY98CbA2p4j/JVlcVY06sD0mkG3qrP/O75ksSlz/tqtjPB+VXRWBiIU+fBkfCCqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bBGKmBKb;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2049606A31A;
	Fri, 11 Dec 2026 10:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2049606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bBGKmBKb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796986036; x=1828522036;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+3NvDTySbuGm6OJ9lv3yHyFjAGXGFZCC7GHmk+6mjeo=;
  b=bBGKmBKb2Wsbk/rt6IletPF7CA8OVWlbEGXD79V3L4k+uxqE4vuchtTQ
   BTBU2fA9OEXWu+jsyWLAwI3Ww7Lexpc5vJkJwfaWh43nUQfWtnRQC5r5G
   lD6nrS6X8Sx6ahvWrG+KVSnjP/flgdLyZlc9sCZR34ytIjV8qerlGAuHa
   2ZC/t96rWvoYO2dRjIXpk1x5MMz6K39Nc+zve3bObA+V0I+LeSyHNnh2o
   RTjDiKoS3z2hzC9ZojE0ChvgRjQcNNfTAm0/2eCxw50pqPUIjia2IiXDl
   V4ZceG1MqbWvg6R9MjAyQJzkZQktUSgJU5SN79NNRNoIFJ1TdSSwFV2Ti
   A==;
X-CSE-ConnectionGUID: eZ3F9vXWRmOgr9yehhYBFw==
X-CSE-MsgGUID: bz4Tx5eyQm29ipAjNns9Yg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6020419"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6020419"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 02:47:15 -0800
X-CSE-ConnectionGUID: QS7nE1B4QmWVuiaNlTk0cA==
X-CSE-MsgGUID: YIIJiJ44RzWqib60PnBJbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15719652"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.180])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 02:47:12 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 10E7812073A;
	Fri, 11 Dec 2026 12:47:06 +0200 (EET)
Date: Fri, 11 Dec 2026 12:47:06 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans de Goede <hansg@kernel.org>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Maxime Ripard <mripard@kernel.org>, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC v3] media: Fault-Tolerant V4L2
Message-ID: <axvUqiyrE5Est5mZ@kekkonen.localdomain>
References: <xhkdbpkv9ntdx.fsf@mkorpers-koolstof.csb>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <xhkdbpkv9ntdx.fsf@mkorpers-koolstof.csb>

Hi Mattijs,

Thank you for working on this.

On Thu, Dec 10, 2026 at 02:43:22PM +0100, Mattijs Korpershoek wrote:
> Hi everyone,
> 
> Here is the RFC for Fault-Tolerant V4l2
> 
> # The problem
> 
> On media-centric camera pipelines, every entity is known at boot time
> and described statically (for example via device-tree).
> 
> The V4L2 framework assumes that every entity of the camera
> pipeline is always present. This is a reasonable assumption for
> integrated cameras in laptops or phones. However, in automotive systems,
> cameras (e.g. rear-view or surround-view) can be damaged or disconnected.
> When the framework assumes all sensors are present, a single missing
> camera can prevent the entire pipeline from operating.
> 
> This is a known problem and has been discussed at various conferences:
> * https://www.linuxtv.org/downloads/presentations/media_summit_2026/Michael%20-%20The%20Butterfly%20Effect.pdf
> * https://www.linuxtv.org/news.php?entry=2022-11-14-0.hverkuil
> * https://lore.kernel.org/linux-media/20261021224119.GA383235@killaraus.ideasonboard.com/T/#u
> 
> For example, in the following pipeline:
> """
>   imx219  9-0010 -> ds90ub953 7-0044 -> ds90ub960 pad0 -+
>                                                         |-- pad4 -> cdns_csi2rx -> ticsi2rx
>   imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
> """
> 
> If imx219 9-0010 fails to probe, media-ctl -p will show:
> """
>                     ds90ub953 7-0044 -> ds90ub960 pad0 -+
>                                                         |-- pad4 -> cdns_csi2rx    ticsi2rx
>   imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
> """
> 
> But we would expect to see:
> """
>                     ds90ub953 7-0044 -> ds90ub960 pad0 -+
>                                                         |-- pad4 -> cdns_csi2rx -> ticsi2rx
>   imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
> """
> Notice the missing link between cdns_csi2rx and ticsi2rx.
> This happens because v4l2-async has not called all notifiers.
> 
> Now, if ds90ub953 7-0044 fails to probe(), media-ctl -p will only show the
> following topology:
> """
>                                                                     cdns_csi2rx -> ticsi2rx
> """
> Whereas we would expect the following:
> """
> 
>                                                         +-- pad4 -> cdns_csi2rx -> ticsi2rx
>   imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
> """
> 
> ## The scope
> 
> There are related challenges. For example, by loading/unloading a kernel
> module, or by binding/unbinding a device, media entities could
> appear/disappear any time, resulting in a completely dynamic graph. Same
> holds in principle for any hotpluggable hardware, if any. This is beyond
> the scope of this RFC.
> 
> In this RFC, let us consider hardware that is static and well-known
> (based on information from e.g., device tree) but may or may not be
> available/functional/ready-to-use. There is no limitation w.r.t.
> hardware type. Any camera sensor, camera flash chip, lens driver, video
> converter hardware, ... driver can support fault-tolerant operation.
> 
> ## Related work
> 
> An (only remotely) related issue is currently discussed in the scope of
> the shared media graph RFC
> (https://lore.kernel.org/all/20260619052637.1110672-1-paul.elder@ideasonboard.com/#r).
> For a long time, the assumption has been that there is exactly one
> top-level device in every media pipeline.
> This assumption does not hold anymore in modern camera/video capture
> hardware.
> 
> There are at least two ways to solve this:
> 
> 1. One could imagine a single media device for the complete system.
>    This would require a completely dynamic graph.
> 
> 2. Alternatively, there could be one media device that covers all hardware
>    that is connected together with hardware paths. This is what the shared
>    media graph RFC covers. If there is a decision to follow the latter
>    concept, the approach described in the RFC at hand can be considered to
>    be completely orthogonal and can be readily implemented.
> 
> 
> # The envisaged solution
> 
> To solve this, let us go for a simple solution inspired by DRM
> connectors. We envisage an ioctl for media entities to report their
> current status (connected, available, ready to use, ...).
> 
> This allows applications to discover an entity state when discovering
> the graph (using media-ctl -p, for example). The entity status is then cached.
> 
> When applications start streaming, the status is polled on a regular
> basis and reported as a media event every time it changes.
> This mandates that the driver can probe even when the device is not
> connected. And that the driver reports the initial status to the media
> core.
> 
> With the many use cases that recent hardware offers, only userspace can
> know which hardware is relevant. It is the responsibility of the
> userspace application or library to decide this and keep track of the
> status of the relevant hardware. To that end, userspace can query the
> status of any media entity, and is notified about any changes. The
> userspace then decides what the reasonable reaction to any status change
> is.
> 
> The job of the kernel is only to monitor the hardware and report its
> status to the userspace. The media controller framework provides the
> generic means to communicate this information and a component that polls
> the hardware. The individual driver provide the hardware specific means
> to derive the entity status from any hardware information (e.g., I2C
> timeout, hardware interrupt, ...).
> 
> ## Examples
> 
> Here are a couple of examples:
> 
> 1. When a driver probes and the device does not come up, the probe()
>    function will mark the entity as disconnected. It's up to each driver to
>    decide how to check for a missing device. For example, we could try to
>    read over I2C. The media core reports the status (disconnected) to
>    userspace.

Currently, no entity is registered before probe() is successful and the
async sub-device is bound. Is there a need to do something else? A
sub-device cannot be used in any case before its initialisation is
complete, an in any case, assuming the above, an entity wouldn't be created
until the driver is probed, which always has some amount of uncertainty. So
this wouldn't appear to fully solve the problem either.

> 
> 2. If a device breaks after bring up, the entity status can be updated via
>    multiple paths:
>    - Userspace queries explicitely for entity status: driver calls
>      .detect() and reports new status
>    - Userspace starts streaming: media core will call .detect() to report
>      new status and will refuse streaming if that entity is disconnected
>      and is part of the video pipeline.

In general, if a device goes a way, its resources should also be released.
Right now sub-devices cannot be removed safely, so in the meantime having a
mechanism to somehow mark the device inactive could be doable. But in the
long run the sub-device should just go away.

Another question is how this is detected. I'd expect this to be somehow
use case dependent. Possibly even to such a degree that the user space
might be in a better position to determine this might be the case, but
obviously the kernel does need to provide interfaces for this.

> 
> 3. If a device breaks while streaming is ongoing, the media core will
>    detect this. On the start of streaming, the core starts a poll worker
>    which calls .detect() on each entity that has registered itself as part
>    of the streaming pipeline.
>    If an entity transitions state (connected -> disconnected), userspace
>    is notified and can act upon the change (e.g., by interrupting the stream).

One obvious way to detect this is that the userspace isn't getting images
when it is expecting them. That provides much better certainty something
has gone wrong than poking invididual devices -- so do you need something
else?

> 
> ## What does the userspace API (uAPI) look like?
> 
> ### Entity status
> 
> - media_v2_entity gets a "status" field which can be set to CONNECTED (default) or DISCONNECTED
> - status is populated by driver at probe time
> - status is updated when userspace calls MEDIA_IOC_G_ENTITY_STATUS
> - status is updated when userspace starts streaming. If streaming fails, -ENOLINK is returned.
> 
> ### Media Controller notifications
> 
> - userspace can subscribe to events at media device level (similarly to v4l2 events but via /dev/media*)
> - userspace can retrieve events via MEDIA_IOC_DQEVENT
> - uerspace gets MEDIA_EVENT_ENTITY_STATUS_CHANGE with (unique) entity ID when an entity's status change
> 
> We believe that this UAPI was the consensus of a discussion we had at
> Linux Plumbers in Prague (See:
> https://lore.kernel.org/linux-media/20261021224119.GA383235@killaraus.ideasonboard.com/T/#u)
> 
> 
> ## Compatibility considerations
> 
> As of today, applications expects that hardware is fully operational
> once the device node is available in the user space (See:
> https://lore.kernel.org/all/5bb26065-d876-4ed9-bb80-a9567a369b5c@kernel.org/).
> This promise does not hold anymore, but any attempt start a pipeline
> that contains disconnected entities will return an error code.
> Applications should be prepared for that eventuality, and nothing bad
> should happen in the case of old user space using new kernel space.

I'd like to contest this ever was a real issue: if an application doesn't
have access to all the device nodes (nor devices) it needs, presumably it
will fail. But is such a failure significantly different in nature compared
to the case where application has none of the required device nodes? Can
someone provide an example of this?

> 
> We acknowledge that the behavior may not be desired in all cases, and
> thus users can opt-in via a module parameter for the media controller
> called mc.fault_tolerance.
> 
> mc.fault_tolerance defaults to false and can only be enabled at module
> load time. It cannot be changed at run-time because that would lead to
> additional (complex) questions such as:
> - When mc.fault_tolerance=true, drivers can probe without a device. What
>   happens to the driver when a user sets fault_tolerance to false later?
>   And what happens to the media graph? Do we need to update/rebuild it?
> 
> - When mc.fault_tolerant=false and userspace enables it, we need to look
>   for a list of drivers that fail to probe and retry probing.
> 
> Additionally, we considered it is possible to disable the fault tolerant
> behavior with a kernel config option, which could also be implemented at
> a later stage.
> 
> We picked a MC module level parameter because we believe that the
> top-level bridge is a concept that does not hold with modern hardware
> (see:
> https://lore.kernel.org/all/3c7168d4-db76-4b51-867a-3ffff99be5e0@collabora.com/)
> 
> 
> # The rationale
> 
> This approach has the following benefits:
> - being fairly simple to implement, understand and support in drivers.
>   It is not too invasive, and provides a solution for the exact problem
>   (considering the scope above).
> - Keeping the media graph links static makes it simple. Entities will
>   always be there (and thus reflect the hardware description from DT).
>   This keeps the code much simpler than doing dynamic graph updates.
> - No policy decisions in the kernel. Userspace can decide how to handle
>   missing entities
> 
> Please let us know what you think.

-- 
Kind regards,

Sakari Ailus

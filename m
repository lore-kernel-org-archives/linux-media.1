Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250986;
	b=lOg7MlzgNmgIljULZqNWrziwuhqnp9IhR9mxMZ6FDsgnrhn7C7vFrcYiXfpTX0Psrfyf
	 cOp98WGxG7vaw5iO7UFR+B+tDOX0qvPTIHyF7XY9ShjiHoYXg5RTchA7SYAta4q7UjyDQ
	 IKas+8UVesXQF/nfuE59uoKnVC0dfyh/B7f4Eiop55UiUyv8PRMSKI3Xd3VNq4WJp1PE2
	 rui1GRhWRoF/EhywitxECMpuSIMHj761sSSeqhRljeF3UfESk5KBnFKF+vezYSfuJMRKk
	 pL/xpgUn20CFobVvY+JKkxsWLALJXB6rhASEY9UZ27ExY/z/bhFwINN7zzdV0bJfN5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=Eds9DfHbUmwU8WRMBgB3UgveDdTrqGBjZjAWhMrX2uc=;
	b=2MQu8JRjEdOBc/vDLUWP4vKZcwD1WDlybHWYI/LSEt/sBTMHh6eXL7rqM0bnY5OdJPDv
	 XxiqR+2yRrxLWt8k3ZFZ1fQVM/Q5frkzqWiXtg/dl/cjpQuMKgCCKyi9w8opmbgaMWTbJ
	 fZE5iUF3fMG1aWlOBaPW1emceI6cFNvbZaoMJtppCZ/MpNfH5amu2zIlFyA7cWhl9YipZ
	 8+3QZFqnfMOxPnuDjuSyURffSlvJWQ/4+roHtAzS3AOrYywOOS99D7RqXqyCyD7Xf4mup
	 5rFd0mrHXahzGCJfc7TqYZU9m5oKQzgdyXK3u7uphND4ccjNsTvpC3f28mTAs4cdlVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oqno19xi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65EB6606A336;
	Mon, 14 Dec 2026 12:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oqno19xi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79EB51F01563;
	Mon, 14 Dec 2026 12:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250986;
	bh=Eds9DfHbUmwU8WRMBgB3UgveDdTrqGBjZjAWhMrX2uc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Oqno19xi1vSmCk9ZBoBxX6uKD325CUd6neKl4jdRlNO0YZw0XTSvdOCaFPgf+IEWz
	 i9b3D3r0nyH/nSI7If47vELdrWNoShjBWapEmLz1ptdLkYQ1Es4X0y7ZM0GO6Dz4Ns
	 pdVAczsuxzVCTHTF72CVe/MbGa5TgDkQfCO4aDjq6PVZvsl8O7QhOg+mIUi72eDWRC
	 UKsFSA3q6F6fVpVRxhDWTpzleSideMzrAcBibSX1v+LasvRBSfMqc+QGi0imG2H+09
	 AFQ266XqnfGJTIdEMovA6TE6Np3wvCJIF0Oa1iRuTY8W3s7GBTihdtKIq5HkA715bg
	 c6rddITphnxBA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>, Michael Riesch
 <michael.riesch@collabora.com>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, Kieran Bingham
 <kieran.bingham@ideasonboard.com>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Hans de Goede <hansg@kernel.org>, Dave Stevenson
 <dave.stevenson@raspberrypi.com>, Maxime Ripard <mripard@kernel.org>,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC v3] media: Fault-Tolerant V4L2
In-Reply-To: <axvUqiyrE5Est5mZ@kekkonen.localdomain>
References: <xhkdbpkv9ntdx.fsf@mkorpers-koolstof.csb>
 <axvUqiyrE5Est5mZ@kekkonen.localdomain>
Date: Mon, 14 Dec 2026 13:23:03 +0100
Message-ID: <xhkdba4m8nja0.fsf@mkorpers-koolstof.csb>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hi Sakari,

Thank you for the review.

On Fri, Dec 11, 2026 at 12:47, Sakari Ailus <sakari.ailus@linux.intel.com> wrote:

> Hi Mattijs,
>
> Thank you for working on this.
>
> On Thu, Dec 10, 2026 at 02:43:22PM +0100, Mattijs Korpershoek wrote:
>> Hi everyone,
>> 
>> Here is the RFC for Fault-Tolerant V4l2
>> 
>> # The problem
>> 
>> On media-centric camera pipelines, every entity is known at boot time
>> and described statically (for example via device-tree).
>> 
>> The V4L2 framework assumes that every entity of the camera
>> pipeline is always present. This is a reasonable assumption for
>> integrated cameras in laptops or phones. However, in automotive systems,
>> cameras (e.g. rear-view or surround-view) can be damaged or disconnected.
>> When the framework assumes all sensors are present, a single missing
>> camera can prevent the entire pipeline from operating.
>> 
>> This is a known problem and has been discussed at various conferences:
>> * https://www.linuxtv.org/downloads/presentations/media_summit_2026/Michael%20-%20The%20Butterfly%20Effect.pdf
>> * https://www.linuxtv.org/news.php?entry=2022-11-14-0.hverkuil
>> * https://lore.kernel.org/linux-media/20261021224119.GA383235@killaraus.ideasonboard.com/T/#u
>> 
>> For example, in the following pipeline:
>> """
>>   imx219  9-0010 -> ds90ub953 7-0044 -> ds90ub960 pad0 -+
>>                                                         |-- pad4 -> cdns_csi2rx -> ticsi2rx
>>   imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
>> """
>> 
>> If imx219 9-0010 fails to probe, media-ctl -p will show:
>> """
>>                     ds90ub953 7-0044 -> ds90ub960 pad0 -+
>>                                                         |-- pad4 -> cdns_csi2rx    ticsi2rx
>>   imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
>> """
>> 
>> But we would expect to see:
>> """
>>                     ds90ub953 7-0044 -> ds90ub960 pad0 -+
>>                                                         |-- pad4 -> cdns_csi2rx -> ticsi2rx
>>   imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
>> """
>> Notice the missing link between cdns_csi2rx and ticsi2rx.
>> This happens because v4l2-async has not called all notifiers.
>> 
>> Now, if ds90ub953 7-0044 fails to probe(), media-ctl -p will only show the
>> following topology:
>> """
>>                                                                     cdns_csi2rx -> ticsi2rx
>> """
>> Whereas we would expect the following:
>> """
>> 
>>                                                         +-- pad4 -> cdns_csi2rx -> ticsi2rx
>>   imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
>> """
>> 
>> ## The scope
>> 
>> There are related challenges. For example, by loading/unloading a kernel
>> module, or by binding/unbinding a device, media entities could
>> appear/disappear any time, resulting in a completely dynamic graph. Same
>> holds in principle for any hotpluggable hardware, if any. This is beyond
>> the scope of this RFC.
>> 
>> In this RFC, let us consider hardware that is static and well-known
>> (based on information from e.g., device tree) but may or may not be
>> available/functional/ready-to-use. There is no limitation w.r.t.
>> hardware type. Any camera sensor, camera flash chip, lens driver, video
>> converter hardware, ... driver can support fault-tolerant operation.
>> 
>> ## Related work
>> 
>> An (only remotely) related issue is currently discussed in the scope of
>> the shared media graph RFC
>> (https://lore.kernel.org/all/20260619052637.1110672-1-paul.elder@ideasonboard.com/#r).
>> For a long time, the assumption has been that there is exactly one
>> top-level device in every media pipeline.
>> This assumption does not hold anymore in modern camera/video capture
>> hardware.
>> 
>> There are at least two ways to solve this:
>> 
>> 1. One could imagine a single media device for the complete system.
>>    This would require a completely dynamic graph.
>> 
>> 2. Alternatively, there could be one media device that covers all hardware
>>    that is connected together with hardware paths. This is what the shared
>>    media graph RFC covers. If there is a decision to follow the latter
>>    concept, the approach described in the RFC at hand can be considered to
>>    be completely orthogonal and can be readily implemented.
>> 
>> 
>> # The envisaged solution
>> 
>> To solve this, let us go for a simple solution inspired by DRM
>> connectors. We envisage an ioctl for media entities to report their
>> current status (connected, available, ready to use, ...).
>> 
>> This allows applications to discover an entity state when discovering
>> the graph (using media-ctl -p, for example). The entity status is then cached.
>> 
>> When applications start streaming, the status is polled on a regular
>> basis and reported as a media event every time it changes.
>> This mandates that the driver can probe even when the device is not
>> connected. And that the driver reports the initial status to the media
>> core.
>> 
>> With the many use cases that recent hardware offers, only userspace can
>> know which hardware is relevant. It is the responsibility of the
>> userspace application or library to decide this and keep track of the
>> status of the relevant hardware. To that end, userspace can query the
>> status of any media entity, and is notified about any changes. The
>> userspace then decides what the reasonable reaction to any status change
>> is.
>> 
>> The job of the kernel is only to monitor the hardware and report its
>> status to the userspace. The media controller framework provides the
>> generic means to communicate this information and a component that polls
>> the hardware. The individual driver provide the hardware specific means
>> to derive the entity status from any hardware information (e.g., I2C
>> timeout, hardware interrupt, ...).
>> 
>> ## Examples
>> 
>> Here are a couple of examples:
>> 
>> 1. When a driver probes and the device does not come up, the probe()
>>    function will mark the entity as disconnected. It's up to each driver to
>>    decide how to check for a missing device. For example, we could try to
>>    read over I2C. The media core reports the status (disconnected) to
>>    userspace.
>
> Currently, no entity is registered before probe() is successful and the
> async sub-device is bound. Is there a need to do something else? A
> sub-device cannot be used in any case before its initialisation is
> complete, an in any case, assuming the above, an entity wouldn't be created
> until the driver is probed, which always has some amount of uncertainty. So
> this wouldn't appear to fully solve the problem either.

The proposal is to rework the drivers so that entities get always
registered, even if the underlying hardware is damaged/disconnected.
This also means that probe() much succeed with missing/damaged hardware.

This allows to have a complete (and static) media graph.

And we want a complete media graph because we want to discover at point
time what's available in the system. (On arm, we could parse the DT for
this instead but we prefer the static media graph approach).

>
>> 
>> 2. If a device breaks after bring up, the entity status can be updated via
>>    multiple paths:
>>    - Userspace queries explicitely for entity status: driver calls
>>      .detect() and reports new status
>>    - Userspace starts streaming: media core will call .detect() to report
>>      new status and will refuse streaming if that entity is disconnected
>>      and is part of the video pipeline.
>
> In general, if a device goes a way, its resources should also be released.
> Right now sub-devices cannot be removed safely, so in the meantime having a
> mechanism to somehow mark the device inactive could be doable. But in the
> long run the sub-device should just go away.

Yes, but this means dynamic media graphs and was considered as a "too
complex" solution for this problem. It also does not addressed the
"discoverability" I mentioned previsouly. When the sub-devices are not
there, how do we know that they could become available?

Using an active/inactive or connected/disconnected mechanism solves that part.

>
> Another question is how this is detected. I'd expect this to be somehow
> use case dependent. Possibly even to such a degree that the user space
> might be in a better position to determine this might be the case, but
> obviously the kernel does need to provide interfaces for this.

The proposal is that each driver supporting fault-tolerance should
implement .detect() in a hardware specific way.
In the imx219 example I posted for v2, we use an i2c register read to
detect if the hardware is there or not.
See:
https://lore.kernel.org/all/20261118-v4l2-sensor-detect-v2-16-1bb1a445b556@kernel.org/

>
>> 
>> 3. If a device breaks while streaming is ongoing, the media core will
>>    detect this. On the start of streaming, the core starts a poll worker
>>    which calls .detect() on each entity that has registered itself as part
>>    of the streaming pipeline.
>>    If an entity transitions state (connected -> disconnected), userspace
>>    is notified and can act upon the change (e.g., by interrupting the stream).
>
> One obvious way to detect this is that the userspace isn't getting images
> when it is expecting them. That provides much better certainty something
> has gone wrong than poking invididual devices -- so do you need something
> else?

Indeed, not getting images is the obvious way. But how do we diagnose
which element in the pipeline is faulty?
In a car, we would need to know if it's the rear view-camera or the
dash-cam that's unavailable since userspace may not take the same
decision based on which one is broken.

>
>> 
>> ## What does the userspace API (uAPI) look like?
>> 
>> ### Entity status
>> 
>> - media_v2_entity gets a "status" field which can be set to CONNECTED (default) or DISCONNECTED
>> - status is populated by driver at probe time
>> - status is updated when userspace calls MEDIA_IOC_G_ENTITY_STATUS
>> - status is updated when userspace starts streaming. If streaming fails, -ENOLINK is returned.
>> 
>> ### Media Controller notifications
>> 
>> - userspace can subscribe to events at media device level (similarly to v4l2 events but via /dev/media*)
>> - userspace can retrieve events via MEDIA_IOC_DQEVENT
>> - uerspace gets MEDIA_EVENT_ENTITY_STATUS_CHANGE with (unique) entity ID when an entity's status change
>> 
>> We believe that this UAPI was the consensus of a discussion we had at
>> Linux Plumbers in Prague (See:
>> https://lore.kernel.org/linux-media/20261021224119.GA383235@killaraus.ideasonboard.com/T/#u)
>> 
>> 
>> ## Compatibility considerations
>> 
>> As of today, applications expects that hardware is fully operational
>> once the device node is available in the user space (See:
>> https://lore.kernel.org/all/5bb26065-d876-4ed9-bb80-a9567a369b5c@kernel.org/).
>> This promise does not hold anymore, but any attempt start a pipeline
>> that contains disconnected entities will return an error code.
>> Applications should be prepared for that eventuality, and nothing bad
>> should happen in the case of old user space using new kernel space.
>
> I'd like to contest this ever was a real issue: if an application doesn't
> have access to all the device nodes (nor devices) it needs, presumably it
> will fail. But is such a failure significantly different in nature compared
> to the case where application has none of the required device nodes? Can
> someone provide an example of this?

With the proposal we have, all device nodes will always be there.
All entities will also be there, since the media graph will always be
"complete".

Each driver involved would be allowed to probe even if the underlying
hardware is not available.
Because all device nodes will be available, applications will assume
that they can capture data from it. Which might or might not be possible
based on the entity status:
- if all entities in the pipeline are CONNECTED -> capture can start
- if at least one entity is DISCONNECTED -> -ENOLINK will be returned

If we take the AM69 SK example:

"""
imx219  9-0010 -> ds90ub953 7-0044 -> ds90ub960 pad0 -+
                                                      |-- pad4 -> cdns_csi2rx -> ticsi2rx
imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
"""

Here, imx219 10-0010 might be "disconnected" and thus starting a capture
that involes that entity will fail with -ENOLINK.


I hope that anwsers the questions. No not hesitate to let me know if I
need to clarify things.

Thanks
Mattijs

>
>> 
>> We acknowledge that the behavior may not be desired in all cases, and
>> thus users can opt-in via a module parameter for the media controller
>> called mc.fault_tolerance.
>> 
>> mc.fault_tolerance defaults to false and can only be enabled at module
>> load time. It cannot be changed at run-time because that would lead to
>> additional (complex) questions such as:
>> - When mc.fault_tolerance=true, drivers can probe without a device. What
>>   happens to the driver when a user sets fault_tolerance to false later?
>>   And what happens to the media graph? Do we need to update/rebuild it?
>> 
>> - When mc.fault_tolerant=false and userspace enables it, we need to look
>>   for a list of drivers that fail to probe and retry probing.
>> 
>> Additionally, we considered it is possible to disable the fault tolerant
>> behavior with a kernel config option, which could also be implemented at
>> a later stage.
>> 
>> We picked a MC module level parameter because we believe that the
>> top-level bridge is a concept that does not hold with modern hardware
>> (see:
>> https://lore.kernel.org/all/3c7168d4-db76-4b51-867a-3ffff99be5e0@collabora.com/)
>> 
>> 
>> # The rationale
>> 
>> This approach has the following benefits:
>> - being fairly simple to implement, understand and support in drivers.
>>   It is not too invasive, and provides a solution for the exact problem
>>   (considering the scope above).
>> - Keeping the media graph links static makes it simple. Entities will
>>   always be there (and thus reflect the hardware description from DT).
>>   This keeps the code much simpler than doing dynamic graph updates.
>> - No policy decisions in the kernel. Userspace can decide how to handle
>>   missing entities
>> 
>> Please let us know what you think.
>
> -- 
> Kind regards,
>
> Sakari Ailus

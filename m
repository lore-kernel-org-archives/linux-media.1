Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910205;
	b=vuwmJA/TZKI51VpZNEALq0uatKrN+De1tQ2EEOQNIcGJY7cQM9DKODI2RE3iOaFnX6XO
	 3c2GWsgrdhYl+jvG2BZSm7zCQ8uEDoiopUWmhl8Wns/x78FTZikwWwIJ2gLD0liho2D4H
	 zWAklw4P9sm026xSnv3JvDHSf24rA7kg9+FiHjeuRdFKVZdn9xe6vnBY/5jPXaU1G5tgx
	 mXCAKxratvs9m6ecRSlp/eab7FauV+iDxboMNugG9fh+Wx+Wmu1XsHJ3tQP6Nxq2to8Aq
	 wd+brvxZdkBoWXjH911/1rm7K04ZRvnC/11FdIV0XgoZb2hG7yTJ6F6k8ZYI739t+5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=mY3rRlKB2hALv3yLXrPpRiypwSCCNeekePIEo/5UgLM=;
	b=no0EI37XMG5TikidGWTf0lkU3Qjmg40BsZX/DliUBbgRhg6vy9125lDjR8//4QaQgtsb
	 e3/kOAMXFZHn8W9tb05DFOmu6MrNU+6dHnIq6kRsSa1WmGzB5VPdzq7zh46cSdFtzOcg5
	 IPXxcDXKv/xz8d/tGgVPdPLYB996DM+kOAiLA20asgVxkSZnMnM9x9DL0jUrXKU+6g+2q
	 cZ0e1MGx7pPhf5G1U8/5nKOgv8ndA822IAIw7TSeMYnZkgRe7EIGQGZ+Cfqh6tT8fiNRi
	 WcxKSbBoOkjN+evqgvsWANxdzXW/Ddk+2msbAi4XJ0/wWCPZHq7qXGK8TcZ+ZiTTshw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDgCpuk4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7747B606A31A;
	Thu, 10 Dec 2026 13:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDgCpuk4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C276B1F00A06;
	Thu, 10 Dec 2026 13:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910205;
	bh=mY3rRlKB2hALv3yLXrPpRiypwSCCNeekePIEo/5UgLM=;
	h=From:To:Cc:Subject:Date;
	b=kDgCpuk4/6K3wKHB06bqPZ2S1hNW12Ma3gKag4/82XxVSChyt5Fe/tl23InlT6B0q
	 q4RnAzGGxz4F84MGXkYgvxcx11U08CCbaV3Ag4nG+NhElpaJZrYANVSeVwgNRWFYjV
	 IzmmUvfG0E9dyXpYlWbx/Wrml6MtEeazwed9fV2XQU4MQvhI+3/8g/zcnW0SeLW5rs
	 hcK82LXFrBDY6/saVZxMXqHIkzI3ZiAeXPB9fm5MojsF8khNYOt2h4CT7S29IOOqU+
	 7/Gc3wsWKGqx+w5sbIUwwcnJ3j5Ot0qyMHfRhZlvnHPFJ3UDabjOdAxmk9M30VDhfa
	 AVJhp9kIgSxpw==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Hans Verkuil <hverkuil+cisco@kernel.org>, Michael Riesch
 <michael.riesch@collabora.com>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, Kieran Bingham
 <kieran.bingham@ideasonboard.com>, Sakari Ailus
 <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, Hans de Goede
 <hansg@kernel.org>, Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Maxime Ripard <mripard@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [RFC v3] media: Fault-Tolerant V4L2
Date: Thu, 10 Dec 2026 14:43:22 +0100
Message-ID: <xhkdbpkv9ntdx.fsf@mkorpers-koolstof.csb>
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

Hi everyone,

Here is the RFC for Fault-Tolerant V4l2

# The problem

On media-centric camera pipelines, every entity is known at boot time
and described statically (for example via device-tree).

The V4L2 framework assumes that every entity of the camera
pipeline is always present. This is a reasonable assumption for
integrated cameras in laptops or phones. However, in automotive systems,
cameras (e.g. rear-view or surround-view) can be damaged or disconnected.
When the framework assumes all sensors are present, a single missing
camera can prevent the entire pipeline from operating.

This is a known problem and has been discussed at various conferences:
* https://www.linuxtv.org/downloads/presentations/media_summit_2026/Michael%20-%20The%20Butterfly%20Effect.pdf
* https://www.linuxtv.org/news.php?entry=2022-11-14-0.hverkuil
* https://lore.kernel.org/linux-media/20261021224119.GA383235@killaraus.ideasonboard.com/T/#u

For example, in the following pipeline:
"""
  imx219  9-0010 -> ds90ub953 7-0044 -> ds90ub960 pad0 -+
                                                        |-- pad4 -> cdns_csi2rx -> ticsi2rx
  imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
"""

If imx219 9-0010 fails to probe, media-ctl -p will show:
"""
                    ds90ub953 7-0044 -> ds90ub960 pad0 -+
                                                        |-- pad4 -> cdns_csi2rx    ticsi2rx
  imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
"""

But we would expect to see:
"""
                    ds90ub953 7-0044 -> ds90ub960 pad0 -+
                                                        |-- pad4 -> cdns_csi2rx -> ticsi2rx
  imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
"""
Notice the missing link between cdns_csi2rx and ticsi2rx.
This happens because v4l2-async has not called all notifiers.

Now, if ds90ub953 7-0044 fails to probe(), media-ctl -p will only show the
following topology:
"""
                                                                    cdns_csi2rx -> ticsi2rx
"""
Whereas we would expect the following:
"""

                                                        +-- pad4 -> cdns_csi2rx -> ticsi2rx
  imx219 10-0010 -> ds90ub953 7-0045 -> ds90ub960 pad1 -+
"""

## The scope

There are related challenges. For example, by loading/unloading a kernel
module, or by binding/unbinding a device, media entities could
appear/disappear any time, resulting in a completely dynamic graph. Same
holds in principle for any hotpluggable hardware, if any. This is beyond
the scope of this RFC.

In this RFC, let us consider hardware that is static and well-known
(based on information from e.g., device tree) but may or may not be
available/functional/ready-to-use. There is no limitation w.r.t.
hardware type. Any camera sensor, camera flash chip, lens driver, video
converter hardware, ... driver can support fault-tolerant operation.

## Related work

An (only remotely) related issue is currently discussed in the scope of
the shared media graph RFC
(https://lore.kernel.org/all/20260619052637.1110672-1-paul.elder@ideasonboard.com/#r).
For a long time, the assumption has been that there is exactly one
top-level device in every media pipeline.
This assumption does not hold anymore in modern camera/video capture
hardware.

There are at least two ways to solve this:

1. One could imagine a single media device for the complete system.
   This would require a completely dynamic graph.

2. Alternatively, there could be one media device that covers all hardware
   that is connected together with hardware paths. This is what the shared
   media graph RFC covers. If there is a decision to follow the latter
   concept, the approach described in the RFC at hand can be considered to
   be completely orthogonal and can be readily implemented.


# The envisaged solution

To solve this, let us go for a simple solution inspired by DRM
connectors. We envisage an ioctl for media entities to report their
current status (connected, available, ready to use, ...).

This allows applications to discover an entity state when discovering
the graph (using media-ctl -p, for example). The entity status is then cached.

When applications start streaming, the status is polled on a regular
basis and reported as a media event every time it changes.
This mandates that the driver can probe even when the device is not
connected. And that the driver reports the initial status to the media
core.

With the many use cases that recent hardware offers, only userspace can
know which hardware is relevant. It is the responsibility of the
userspace application or library to decide this and keep track of the
status of the relevant hardware. To that end, userspace can query the
status of any media entity, and is notified about any changes. The
userspace then decides what the reasonable reaction to any status change
is.

The job of the kernel is only to monitor the hardware and report its
status to the userspace. The media controller framework provides the
generic means to communicate this information and a component that polls
the hardware. The individual driver provide the hardware specific means
to derive the entity status from any hardware information (e.g., I2C
timeout, hardware interrupt, ...).

## Examples

Here are a couple of examples:

1. When a driver probes and the device does not come up, the probe()
   function will mark the entity as disconnected. It's up to each driver to
   decide how to check for a missing device. For example, we could try to
   read over I2C. The media core reports the status (disconnected) to
   userspace.

2. If a device breaks after bring up, the entity status can be updated via
   multiple paths:
   - Userspace queries explicitely for entity status: driver calls
     .detect() and reports new status
   - Userspace starts streaming: media core will call .detect() to report
     new status and will refuse streaming if that entity is disconnected
     and is part of the video pipeline.

3. If a device breaks while streaming is ongoing, the media core will
   detect this. On the start of streaming, the core starts a poll worker
   which calls .detect() on each entity that has registered itself as part
   of the streaming pipeline.
   If an entity transitions state (connected -> disconnected), userspace
   is notified and can act upon the change (e.g., by interrupting the stream).

## What does the userspace API (uAPI) look like?

### Entity status

- media_v2_entity gets a "status" field which can be set to CONNECTED (default) or DISCONNECTED
- status is populated by driver at probe time
- status is updated when userspace calls MEDIA_IOC_G_ENTITY_STATUS
- status is updated when userspace starts streaming. If streaming fails, -ENOLINK is returned.

### Media Controller notifications

- userspace can subscribe to events at media device level (similarly to v4l2 events but via /dev/media*)
- userspace can retrieve events via MEDIA_IOC_DQEVENT
- uerspace gets MEDIA_EVENT_ENTITY_STATUS_CHANGE with (unique) entity ID when an entity's status change

We believe that this UAPI was the consensus of a discussion we had at
Linux Plumbers in Prague (See:
https://lore.kernel.org/linux-media/20261021224119.GA383235@killaraus.ideasonboard.com/T/#u)


## Compatibility considerations

As of today, applications expects that hardware is fully operational
once the device node is available in the user space (See:
https://lore.kernel.org/all/5bb26065-d876-4ed9-bb80-a9567a369b5c@kernel.org/).
This promise does not hold anymore, but any attempt start a pipeline
that contains disconnected entities will return an error code.
Applications should be prepared for that eventuality, and nothing bad
should happen in the case of old user space using new kernel space.

We acknowledge that the behavior may not be desired in all cases, and
thus users can opt-in via a module parameter for the media controller
called mc.fault_tolerance.

mc.fault_tolerance defaults to false and can only be enabled at module
load time. It cannot be changed at run-time because that would lead to
additional (complex) questions such as:
- When mc.fault_tolerance=true, drivers can probe without a device. What
  happens to the driver when a user sets fault_tolerance to false later?
  And what happens to the media graph? Do we need to update/rebuild it?

- When mc.fault_tolerant=false and userspace enables it, we need to look
  for a list of drivers that fail to probe and retry probing.

Additionally, we considered it is possible to disable the fault tolerant
behavior with a kernel config option, which could also be implemented at
a later stage.

We picked a MC module level parameter because we believe that the
top-level bridge is a concept that does not hold with modern hardware
(see:
https://lore.kernel.org/all/3c7168d4-db76-4b51-867a-3ffff99be5e0@collabora.com/)


# The rationale

This approach has the following benefits:
- being fairly simple to implement, understand and support in drivers.
  It is not too invasive, and provides a solution for the exact problem
  (considering the scope above).
- Keeping the media graph links static makes it simple. Entities will
  always be there (and thus reflect the hardware description from DT).
  This keeps the code much simpler than doing dynamic graph updates.
- No policy decisions in the kernel. Userspace can decide how to handle
  missing entities

Please let us know what you think.

Mattijs
Michael

Note: As requested, this is an RFC without any code. For the curious, v2
RFC has some code here:
https://lore.kernel.org/all/20261118-v4l2-sensor-detect-v2-0-1bb1a445b556@kernel.org/

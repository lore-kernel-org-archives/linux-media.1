Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501223;
	b=f0UNWjoyDCmHvxKUAI07VyM/HbNrYhDPU1+iQnThb8jv6KWpAAMbDS8+k9MV8gGD4O7r
	 +TBXGvBqpz87WiitDSPNUPY6QmuEkkZ/jAq1kVEC1L6XG51xTyOsAYlFkcnoJrHxXsyz1
	 LsWBLYxcw9gDmISfnyiuOpIczvRAQqSFlJco6w6Pu0jIrpFIE1iHe2QoM5wfj6MHkzAi0
	 AkkvQ9wzkopbgyLzZ+pUVb6pzaBmrFpUs55uTqyVnhMaKnVFXewQU6uHs7dKNJW4UhZHQ
	 RpodLoTxeLBuimo74mvGvKFxAHtHB7GfG4Pzb1fjLXAorSyzvLd/m3wyoKtn5iqNgOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501223;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2rjuaO4FN4BhWJbl/5P7NbmD6tzPR6A0GZWVS7IK7Es=;
	b=gTyUVAYK5RpSn8CfNUfYQp66rnhgU87/lVX8kUfDsfXqm7KmDPtUstNJob1DF+p33Gyx
	 nv64cP+25l7wXyUsEPrayC/dpxCs0YGaGm/c21yMB3t65SiZy02ffnmVMaK7PMWxuj57H
	 re2/8xaM/ZmoxnB1udfhYrsS+ICbU9wiWlEda0UDtXX3gHvT89g8iIAKLX4Jl/1eRq/Qb
	 Of83f6JUUNxh2OAHfjZ4KMSDZm4BOG4cGkgbz0eqlOVY1cSWTapswNhvEL5L5FIl+aoQP
	 8SwW268b3/j0Gg8BE23YSrjWpOTDYBnVTPgAIrg4Iy0u+UQ/pQIwR8g1c4CtD9DjIRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Pgovs5gt;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7619C606A31D;
	Thu, 17 Dec 2026 09:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7619C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Pgovs5gt
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 9785A177;
	Thu, 17 Dec 2026 10:50:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501041;
	bh=QaJ5yfB0HmfN9P8UhSitfGsgIkOxAMsxJl++jegPWUQ=;
	h=From:Subject:Date:To:Cc:From;
	b=Pgovs5gtThwRDXlWSSCk9y4Elgt3sUZGeVKCbTSJhKAR1jU8WOGB3I8UIv4NosP+9
	 v2zeGbqfc8yWXt8UP0UqLC46NoDaOQHrCgoHXp8sIkGYKBbfkF4yNifucFZKLTUz63
	 X39xs4+JcRdgPFWCLfT+6gE2xbeWc8bg7cKr3rw4=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Subject: [PATCH v3 00/24] media: Add support for multi-context operations
Date: Thu, 17 Dec 2026 10:53:13 +0100
Message-Id: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2OywrCMBBFf6Vk7UjS1r4Q8T/ERR5THbFNzaRFE
 P/dWF0eOHPmvgRjIGTRZS8RcCEmPyYoNpmwVz1eEMglFrnMK5WrCob5Hsn6MeIzQtnWtaua0qA
 qRDqZAvb0XHOn8495Nje08dv4GwEfc/oTf5owmhGsHwaKXdZj0ZpdL3dSll99QGa9juiy/bpBq
 QZMCYu90gOIJ1hqkGAa2yin2kKb/kgONfvReB3cNpUP4vx+fwCkuWpI6gAAAA==
X-Change-ID: 20261216-multicontext-4977d684be13
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Jai Luthra <jai.luthra@ideasonboard.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 Naushir Patuck <naush@raspberrypi.com>, 
 David Plowman <david.plowman@raspberrypi.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Anthony McGivern <anthony.mcgivern@arm.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Nayden Kanchev <nayden.kanchev@arm.com>, 
 Konstantin Babin <konstantin.babin@arm.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Michael Riesch <michael.riesch@collabora.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Antoine Bouyer <antoine.bouyer@nxp.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>
Cc: Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>, 
 Hans Verkuil <hverkuil@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11483;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=QaJ5yfB0HmfN9P8UhSitfGsgIkOxAMsxJl++jegPWUQ=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EWqWlwVprFQ0S3HLjYAln4WR3FJcnpbnunm
 i+hzc90reGJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxFgAKCRByNAaPFqFW
 PM5eD/sHRw2kG9mGnHYgJYGhRLbd4+wCbndSbVTdqpkd701kOk6lsjlpWs3k9gynKefOs0O9Atl
 lOys3I41OyhuzHgTpU82WMg9OBITD7OQqjaoxWICCgKY0h2nNAkGqwP4Lv27kV4eXS5Sj1KQt8d
 Z+2frYRlXyLgKAweS+Fw6qbwCHtMcyOFW5/TCS4aorWAuWQkgh5Azef2h4QaoBxVjpf+7BIfI7Y
 Hn7WWIIR62y8CaLLIhKrdGzTT3hZVCFlVdBHLOZ/dv1iOzzh2bAOo7ASiCYyty9V3Y/gmOdNbb7
 KkbHxPU35SVBYvjCzkyNK/2pW8Xbj2Bo/P6tkuzq5QUCfldf4wRQJ0BodLx0mQ2R0uA7A1yc0Wv
 fui4XPrlixsvo+6b0DUhi9BpJQtn/THjKinz3qv4Vv4rV4+foJ6xnzeQfKmHUQ4FUeF4vaWxQiz
 qKE8bSAkX1+eoDsqCUYHA/KfHWwRqcuYDGpxr3QEZqqB8VbuhXFUV8AL/98rgsqcAlo/q/o55Xl
 b1FKe7bYJOeoL/syMb/9hg3qbj7eX8ZM6c+x8evHVyLdByzb0yPfl9m1I6t26lcpGlvYLhBJRTl
 UEx/1DnAt11JMZSxz4beUjMqd37BQ86379/p1ILkHH7x/VDmSFpPVtkR5Wzovm2tnrySOSgxlGU
 xaWHJUFlLEcMuzg==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

Modern ISPs are designed to handle multiple "streams" of data, not necessarily
related to the same image or video stream.

The hardware resources are generally time-multiplexed between different
execution contexts at the hardware or firmware level and in order to operate the
ISP with multiple video sources it is necessary for drivers to keep track of
per-context data and resources.

In V4L2 the M2M framework supports multiple contexts through multiple opens of
the same video device. This doesn't however support drivers exposing multiple
video devices and sub-devices. Several out-of-tree drivers implement
multi-context support by registering multiple 'logical' instances of the same
media graph, one for each context. This effectively multiplies the number of
video device nodes and subdevice nodes. Userspace applications open one media
graph instance and operate on the corresponding video devices, under the
impression of dealing with a dedicated instance of the sole underlying hardware
resource.

This solution is however a short term hack, it doesn't scale well when the
number of contexts grow. ISPs such as the Mali C55 have been designed to process
8 cameras concurrently, and other ISPs may do more.

For this reason, a solution to expose and manage multiple execution contexts
without duplicating the number of media, video and sub-devices registered to
userspace is needed to improve support for multi-context devices in V4L2.

The series enables userspace to multiplex the usage of a media device and of
video devices without duplicating the number of devnodes in userspace, by
introducing the following concept in the framework:

- Media Device Context: a context created at media-device open time and stored
  in the media-fh file handle. To a media device context is associated a list
  of media entity contexts which are 'bound' to it.

- Video Device Context: represents an isolated execution context of a
  video device. By storing the data and the configuration of a video
  device userspace is allowed to effectively multiplex the usage of a
  device node.

- Video Subdevice Context: represents an isolated execution context of
  v4l2 subdevice. It stores that subdev state which is now available in
  three locations:
  - in the file handle: for TRY formats
  - in the subdevice: for ACTIVE formats to support operations of subdevices
    drivers that do not implement context support
  - in the subdevice default context: for ACTIVE formats to support
    operations of subdevice drivers that implement context support and
    are operated by non-context-aware userspace
  - in the subdevice file-handle context: for ACTIVE formats to support
    operations of subdevices drivers that implement context support and
    are  bound to a media device context

  Both the Video Device Context and the V4L2 Subdevice
  Context extend the Media Entity Context base type so that the MC and
  V4L2 layers are kept independent one from each other.

- A Video Device Context is created by a new ioctl VIDIOC_BIND_CONTEXT and is
  stored in the v4l2-fh file handle.

- A V4L2 Subdevice context is created by a new ioctl
  VIDIOC_SUBDEV_BIND_CONTEXT and is stored in the v4l2_subdev_fh file
  handle.

  The VIDIOC_BIND_CONTEXT and VIDIOC_SUBDEV_BIND_CONTEXT ioctls associates a
  Video/Subdevice Context to a Media Device Context. By binding a set of video
  devices and subdevices to a media device context userspace can create several
  isolated 'execution contexts' which can be operated independently one from
  each other.

- A V4L2 Video Device and V4L2 Subdevice default context is made
  created to allow drivers that implement multi-context support but are
  operated by userspace that is not context aware (IOW doesn't call
  VIDIOC_BIND_CONTEXT).

The first 20 patches implement the above described changes in the
framework:

For testing the implementation I used both Raspberry Pi5 PiSP and
RaspberryPi4 BCM2835-ISP using the patches from Jai which are currently
in review.

Both drivers however only implements video devices, as the single ISP
subdev is not exposed to userspace and doesn't require any
configuration. To test the V4L2 subdev context operations I had to first
expose the ISP subdev to userspace and implement link validation and
pipeline allocation for it.  A branch for testing sudev operations is
available on request.

In order to validate the fact that introducing context support in
drivers doesn't break existing userspace which is not context-aware,
capturing from a single camera with [mainline libcamera + ISP subdev
configuration] has been tested as well.

CI:
https://gitlab.freedesktop.org/linux-media/users/jmondi/-/pipelines/1824260

The documentation errros seems unrelated, while I'm not sure I
understand if the virtme tests failure are anyway related or not.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
Changes in v3:
- Add support for BCM2835 ISP and port it to multi-context
- Add a 'bound' entity operation which is used by BCM2835 ISP
- Add cleanup macros for video_device_context_put and
  v4l2_subdev_context_put
- Document VIDIOC_BIND_CONTEXT and VIDIOC_SUBDEV_BIND_CONTEXT
- Address bug reports from John Cox @ RPi
- Address grammar fixes from Micheal @ Collabora
- Link to v2: https://lore.kernel.org/all/20250724-multicontext-mainline-2025-v2-0-c9b316773486@ideasonboard.com/#r

Changes in v2:
- Add "media: uapi: Add 'flags' to media_device_info"
- Fix robots complaints by protecting users of symbols only defined if
  CONFIG_MEDIA_CONTROLLER with pre-processor guards
- Link to v1: https://lore.kernel.org/r/20250717-multicontext-mainline-2025-v1-0-81ac18979c03@ideasonboard.com

rfc->v1 Compared to the RFC version sent in September 2024:
  - Implement support for V4L2 Subdevice context
  - Implement context-aware pipeline start and link validation
  - Break out from Sakari's media lifetime series the only 2 required
    patches that introduce media_device_fh
  - Test the BE ISP subdevice by implementing support for the ISP
    subdevice in the BE driver

To: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Hans Verkuil <hverkuil@kernel.org>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
To: Kieran Bingham <kieran.bingham@ideasonboard.com>
To: Jai Luthra <jai.luthra@ideasonboard.com>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>
To: Naushir Patuck <naush@raspberrypi.com>
To: David Plowman <david.plowman@raspberrypi.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Hans de Goede <hansg@kernel.org>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Anthony McGivern <anthony.mcgivern@arm.com>
To: Vincenzo Frascino <vincenzo.frascino@arm.com>
To: Nayden Kanchev <nayden.kanchev@arm.com>
To: Konstantin Babin <konstantin.babin@arm.com>
To: Linus Walleij <linusw@kernel.org>
To: Michael Riesch <michael.riesch@collabora.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Antoine Bouyer <antoine.bouyer@nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>
Cc: linux-kernel@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linux-rpi-kernel@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>

---
Jacopo Mondi (22):
      media: media-entity: Introduce media_entity_context
      media: media-device: Introduce media device context
      media: v4l2-dev: Introduce video device context
      media: v4l2-ioctl: Introduce VIDIOC_BIND_CONTEXT
      media: Documentation: Document VIDIOC_BIND_CONTEXT ioctl
      media: Introduce default contexts
      media: v4l2-dev: Add video_device_context_from_file()
      media: v4l2-dev: Add video_device_context_from_queue()
      media: videobuf2-v4l2: Support vb2_queue embedded in a context
      media: v4l2-subdev: Introduce v4l2 subdev context
      media: v4l2-subdv: Introduce VIDIOC_SUBDEV_BIND_CONTEXT
      media: Documentation: Document VIDIOC_SUBDEV_BIND_CONTEXT
      media: v4l2_subdev: Introduce default context
      media: v4l2-subdev: Add subdev state accessor helpers
      media: v4l2-subdev: Get state from context
      media: media-entity: Support context in pipeline start
      media: mc-entity: Add link_validate_context
      media: v4l2-subdev: Validate media links with context
      media: uapi: Add 'flags' to media_device_info
      media: pispbe: Add support for multi-context
      media: bcm2835-isp: Remove support for multiple instances
      media: bcm2835-isp: Add support for multi-context

Laurent Pinchart (1):
      media: mc: Add per-file-handle data support

Sakari Ailus (1):
      media: mc: Maintain a list of open file handles in a media device

 .../media/mediactl/media-ioc-device-info.rst       |   6 +-
 .../userspace-api/media/mediactl/media-types.rst   |  13 +
 .../userspace-api/media/v4l/user-func.rst          |   2 +
 .../media/v4l/vidioc-bind-context.rst              |  83 +++
 .../media/v4l/vidioc-subdev-bind-context.rst       |  82 +++
 drivers/media/common/videobuf2/videobuf2-v4l2.c    | 139 ++--
 drivers/media/mc/mc-device.c                       | 211 +++++-
 drivers/media/mc/mc-devnode.c                      |  20 +-
 drivers/media/mc/mc-entity.c                       | 214 +++++-
 .../broadcom/bcm2835-isp/bcm2835-isp-common.h      |  31 +-
 .../broadcom/bcm2835-isp/bcm2835-isp-params.c      | 210 ++++--
 .../broadcom/bcm2835-isp/bcm2835-v4l2-isp.c        | 718 +++++++++++++--------
 .../media/platform/raspberrypi/pisp_be/pisp_be.c   | 603 ++++++++++++-----
 drivers/media/v4l2-core/v4l2-dev.c                 | 172 ++++-
 drivers/media/v4l2-core/v4l2-device.c              |  11 +-
 drivers/media/v4l2-core/v4l2-fh.c                  |   1 +
 drivers/media/v4l2-core/v4l2-ioctl.c               |  83 ++-
 drivers/media/v4l2-core/v4l2-subdev.c              | 414 +++++++++++-
 include/media/media-device.h                       | 235 +++++++
 include/media/media-devnode.h                      |  22 +-
 include/media/media-entity.h                       | 173 ++++-
 include/media/media-fh.h                           |  36 ++
 include/media/v4l2-dev.h                           | 255 ++++++++
 include/media/v4l2-fh.h                            |   3 +
 include/media/v4l2-ioctl.h                         |   7 +
 include/media/v4l2-subdev.h                        | 297 +++++++--
 include/uapi/linux/media.h                         |   6 +-
 include/uapi/linux/v4l2-subdev.h                   |  11 +
 include/uapi/linux/videodev2.h                     |  11 +
 29 files changed, 3355 insertions(+), 714 deletions(-)
---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261216-multicontext-4977d684be13
prerequisite-message-id: <20261118-b4-vchiq-isp-v7-0-b8c81d193abf@ideasonboard.com>
prerequisite-patch-id: 2a3d146ddfc090b5854a785c99a13f4224ba7ecc
prerequisite-patch-id: 8a3b03ea5af57c5a2afacc2ad9a5ec81c1b61280
prerequisite-patch-id: 43f93c8d8635841c34e2521b85930eab149b60e9
prerequisite-patch-id: 6d7834c2af2981f0a5b28acb69c925bcf0058efe
prerequisite-patch-id: 3098e28a04904a5f11fd5f9317a781580073b423

Best regards,
--  
Jacopo Mondi <jacopo.mondi@ideasonboard.com>


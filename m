Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501238;
	b=pbaV/eg+ChbshvUQZpAuXDDb0UK9N5Asu+5n07C5WJz4n+eqtCcurf0FJUDXDg2TJC8n
	 f8B0aW6T6GDTREeN8RqYK0/CH4KvI4VJlJaLNhMUUHdzYoljj6eiuiQXIxKSkphh3VfSr
	 LW++aFDwRriWVpsmUd2uBurLJQykVpea5OUVeINooaLjBu/5zYWBDBkvJVLhvxLSi4eB8
	 XNzdbcZokyk7SUuJWQjy6q330CaIea0F5IuzB7Yt5omKmeTG1CTvYbOJ+PDSlUm9KeTAA
	 AISm/S2MNFd4QxAp7k7ZpGSwwM+pPc28Vqc3l3vEdDbbTXrlqr8Jzxpmqq0B1upbKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501238;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iszWd2s6sH5YNPmTQi9Qg/PE5EW5JYmh2TYqaY4IctI=;
	b=06pU1oydaYFq5W4on6YnjyIBGc0knOsb7FqC2KvN2lB5VX3uGpgBxrswAT19ar/TgE7g
	 PhuRN7qzUMEk7P9b9vBqQKzcAk6TLXkp3g8gTrI9IarZwgotVv9kpS0YjWdt1x7KakARi
	 vQvwlSNFOFCynJt+MarKk8TPj0nV3K5HU8H+LaPxWsAwGSkGSKKpp0j3Y3zOkWCNfgSx8
	 rliMNtnSyfLLgMfM8FhYCRODiu4xE403I23zAvWLDqpuqQApMVVdLHeF16+GmmI8oL45x
	 LTMnb7Dfvvnt2GV4qBUnTWWsviV9xGSWNpylG99Sto+lQKjTVbOf5Klgix2Y9Zf4XLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=MX66PTNB;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5E360A3812;
	Thu, 17 Dec 2026 09:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5E360A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=MX66PTNB
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id D4AAD241C;
	Thu, 17 Dec 2026 10:50:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501060;
	bh=Kkr9DcqrDliSLzE5LOJadBGle3qx6Vb0/S/eckmOP9g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=MX66PTNBrDXkg19RlphG9QdZE7Njv7sRMSL2oVZ20wPbxR0uM4amQOEyQ+76OFP2z
	 9FYwPVIL12CvgwsI2+4i30ixoFHxEu07iA4wd+ll5qdnvT6QJp2RncMktrxwf71lAD
	 2koQirZZhO1d5yKKlCH5LaYGEJd0y0XyyWycOduk=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:27 +0100
Subject: [PATCH v3 14/24] media: Documentation: Document
 VIDIOC_SUBDEV_BIND_CONTEXT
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
Message-Id: <20261217-multicontext-v3-14-29a163b875eb@ideasonboard.com>
References: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com>
In-Reply-To: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com>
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
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3757;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=Kkr9DcqrDliSLzE5LOJadBGle3qx6Vb0/S/eckmOP9g=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EYU0YZBB9cTg/a8XiemrTzVr/gVSVzilVcO
 3AHWDmvHUuJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxGAAKCRByNAaPFqFW
 PP8vD/wLNaIbvYm/myhQQk0lmpKNXJ5vuPQ3qML5yos5rifiuejGvsUjzcD8v3zfAiEFeqJX7R+
 2Xj6I94Uv1m5KQYwOdy3ynGy/igr/MUBQnQHDP2rdCMKhOUWsCVdBUaa3lyJC3+Hl1vUdlcsATv
 LOt9hGyxU5rvk839Zb3CdOXsoa/TXZ3DWBY9DcitrIBUIYd3TqnvB4kLwtyW/6tsIdrrDayT5HM
 BkyQDJK4tUfx1c14oEyOG/ULWiF/VRjNJbNa02bTqY2uRk3AlDhPdis8inFSenfsS4wydonbwbH
 2c5kAFEP6TTnFM0dZ62hPZrSWjGLUs2/WRGxLYbygaIF+VS94iuTFgkCiQ//wjj/rIbYFKbGbNW
 LpPBzhBUcDGZQ/7ekgsE15mVom2YyspECqEWC18im6lplR+gAR5rkJXeukggmaF1KtFzkX8G4xp
 fLqFJBSAJgXZb9r5XnkXIvL2mw6v/5W7Zu2kTGm9fdm3VxbE/yahE1TbxepZkr65d80ppxH2egH
 gjl+7myF8SIBjf6ioS9oULwGzyYc7laB/g25cl2N2QF2MZUM09hZQUTTAjoMo/9kkq4ck3ALX6R
 8R2Ljjbmk1L0KKskv2GevwSTszSySb82RaMlmkzUxADt0Vn4Q/B1enJZUG7D4BVzh/wP1xmapDb
 KjRrJcYuOVd2jrw==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

Document the newly introduced VIDIOC_SUBDEV_BIND_CONTEXT ioctl.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 .../userspace-api/media/v4l/user-func.rst          |  1 +
 .../media/v4l/vidioc-subdev-bind-context.rst       | 82 ++++++++++++++++++++++
 2 files changed, 83 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/user-func.rst b/Documentation/userspace-api/media/v4l/user-func.rst
index 03a9254af747..c4b89b4b9b51 100644
--- a/Documentation/userspace-api/media/v4l/user-func.rst
+++ b/Documentation/userspace-api/media/v4l/user-func.rst
@@ -67,6 +67,7 @@ Function Reference
     vidioc-remove-bufs
     vidioc-s-hw-freq-seek
     vidioc-streamon
+    vidioc-subdev-bind-context
     vidioc-subdev-enum-frame-interval
     vidioc-subdev-enum-frame-size
     vidioc-subdev-enum-mbus-code
diff --git a/Documentation/userspace-api/media/v4l/vidioc-subdev-bind-context.rst b/Documentation/userspace-api/media/v4l/vidioc-subdev-bind-context.rst
new file mode 100644
index 000000000000..58438b70d9a6
--- /dev/null
+++ b/Documentation/userspace-api/media/v4l/vidioc-subdev-bind-context.rst
@@ -0,0 +1,82 @@
+.. SPDX-License-Identifier: GFDL-1.1-no-invariants-or-later
+.. c:namespace:: V4L
+
+.. _VIDIOC_SUBDEV_BIND_CONTEXT:
+
+********************************
+ioctl VIDIOC_SUBDEV_BIND_CONTEXT
+********************************
+
+Name
+====
+
+VIDIOC_SUBDEV_BIND_CONTEXT - Bind a subdevice to a media context
+
+Synopsis
+========
+
+.. c:macro:: VIDIOC_SUBDEV_BIND_CONTEXT
+
+``int ioctl(int fd, VIDIOC_SUBDEV_BIND_CONTEXT, struct v4l2_subdev_context *argp)``
+
+Arguments
+=========
+
+``fd``
+    File descriptor returned by :c:func:`open()`.
+
+``argp``
+    Pointer to struct :c:type:`v4l2_subdev_context`.
+
+Description
+===========
+
+This ioctls is used to bind an open subdevice instance, identified by
+the ``fd`` argument to a media device context, identified by the ``context_fd``
+field of struct :c:type:`v4l2_subdev_context`.
+
+The identifier of the media device context to bind the subdevice to is the
+file descriptor returned by a call to :c:func:`open()` on the media device
+the subdevice is part of.
+
+The ``VIDIOC_SUBDEV_BIND_CONTEXT`` ioctl is only valid if the media device the
+subdevice is part of declares support for multi-context operations by setting
+the ``MEDIA-DEVICE-FL-CONTEXT`` bit in the ``flags`` field of struct
+:c:type:`media_device_info` as returned by a call to the
+``MEDIA_IOC_DEVICE_INFO`` ioctl.
+
+After calling this ioctl on the file descriptor ``fd`` all the operations on
+said ``fd`` will be isolated at the process level from the ones performed
+on other file descriptors referring to the same subdevice.
+
+The binding association performed by ``VIDIOC_SUBDEV_BIND_CONTEXT`` stays valid
+until the bound file descriptor is closed.
+
+
+.. c:type:: v4l2_subdev_context
+
+.. tabularcolumns::  |p{7.4cm}|p{4.4cm}|p{5.5cm}|
+
+.. flat-table:: struct v4l2_subdev_context
+    :header-rows:  0
+    :stub-columns: 0
+
+    * - __u32
+      - ``context_fd``
+      - The file descriptor that identifies a media device context, as returned
+        by a call to :c:func:`open()` on the media device the subdevice
+        belongs to.
+
+Return Value
+============
+
+On success 0 is returned, on error -1 and the ``errno`` variable is set
+appropriately. The generic error codes are described at the
+:ref:`Generic Error Codes <gen-errors>` chapter.
+
+ENOTTY
+   The subdevice driver doesn't implement support for multi-context operations.
+
+EINVAL
+    The media device context file descriptor is not valid or the binding
+    operation failed.

-- 
2.56.1


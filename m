Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501245;
	b=2frV1YedzqCtbnlBqpbG15khox49/NF5mlg46SkEf8WFI3qbEqYeiDM9i2rLan+yM4Fv
	 ro67kZpmTj4AxHQ9t8+6Es2dpzaZKsyyEQHRhHzoG8Tn2TBk9cEYXX/9SPswaxUGIIxEN
	 i7NASamzK3AOxB2lDthGGG26ACFWB8t9vEWLYiN49TA23yD0lxnxsu/VHsKnGgV/w2Qzf
	 ZjV/ItXSpCNBE9qVTjflwNlX+4FfbW+2XWw3nY67a6vV/MkIcuscBV3oC+r4pLwirHUxJ
	 tPqJfgIVCfV7K/HRAqO+6c9A5D9fe4DBFYVEwAp+ya3G+R2nr0TClPPvVZJMWsSMWXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501245;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xRTnQ+JL3EkxPINK/R0U4lPumZytwTc/kLi8eL8jmrM=;
	b=MaNAzsIhLH5eLZsvA2b/L4YfTtd9WA6+g9Fv81qN8sY5oivARQzZUuR06f8krknVEIhS
	 HX9Rqy3NCdKCHAU6vVhHMCFWZLprwjMsCeW1G5CCHxgOXMsXeaqWWaQASIHAv5z9huQDP
	 Ex74iTA2TYjir49Xo0vVLE//ieWK78QjuS/HZkDfzzlcSBtVJlFHfipUM3GsztTY70mLU
	 xpL8PbgmOPKLDrPjoNjr0SSYVTY+YXhz8gREl5x4b8h7FvUmid2o8QXYOyprEzNGthaFh
	 /BsQPtdZUYR66Pw18oNLmRbPa5P2QHWRe6+GpXxuXmjkzyMsHxAZ/RVD/Cz/mXCVC1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=oHqJoF0j;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989C6606A6B0;
	Thu, 17 Dec 2026 09:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 989C6606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=oHqJoF0j
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E019E177;
	Thu, 17 Dec 2026 10:51:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501069;
	bh=BoP+uDb453NaWCf7zrxY9PvjO0F9vbbND6dsPkej1bI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oHqJoF0j6NiE1xGGh+8lQuYr/+T3jUc7Xtfj5bLqXGbMd8EscF2bwue8rBohbzmNs
	 LLjeBD2YeutW4XXZ1A56CEDuE06V7cBBR/rLPIN8Ci9Uv697+8FAHAevAG9qntV5ZY
	 Y0GzXc0ZWij0Am+IUaie1k6KOzO2iwVsU2+hF0JQ=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:34 +0100
Subject: [PATCH v3 21/24] media: uapi: Add 'flags' to media_device_info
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
Message-Id: <20261217-multicontext-v3-21-29a163b875eb@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4771;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=BoP+uDb453NaWCf7zrxY9PvjO0F9vbbND6dsPkej1bI=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EZcTzzpUlWtMydz9Oc6HLBHtDT4WBYatbxy
 p3i8wmfPNWJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxGQAKCRByNAaPFqFW
 POTID/kBadL18jmEDriSLYtFpW4XW4EpAvoWPThzKSArG+xG+oKnU1lSG7jAAJVwCGwEI213Kwr
 RGsWVu7CtdgNI2zNUNTD3qLXc37gOrNS9UsvGt8YDDcBwdxA/OrQJIw8wE41LYPlD1VY/aXKx75
 ee27n6pWA85QH0KyXNi7QY8HFdK4HF1PhkIzpY/UJhE2IVjt6IxPuGQw1JATCyvQg1UaUaD+CtK
 oTZf+uHXnXyFiZ08NfNaJW/bfQiglBV5ylziF729nCrN2ZBSkCkaov6/fzD/1G3SXaJUI4c5JdS
 dZryk+N3UwQBBpTX2MWae+eE3WHoL1Jnm/SPT+20OaigWutENFRx/XfNP72WeH1VI45KgjmpqQi
 1UggJtCr1+mebadd01Mq2upy5NVoBF9isFORkSxdjuW8scuOfzQO74njQ1mRezqK1PlD+ZcaGi1
 28dmoNihIiyZiVfD/ZmVNsrd+YNB2rLMvttR0Incd5ePPefZVnQibjORJFIAbsDfKlJIvkIq2N2
 mexCdw+zym1S0fgJzrsLbrE0fsIW+eMtaFgPJg+GHmI7q9L6xj7vwEJ19W91mvLNAdR7pRulNmm
 XZSoa7DJYCL4B3G67As9kFQ9zhhul0eR1VPc9otUx+fHF3T8KpHMKBpKXIrsimGOxFUyicG4lur
 SbFFmwBv7c5lPzA==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

The 'struct media_device_info' type is used to return information
on the media device using the MEDIA_IOC_DEVICE_INFO ioctl.

Add a 'flags' field to the structure by using a 32-bit integers from
the reserved space to report the media device flags to userspace.

Introduce a new flag MEDIA_DEVICE_FL_CONTEXT that allows drivers to
report support for multi-context operations.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 .../userspace-api/media/mediactl/media-ioc-device-info.rst  |  6 +++++-
 Documentation/userspace-api/media/mediactl/media-types.rst  | 13 +++++++++++++
 drivers/media/mc/mc-device.c                                |  1 +
 include/media/media-device.h                                |  7 +++++++
 include/uapi/linux/media.h                                  |  6 +++++-
 5 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/Documentation/userspace-api/media/mediactl/media-ioc-device-info.rst b/Documentation/userspace-api/media/mediactl/media-ioc-device-info.rst
index d56ee6669ab9..f2ff7a2b860c 100644
--- a/Documentation/userspace-api/media/mediactl/media-ioc-device-info.rst
+++ b/Documentation/userspace-api/media/mediactl/media-ioc-device-info.rst
@@ -87,7 +87,11 @@ ioctl never fails.
 	  this identifies a particular driver.
 
     *  -  __u32
-       -  ``reserved``\ [31]
+       -  ``flags``
+       -  Media device flags, see :ref:`media-device-flag` for more details.
+
+    *  -  __u32
+       -  ``reserved``\ [30]
        -  Reserved for future extensions. Drivers and applications must set
 	  this array to zero.
 
diff --git a/Documentation/userspace-api/media/mediactl/media-types.rst b/Documentation/userspace-api/media/mediactl/media-types.rst
index 4f6d1ecf2853..2990fa7c3ec0 100644
--- a/Documentation/userspace-api/media/mediactl/media-types.rst
+++ b/Documentation/userspace-api/media/mediactl/media-types.rst
@@ -235,6 +235,19 @@ Types and flags used to represent the media graph elements
 
 ..  tabularcolumns:: |p{5.5cm}|p{12.0cm}|
 
+.. _media-device-flag:
+.. _MEDIA-DEVICE-FL-CONTEXT:
+
+.. flat-table:: Media device flags
+    :header-rows:  0
+    :stub-columns: 0
+
+    *  -  ``MEDIA_DEVICE_FL_CONTEXT``
+       -  The media device supports multi-context operations
+
+
+..  tabularcolumns:: |p{5.5cm}|p{12.0cm}|
+
 .. _media-entity-flag:
 .. _MEDIA-ENT-FL-DEFAULT:
 .. _MEDIA-ENT-FL-CONNECTOR:
diff --git a/drivers/media/mc/mc-device.c b/drivers/media/mc/mc-device.c
index 78be0f7f08fd..21ef7e6a5f5e 100644
--- a/drivers/media/mc/mc-device.c
+++ b/drivers/media/mc/mc-device.c
@@ -121,6 +121,7 @@ static long media_device_get_info(struct media_device *dev, void *arg)
 	info->media_version = LINUX_VERSION_CODE;
 	info->driver_version = info->media_version;
 	info->hw_revision = dev->hw_revision;
+	info->flags = dev->flags;
 
 	return 0;
 }
diff --git a/include/media/media-device.h b/include/media/media-device.h
index 1f0d241d8b49..6333606f349b 100644
--- a/include/media/media-device.h
+++ b/include/media/media-device.h
@@ -158,6 +158,7 @@ struct media_device_ops {
  * @serial:	Device serial number (optional)
  * @bus_info:	Unique and stable device location identifier
  * @hw_revision: Hardware device revision
+ * @flags:	Media device flags
  * @topology_version: Monotonic counter for storing the version of the graph
  *		topology. Should be incremented each time the topology changes.
  * @id:		Unique ID used on the last registered graph object
@@ -225,6 +226,11 @@ struct media_device_ops {
  *    necessary to run @enable_source and @disable_source handlers.
  *    Callers should hold graph_mutex to access and call @enable_source
  *    and @disable_source handlers.
+ *
+ * The @flags field reports the media device capabilities:
+ *
+ * %MEDIA_DEVICE_FL_CONTEXT
+ *    indicates that the media device supports multi-context operations.
  */
 struct media_device {
 	/* dev->driver_data points to this struct. */
@@ -236,6 +242,7 @@ struct media_device {
 	char serial[40];
 	char bus_info[32];
 	u32 hw_revision;
+	u32 flags;
 
 	u64 topology_version;
 
diff --git a/include/uapi/linux/media.h b/include/uapi/linux/media.h
index 2da6ae4da003..e7012d835059 100644
--- a/include/uapi/linux/media.h
+++ b/include/uapi/linux/media.h
@@ -23,6 +23,9 @@
 #include <linux/ioctl.h>
 #include <linux/types.h>
 
+/* Media device flags. */
+#define MEDIA_DEVICE_FL_CONTEXT			0x00000001
+
 struct media_device_info {
 	char driver[16];
 	char model[32];
@@ -31,7 +34,8 @@ struct media_device_info {
 	__u32 media_version;
 	__u32 hw_revision;
 	__u32 driver_version;
-	__u32 reserved[31];
+	__u32 flags;
+	__u32 reserved[30];
 };
 
 /*

-- 
2.56.1


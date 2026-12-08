Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752695;
	b=xEvhygEJhegLJw/51cvb1eOPI90q+UQWPUAwYjtEbfN/4mL7miNpjexazMy8q46UpYAq
	 52x4gIFRNeN7LdqgOmKyaDViyTDBqvHIfA49TSsHR36iyJt25M/JC7YNHNIYuDh8L5BcH
	 tjELkIydiTfgY+vNSsyUP23R1U4zsQYTxlKRmQ7+wXLh0+0118sZKqLoqm1gORk9uTE5q
	 VpK3+1DEbGVXZicBuyKtHFFEkK8sDW558GrbTRUGJq0X0J5PWSyrRR6wuPSJThEddQxH3
	 6KlCRHXsnacAp+knZZKk93pRxl4dTzAqB1pJ/4Ul71CDpMjhmTYSItTL2NVA/jQalFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752695;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S+/9VQ1ejsbnT3LkeoZ0FBSKOHQV0dRgWxmxHveaw1w=;
	b=BnDQqD50VJdDK+VoPInAEUDKaI3AZnMBVrdzVGF9YKN3KjrvFBI43xOKQByZbc9HJByz
	 xVPBuqrvgqpkszezvlr+GpmvdX342DVlXZTZmkCqZ5xNIOjH3XrAr6A4HKitlYRX0vxzj
	 XMXrFB2La0PG6VUwtSVNDkMGIy5FptZ0xmI6qZbrRkJSr8jzsfI3bQ/+nVf0vCU9gBBCC
	 dY7+DL61xSt376rsjPc+Vw/PicTQ3tFT7ZbKGNBGc0zJYNPSQakPcHZHSyaWFoDG7Kebq
	 7bBJ8qZHYnGejyqY6z1qgji3ex2XcX6+XxGyyYLlcNe2I3NpBz7KGfy6AVZffV042zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VWLhki4s;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 327F1606A338;
	Tue,  8 Dec 2026 17:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327F1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VWLhki4s
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DDD421476;
	Tue,  8 Dec 2026 09:58:11 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E50293F871;
	Tue,  8 Dec 2026 09:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752694; bh=MqQ1Uh44/my57zZc+meKNOlLSwnVdqgEwSbchO8TSlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VWLhki4sqzHfEzjUXDtnRVHSU92BtYZEJQTip+RkLGxraj0zObFEwbF5jMS9Fal3G
	 /sLpJ1YCfRb6emKZZMjkZE8jnXdH/Byfeu6Ea/G/7FHT1n6ox4lg/ADmsLHQ5YF0Y4
	 2YRXzPb9zWVvz7uqtygav+3zhcxQnWn5DgWmxsuo=
From: Charvi Mehta <charvi.mehta@arm.com>
To: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Rathinavel Sankaralingam <rath.sankaralingam@arm.com>,
	Shobhit Pandey <shobhit.pandey@arm.com>
Subject: [PATCH v2 03/27] media: mali-vpu: register V4L2 decoder device and add querycap ioctl
Date: Tue,  8 Dec 2026 17:57:16 +0000
Message-ID: <20261208175752.2626037-4-charvi.mehta@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208175752.2626037-1-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Register a V4L2 M2M decoder video device for the Mali VPU.
Add open and release file operations that allocate a per-file session.

Implement VIDIOC_QUERYCAP to report the driver and decoder identity.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
---
 drivers/media/platform/arm/mali-vpu/Kconfig   |  1 +
 drivers/media/platform/arm/mali-vpu/Makefile  |  3 +-
 .../platform/arm/mali-vpu/mali-vpu-device.h   | 15 ++++
 .../platform/arm/mali-vpu/mali-vpu-probe.c    | 59 +++++++++++++-
 .../platform/arm/mali-vpu/mali-vpu-session.h  | 26 +++++++
 .../platform/arm/mali-vpu/mali-vpu-v4l2.c     | 78 +++++++++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-v4l2.h     | 15 ++++
 7 files changed, 195 insertions(+), 2 deletions(-)
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.h

diff --git a/drivers/media/platform/arm/mali-vpu/Kconfig b/drivers/media/platform/arm/mali-vpu/Kconfig
index 86403d7f424f9..d98872f2b7ec0 100644
--- a/drivers/media/platform/arm/mali-vpu/Kconfig
+++ b/drivers/media/platform/arm/mali-vpu/Kconfig
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 config VIDEO_MALI_VPU
 	tristate "ARM Mali VPU driver"
+	depends on V4L_MEM2MEM_DRIVERS
 	depends on VIDEO_DEV
 	depends on !CPU_BIG_ENDIAN
 	help
diff --git a/drivers/media/platform/arm/mali-vpu/Makefile b/drivers/media/platform/arm/mali-vpu/Makefile
index 22acf82e99a88..e56d245691dbc 100644
--- a/drivers/media/platform/arm/mali-vpu/Makefile
+++ b/drivers/media/platform/arm/mali-vpu/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 mali-vpu-objs := mali-vpu-probe.o \
-		mali-vpu-variant-v76.o
+		mali-vpu-variant-v76.o \
+		mali-vpu-v4l2.o
 
 obj-$(CONFIG_VIDEO_MALI_VPU) += mali-vpu.o
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h
index 04160090e64df..d9b0801cbb520 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h
@@ -7,11 +7,22 @@
 #define __MALI_VPU_DEVICE_H__
 
 #include <linux/device.h>
+#include <media/v4l2-device.h>
+
+#define MALI_VPU_DRV_NAME "mali-vpu"
 
 struct clk_bulk_data;
 struct mali_vpu_variant;
 struct reset_control_bulk_data;
 
+/**
+ * enum mali_vpu_session_role - Mali VPU session role
+ * @MALI_VPU_DECODER: Video decoding session
+ */
+enum mali_vpu_session_role {
+	MALI_VPU_DECODER = 0,
+};
+
 /**
  * struct mali_vpu_dev - Mali VPU device
  * @dev: Reference to device structure.
@@ -22,6 +33,8 @@ struct reset_control_bulk_data;
  * @rst_count: Number of reset controls in @rst_list.
  * @irq: IRQ number for VPU.
  * @variant: Structure describing variant-specific features and capabilities.
+ * @v4l2_dev: V4L2 device structure for mali vpu.
+ * @vdev_dec: Video device structure for decoder.
  */
 struct mali_vpu_dev {
 	struct device			*dev;
@@ -33,6 +46,8 @@ struct mali_vpu_dev {
 	int				irq;
 
 	const struct mali_vpu_variant	*variant;
+	struct v4l2_device		v4l2_dev;
+	struct video_device		*vdev_dec;
 };
 
 #endif /* __MALI_VPU_DEVICE_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
index 940011c773c7f..0914bbc677355 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
@@ -14,10 +14,14 @@
 #include <linux/platform_device.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
+#include <linux/string.h>
+#include <media/v4l2-dev.h>
+#include <media/v4l2-device.h>
 
 #include "mali-vpu-device.h"
 #include "mali-vpu-registers.h"
 #include "mali-vpu-variant.h"
+#include "mali-vpu-v4l2.h"
 
 /* VPU register access helpers */
 static u32 mali_vpu_read_reg(struct mali_vpu_dev *vpu_dev, u32 off)
@@ -108,6 +112,44 @@ static int mali_vpu_get_resources(struct mali_vpu_dev *vpu_dev)
 	return mali_vpu_get_resets(vpu_dev);
 }
 
+static int mali_vpu_register_video_device(struct mali_vpu_dev *vpu_dev,
+					  enum mali_vpu_session_role role)
+{
+	struct video_device *vdev;
+	int ret;
+
+	vdev = video_device_alloc();
+	if (!vdev)
+		return -ENOMEM;
+
+	vdev->release		= video_device_release;
+	vdev->fops		= &mali_vpu_fops;
+	vdev->vfl_dir		= VFL_DIR_M2M;
+	vdev->v4l2_dev		= &vpu_dev->v4l2_dev;
+	vdev->device_caps	= V4L2_CAP_VIDEO_M2M_MPLANE | V4L2_CAP_STREAMING;
+
+	if (role == MALI_VPU_DECODER) {
+		strscpy(vdev->name, "mali-vpu-decoder", sizeof(vdev->name));
+		vdev->ioctl_ops		= &mali_vpu_ioctl_ops_dec;
+		vpu_dev->vdev_dec	= vdev;
+	} else {
+		ret = -EINVAL;
+		goto err_vdev_release;
+	}
+
+	video_set_drvdata(vdev, vpu_dev);
+
+	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
+	if (ret)
+		goto err_vdev_release;
+
+	return 0;
+
+err_vdev_release:
+	video_device_release(vdev);
+	return ret;
+}
+
 static int mali_vpu_probe(struct platform_device *pdev)
 {
 	struct mali_vpu_dev *vpu_dev;
@@ -159,10 +201,22 @@ static int mali_vpu_probe(struct platform_device *pdev)
 		goto err_rst_clk;
 	}
 
+	ret = v4l2_device_register(&pdev->dev, &vpu_dev->v4l2_dev);
+	if (ret) {
+		dev_err(vpu_dev->dev, "failed to register V4L2 device\n");
+		goto err_rst_clk;
+	}
+
+	ret = mali_vpu_register_video_device(vpu_dev, MALI_VPU_DECODER);
+	if (ret)
+		goto err_unreg_v4l2;
+
 	platform_set_drvdata(pdev, vpu_dev);
 
 	return 0;
 
+err_unreg_v4l2:
+	v4l2_device_unregister(&vpu_dev->v4l2_dev);
 err_rst_clk:
 	mali_vpu_assert_reset(vpu_dev);
 err_clk:
@@ -175,6 +229,9 @@ static void mali_vpu_remove(struct platform_device *pdev)
 {
 	struct mali_vpu_dev *vpu_dev = platform_get_drvdata(pdev);
 
+	video_unregister_device(vpu_dev->vdev_dec);
+	v4l2_device_unregister(&vpu_dev->v4l2_dev);
+
 	mali_vpu_assert_reset(vpu_dev);
 	clk_bulk_disable_unprepare(vpu_dev->clk_count, vpu_dev->clk_list);
 
@@ -194,7 +251,7 @@ static struct platform_driver mali_vpu_driver = {
 	.probe = mali_vpu_probe,
 	.remove = mali_vpu_remove,
 	.driver = {
-		.name = "mali-vpu",
+		.name = MALI_VPU_DRV_NAME,
 		.of_match_table = mali_vpu_dt_match,
 	},
 };
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
new file mode 100644
index 0000000000000..7166c53236f1a
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#ifndef __MALI_VPU_SESSION_H__
+#define __MALI_VPU_SESSION_H__
+
+#include <media/v4l2-fh.h>
+
+#include "mali-vpu-device.h"
+
+/**
+ * struct mali_vpu_session - holds per session state and resources.
+ * @vpu_dev: Reference to the parent device structure.
+ * @role: Role of this session.
+ * @fh: V4L2 file handle for this session.
+ */
+struct mali_vpu_session {
+	struct mali_vpu_dev		*vpu_dev;
+	enum mali_vpu_session_role	role;
+
+	struct v4l2_fh		fh;
+};
+
+#endif /* __MALI_VPU_SESSION_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
new file mode 100644
index 0000000000000..14be64d977a38
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#include <linux/errno.h>
+#include <linux/module.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <media/v4l2-dev.h>
+#include <media/v4l2-fh.h>
+#include <media/v4l2-ioctl.h>
+
+#include "mali-vpu-session.h"
+#include "mali-vpu-v4l2.h"
+
+static int mali_vpu_open(struct file *filp)
+{
+	struct video_device *vdev	= video_devdata(filp);
+	struct mali_vpu_dev *vpu_dev	= video_drvdata(filp);
+	struct mali_vpu_session *sess;
+	int ret;
+
+	sess = kzalloc_obj(*sess);
+	if (!sess)
+		return -ENOMEM;
+
+	if (vdev == vpu_dev->vdev_dec) {
+		sess->role = MALI_VPU_DECODER;
+	} else {
+		ret = -EINVAL;
+		goto err_free_sess;
+	}
+
+	sess->vpu_dev = vpu_dev;
+
+	v4l2_fh_init(&sess->fh, vdev);
+	v4l2_fh_add(&sess->fh, filp);
+
+	return 0;
+
+err_free_sess:
+	kfree(sess);
+	return ret;
+}
+
+static int mali_vpu_release(struct file *filp)
+{
+	struct mali_vpu_session *sess = container_of(file_to_v4l2_fh(filp),
+						     struct mali_vpu_session, fh);
+
+	v4l2_fh_del(&sess->fh, filp);
+	v4l2_fh_exit(&sess->fh);
+	kfree(sess);
+	return 0;
+}
+
+const struct v4l2_file_operations mali_vpu_fops = {
+	.owner		= THIS_MODULE,
+	.open		= mali_vpu_open,
+	.release	= mali_vpu_release,
+	.unlocked_ioctl = video_ioctl2,
+};
+
+static int mali_vpu_querycap(struct file *filp, void *fh,
+			     struct v4l2_capability *cap)
+{
+	struct video_device *vdev = video_devdata(filp);
+
+	strscpy(cap->driver, MALI_VPU_DRV_NAME, sizeof(cap->driver));
+	strscpy(cap->card, vdev->name, sizeof(cap->card));
+
+	return 0;
+}
+
+const struct v4l2_ioctl_ops mali_vpu_ioctl_ops_dec = {
+	.vidioc_querycap = mali_vpu_querycap,
+};
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.h
new file mode 100644
index 0000000000000..c1f095685673d
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#ifndef __MALI_VPU_V4L2_H__
+#define __MALI_VPU_V4L2_H__
+
+struct v4l2_file_operations;
+struct v4l2_ioctl_ops;
+
+extern const struct v4l2_file_operations mali_vpu_fops;
+extern const struct v4l2_ioctl_ops mali_vpu_ioctl_ops_dec;
+
+#endif /* __MALI_VPU_V4L2_H__ */
-- 
2.43.0


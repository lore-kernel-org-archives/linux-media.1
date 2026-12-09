Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835025;
	b=pMPw+keI8ePHu7zXrwSepFNCRYT1HAWiqv0QP7tkGQ6Iq95W2WbNEtQI/D7zl+Ag/nBC
	 zbQxnSh6mYTOK+9umVxu9lKxJ2+rr5diBBhbBUf2hN6DjNXOh87o7o6QQqpTuEzLwigfp
	 720uV3szQgCSveVWey+QTnrKzBxSYUHfv/67BWvkbv4JTHepJLhlFA60KL3qJLaZnVTC1
	 Or5E7lAMz7UqUU/65hU6Zs2bbNbExZA296p459W0xxamZFwu19cJKAnIpAGqbmnG+d6K3
	 yuB8vAyq6U0cG1/PlEzz8qcVS/FxlZxRqB2wu6Tx+yXv9laImPP+GtsaeRaHQZNcMFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835025;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=GSIKJsg04X9ZKtRK9y/YsqpuTl19LNPHCZv+sEzuZGE=;
	b=rvtQH1SI7qpx80/BHoTUfUR/B3SUuRUL8FFEII2YwKwtKhuvYaxVDsShj8RUCDOI0Kt+
	 JRh+NsYKnVOWhGcsecDVDuGtPt7tXCzcBf0ElSelOIadA1vC3RX3nVXnbrR7eiQPqfxlm
	 mkW8issneZdKZ23UDW5w/EFnt4lQypJpMF3LfEaWByDyg7nxoiyh7e1XJfIvdD4l0E8bA
	 O4IcawDuoeenm3XVywbWV1lOirAHGMWnhgR5sv36S1oTvUZZowDItEE0/V+jfjEyQ+I/b
	 5DIPKyUH5RKN7xC7ts8ybhK8P7+5UZLEBCRztng8WM9TAbszUr5YrZZJwD0oHmJXz0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="Pr0US8s/";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB2C606A696;
	Wed,  9 Dec 2026 16:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB2C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Pr0US8s/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796835023;
	bh=0gFmbhdrsJ0UK0a8sUqHDUQNrurqJA0oJV6v9wrIpH0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Pr0US8s/rR9M0uWsAuPD1gxMhPqIEXgPkFHOeDiSnJ8vLJ5FHKlEvqQ9mEOfPnv4R
	 UwZ/8rl9LWZEhtKQ/TEQGEpQQA3dyd2+x8MEsXswdkcbl1wD3OS6SgU5Jbcpa3rcJU
	 zVjrpFiqm7z1ZVeDPaFp6sDG1I8d2ML1U7vHZmuEYnmGS4Crwbl7QEHV8jsg57Ns9m
	 LFMvQUqR6BwFLOYbKJ3ssyHdk6Xaj8bsurGny/dNg6/hztCV8du272F0Z/+fFIq4Du
	 lpx5xqj2C2CY4S63l9y1jS4T8zQlDMkhAjqmpowlWY5A3Fwc9UaezOplsSIcFQNNAG
	 fBkD/+pJHq33A==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C34D417E0883;
	Wed, 09 Dec 2026 17:50:21 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Wed, 09 Dec 2026 11:50:15 -0500
Subject: [PATCH v7 4/6] media: v4l2-core: Add v4l2-metrics interface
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
Message-Id: <20261209-v4l2-add-fdinfo-v7-4-ae4a290985b7@collabora.com>
References: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
In-Reply-To: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2

Add helpers that let V4L2 drivers report per file handle hardware usage
through fdinfo, using the keys documented in
Documentation/userspace-api/media/drivers/v4l2-usage-metrics.rst.

A struct v4l2_metrics is embedded in struct v4l2_fh and initialized by
v4l2_fh_init(). It defaults to an unknown driver type and no cores, so
struct v4l2_fh only grows by a few bytes for drivers that don't use it.

The V4L2 core prints the metrics for every file handle, so all drivers
report the "v4l2-driver-type" key, "unknown" by default.

Drivers enable metrics when opening a file handle with:
 - v4l2_fh_metrics_init(): sets "v4l2-driver-type" and allocates the
   per-core counters, which are released by v4l2_fh_exit()

and account for each completed job with:
 - v4l2_metrics_update_hw_time(): adds to "v4l2-core-usage-time-<id>"
 - v4l2_metrics_update_hw_cycles(): adds to the optional
   "v4l2-core-usage-cycles-<id>", which is only shown once the counter is
   non-zero

Counters are atomic so they can be updated from interrupt context.

From their show_fdinfo callback, drivers can then call
v4l2_metrics_show_cur_max_freq() to print "v4l2-maxfreq-<id>" and
"v4l2-curfreq-<id>".

DRM lets each driver print the documented clock keys itself. A helper
keeps the format consistent across V4L2 drivers instead.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/Makefile       |   2 +-
 drivers/media/v4l2-core/v4l2-dev.c     |   5 +-
 drivers/media/v4l2-core/v4l2-fh.c      |   3 +
 drivers/media/v4l2-core/v4l2-metrics.c | 115 +++++++++++++++++++++++++++++
 include/media/v4l2-fh.h                |   3 +
 include/media/v4l2-metrics.h           | 128 +++++++++++++++++++++++++++++++++
 6 files changed, 254 insertions(+), 2 deletions(-)

diff --git a/drivers/media/v4l2-core/Makefile b/drivers/media/v4l2-core/Makefile
index 329f0eadce99..4bfd4e19dff8 100644
--- a/drivers/media/v4l2-core/Makefile
+++ b/drivers/media/v4l2-core/Makefile
@@ -9,7 +9,7 @@ ccflags-y += -I$(srctree)/drivers/media/tuners
 tuner-objs	:=	tuner-core.o
 
 videodev-objs	:=	v4l2-dev.o v4l2-ioctl.o v4l2-device.o v4l2-fh.o \
-			v4l2-event.o v4l2-subdev.o v4l2-common.o \
+			v4l2-event.o v4l2-subdev.o v4l2-common.o v4l2-metrics.o \
 			v4l2-ctrls-core.o v4l2-ctrls-api.o \
 			v4l2-ctrls-request.o v4l2-ctrls-defs.o
 
diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core/v4l2-dev.c
index ae7fcc637081..8f077d6ac84d 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -486,6 +486,7 @@ static int v4l2_release(struct inode *inode, struct file *filp)
 static void v4l2_show_fdinfo(struct seq_file *m, struct file *filp)
 {
 	struct video_device *vdev = video_devdata(filp);
+	struct v4l2_fh *fh = file_to_v4l2_fh(filp);
 	struct device *parent;
 
 	/*
@@ -501,7 +502,9 @@ static void v4l2_show_fdinfo(struct seq_file *m, struct file *filp)
 	seq_printf(m, "v4l2-driver:\t%s\n",
 		   parent ? dev_driver_string(parent) : vdev->v4l2_dev->name);
 
-	seq_printf(m, "v4l2-client-id:\t%llu\n", file_to_v4l2_fh(filp)->client_id);
+	seq_printf(m, "v4l2-client-id:\t%llu\n", fh->client_id);
+
+	v4l2_metrics_show(&fh->metrics, m);
 
 	if (vdev->fops->show_fdinfo)
 		vdev->fops->show_fdinfo(m, filp);
diff --git a/drivers/media/v4l2-core/v4l2-fh.c b/drivers/media/v4l2-core/v4l2-fh.c
index 803f45a6a150..cce20c11ef76 100644
--- a/drivers/media/v4l2-core/v4l2-fh.c
+++ b/drivers/media/v4l2-core/v4l2-fh.c
@@ -18,6 +18,7 @@
 #include <media/v4l2-event.h>
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-mc.h>
+#include <media/v4l2-metrics.h>
 
 static atomic64_t v4l2_fh_client_id = ATOMIC64_INIT(0);
 
@@ -42,6 +43,7 @@ void v4l2_fh_init(struct v4l2_fh *fh, struct video_device *vdev)
 	INIT_LIST_HEAD(&fh->subscribed);
 	fh->sequence = -1;
 	mutex_init(&fh->subscribe_lock);
+	v4l2_metrics_init(&fh->metrics);
 }
 EXPORT_SYMBOL_GPL(v4l2_fh_init);
 
@@ -91,6 +93,7 @@ void v4l2_fh_exit(struct v4l2_fh *fh)
 	v4l_disable_media_source(fh->vdev);
 	v4l2_event_unsubscribe_all(fh);
 	mutex_destroy(&fh->subscribe_lock);
+	v4l2_metrics_exit(&fh->metrics);
 	fh->vdev = NULL;
 }
 EXPORT_SYMBOL_GPL(v4l2_fh_exit);
diff --git a/drivers/media/v4l2-core/v4l2-metrics.c b/drivers/media/v4l2-core/v4l2-metrics.c
new file mode 100644
index 000000000000..66dedc50f52c
--- /dev/null
+++ b/drivers/media/v4l2-core/v4l2-metrics.c
@@ -0,0 +1,115 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * v4l2-metrics.c
+ *
+ * V4L2 metrics management.
+ *
+ * Maintain a per-file handle list of metrics about the hardware and handle
+ * exposing it in the fdinfo.
+ *
+ * Copyright (C) 2026 Collabora.
+ *
+ * Contact: Detlev Casanova <detlev.casanova@collabora.com>
+ */
+
+#include <linux/errno.h>
+#include <linux/export.h>
+#include <linux/slab.h>
+#include <linux/types.h>
+#include <linux/seq_file.h>
+#include <media/v4l2-fh.h>
+#include <media/v4l2-metrics.h>
+
+static const char * const driver_type_name[] = {
+	[V4L2_DRIVER_TYPE_UNKNOWN] = "unknown",
+	[V4L2_DRIVER_TYPE_STATELESS_ENCODER] = "stateless-encoder",
+	[V4L2_DRIVER_TYPE_STATELESS_DECODER] = "stateless-decoder",
+};
+
+void v4l2_metrics_init(struct v4l2_metrics *metrics)
+{
+	metrics->driver_type = V4L2_DRIVER_TYPE_UNKNOWN;
+	metrics->num_cores = 0;
+	metrics->cores = NULL;
+}
+
+void v4l2_metrics_exit(struct v4l2_metrics *metrics)
+{
+	kfree(metrics->cores);
+	metrics->cores = NULL;
+	metrics->num_cores = 0;
+}
+
+int v4l2_fh_metrics_init(struct v4l2_fh *fh, enum v4l2_driver_type type,
+			 unsigned int num_cores)
+{
+	struct v4l2_metrics *metrics = &fh->metrics;
+
+	if (type >= V4L2_DRIVER_TYPE_COUNT)
+		return -EINVAL;
+
+	if (num_cores) {
+		metrics->cores = kzalloc_objs(*metrics->cores, num_cores);
+		if (!metrics->cores)
+			return -ENOMEM;
+	}
+
+	metrics->num_cores = num_cores;
+	metrics->driver_type = type;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(v4l2_fh_metrics_init);
+
+void v4l2_metrics_update_hw_time(struct v4l2_metrics *metrics, u64 time_ns, unsigned int core_id)
+{
+	struct v4l2_metrics_core *core;
+
+	if (core_id >= metrics->num_cores)
+		return;
+
+	core = &metrics->cores[core_id];
+
+	atomic64_add(time_ns, &core->hw_usage_time);
+}
+EXPORT_SYMBOL_GPL(v4l2_metrics_update_hw_time);
+
+void v4l2_metrics_update_hw_cycles(struct v4l2_metrics *metrics, u64 cycles, unsigned int core_id)
+{
+	struct v4l2_metrics_core *core;
+
+	if (core_id >= metrics->num_cores)
+		return;
+
+	core = &metrics->cores[core_id];
+
+	atomic64_add(cycles, &core->hw_usage_cycles);
+}
+EXPORT_SYMBOL_GPL(v4l2_metrics_update_hw_cycles);
+
+void v4l2_metrics_show(struct v4l2_metrics *metrics, struct seq_file *m)
+{
+	unsigned int core_id;
+
+	seq_printf(m, "v4l2-driver-type:\t%s\n", driver_type_name[metrics->driver_type]);
+
+	for (core_id = 0; core_id < metrics->num_cores; core_id++) {
+		struct v4l2_metrics_core *core = &metrics->cores[core_id];
+		u64 cycles = atomic64_read(&core->hw_usage_cycles);
+
+		seq_printf(m, "v4l2-core-usage-time-%u:\t%llu ns\n", core_id,
+			   (u64)atomic64_read(&core->hw_usage_time));
+
+		if (cycles)
+			seq_printf(m, "v4l2-core-usage-cycles-%u:\t%llu\n",
+				   core_id, cycles);
+	}
+}
+
+void v4l2_metrics_show_cur_max_freq(struct seq_file *m, unsigned long cur_freq,
+				    unsigned long max_freq, unsigned int core_id)
+{
+	seq_printf(m, "v4l2-maxfreq-%u:\t%lu Hz\n", core_id, max_freq);
+	seq_printf(m, "v4l2-curfreq-%u:\t%lu Hz\n", core_id, cur_freq);
+}
+EXPORT_SYMBOL_GPL(v4l2_metrics_show_cur_max_freq);
diff --git a/include/media/v4l2-fh.h b/include/media/v4l2-fh.h
index c4220582d620..43ac9614421f 100644
--- a/include/media/v4l2-fh.h
+++ b/include/media/v4l2-fh.h
@@ -17,6 +17,7 @@
 #include <linux/kconfig.h>
 #include <linux/list.h>
 #include <linux/videodev2.h>
+#include <media/v4l2-metrics.h>
 
 struct video_device;
 struct v4l2_ctrl_handler;
@@ -29,6 +30,7 @@ struct v4l2_ctrl_handler;
  * @ctrl_handler: pointer to &struct v4l2_ctrl_handler
  * @client_id: globally unique identifier of this file handle, used to
  *	       distinguish duplicated and shared file descriptors
+ * @metrics: metrics information for this handle
  * @prio: priority of the file handler, as defined by &enum v4l2_priority
  *
  * @wait: event' s wait queue
@@ -46,6 +48,7 @@ struct v4l2_fh {
 	struct video_device	*vdev;
 	struct v4l2_ctrl_handler *ctrl_handler;
 	u64			client_id;
+	struct v4l2_metrics	metrics;
 	enum v4l2_priority	prio;
 
 	/* Events */
diff --git a/include/media/v4l2-metrics.h b/include/media/v4l2-metrics.h
new file mode 100644
index 000000000000..ec363ef11bb8
--- /dev/null
+++ b/include/media/v4l2-metrics.h
@@ -0,0 +1,128 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * v4l2-metrics.h
+ *
+ * V4L2 metrics management.
+ *
+ * Maintain a per-file handle list of statistics about the hardware and handle
+ * exposing it in the fdinfo.
+ *
+ * Copyright (C) 2026 Collabora.
+ *
+ * Contact: Detlev Casanova <detlev.casanova@collabora.com>
+ */
+#ifndef V4L2_METRICS_H
+#define V4L2_METRICS_H
+
+#include <linux/atomic.h>
+#include <linux/types.h>
+
+struct seq_file;
+struct v4l2_fh;
+
+enum v4l2_driver_type {
+	V4L2_DRIVER_TYPE_UNKNOWN = 0,
+	V4L2_DRIVER_TYPE_STATELESS_ENCODER,
+	V4L2_DRIVER_TYPE_STATELESS_DECODER,
+
+	V4L2_DRIVER_TYPE_COUNT,
+};
+
+struct v4l2_metrics_core {
+	atomic64_t hw_usage_time;
+	atomic64_t hw_usage_cycles;
+};
+
+/**
+ * struct v4l2_metrics - Per file handle usage metrics
+ *
+ * @driver_type: type of the device, as &enum v4l2_driver_type
+ * @num_cores: number of entries in @cores
+ * @cores: per-core counters, or NULL if no per-core metrics are reported
+ */
+struct v4l2_metrics {
+	enum v4l2_driver_type driver_type;
+	unsigned int num_cores;
+	struct v4l2_metrics_core *cores;
+};
+
+/* Used internally by the V4L2 core. */
+void v4l2_metrics_init(struct v4l2_metrics *metrics);
+void v4l2_metrics_exit(struct v4l2_metrics *metrics);
+
+/**
+ * v4l2_fh_metrics_init - Enable driver provided metrics for a file handle
+ *
+ * @fh: pointer to &struct v4l2_fh
+ * @type: type of the device, as &enum v4l2_driver_type
+ * @num_cores: number of hardware cores to report per-core metrics for
+ *
+ * Sets the value reported by the v4l2-driver-type key and allocates the
+ * per-core counters. Without this call, the file handle reports
+ * %V4L2_DRIVER_TYPE_UNKNOWN and no per-core metrics.
+ *
+ * Must be called at most once, after v4l2_fh_init() and before any usage is
+ * recorded, typically from the open handler of the driver. The per-core
+ * counters are released by v4l2_fh_exit().
+ *
+ * Return: 0 on success, -EINVAL if @type is invalid, or -ENOMEM if the
+ * per-core counters cannot be allocated.
+ */
+int v4l2_fh_metrics_init(struct v4l2_fh *fh, enum v4l2_driver_type type,
+			 unsigned int num_cores);
+
+/**
+ * v4l2_metrics_update_hw_time - Account hardware usage time to a core
+ *
+ * @metrics: pointer to &struct v4l2_metrics
+ * @time_ns: time in nanoseconds the core spent processing work
+ * @core_id: index of the core that processed the work
+ *
+ * Adds @time_ns to the usage time of core @core_id. The update is ignored if
+ * @core_id is not lower than the number of cores. Safe to call from any
+ * context, including interrupt context.
+ */
+void v4l2_metrics_update_hw_time(struct v4l2_metrics *metrics, u64 time_ns, unsigned int core_id);
+
+/**
+ * v4l2_metrics_update_hw_cycles - Account hardware clock cycles to a core
+ *
+ * @metrics: pointer to &struct v4l2_metrics
+ * @cycles: number of clock cycles the core spent processing work
+ * @core_id: index of the core that processed the work
+ *
+ * Adds @cycles to the usage cycles of core @core_id. The update is ignored if
+ * @core_id is not lower than the number of cores. Safe to call from any
+ * context, including interrupt context.
+ *
+ * The cycles key is only reported in fdinfo once the counter is non-zero.
+ */
+void v4l2_metrics_update_hw_cycles(struct v4l2_metrics *metrics, u64 cycles, unsigned int core_id);
+
+/**
+ * v4l2_metrics_show - Print the metrics in the fdinfo file
+ *
+ * @metrics: pointer to &struct v4l2_metrics
+ * @m: pointer to the fdinfo &struct seq_file
+ *
+ * Prints the v4l2-driver-type key and the per-core usage keys. Called by the
+ * V4L2 core for every file handle, before the
+ * &v4l2_file_operations.show_fdinfo callback of the driver.
+ */
+void v4l2_metrics_show(struct v4l2_metrics *metrics, struct seq_file *m);
+
+/**
+ * v4l2_metrics_show_cur_max_freq - Print the clock frequencies of a core
+ *
+ * @m: pointer to the fdinfo &struct seq_file
+ * @cur_freq: current frequency of the core main clock, in Hz
+ * @max_freq: maximum frequency of the core main clock, in Hz
+ * @core_id: index of the core
+ *
+ * Prints the v4l2-maxfreq-<core_id> and v4l2-curfreq-<core_id> keys. Meant to
+ * be called from the &v4l2_file_operations.show_fdinfo callback of the driver.
+ */
+void v4l2_metrics_show_cur_max_freq(struct seq_file *m, unsigned long cur_freq,
+				    unsigned long max_freq, unsigned int core_id);
+
+#endif /* V4L2_METRICS_H */

-- 
2.56.1


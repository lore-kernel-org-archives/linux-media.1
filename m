Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657885;
	b=xvmd766l1ok/2l3CvqyJKZQ8APrYnpTWnaPvkxlDjBazK7GI0Ubur4skEzGkFpTuITWq
	 upMx4l5+q9uWTS8N+9jsc025kz+pfcEoj5N9YEZ+G+4rVWH+v/WnTpZmAMUA9JsPqP1y3
	 ZBmRVy2xGAlAVTuOvAx1qswZOxwFSFDgdeR+b1U0czHP3vK4469xzU7wZBGThxlZ+ao/s
	 0M/Hb8AVn4zLfyWKswAs23Wj1eCkB/ZdzltLDYt0j4D8YbN0a+MyjtN7lIA0TzmDRw+Hj
	 D1PSQJqHjDQBYRL24/fAIjmV8VQ17T9qOrSM/QYbT5tlEljsGQcQoq9xy6dV6nYC06A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657885;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=oURBUerP/dLrXP1c1MLeZFYDuttZvYLNm7hjkwE+rbA=;
	b=zamZEY2Ualm0yPgtk+GxHsY8dU8fPaMRtWtrW6vaPOfV/6ePgvWLbMrFjI+sjKdFDOI1
	 fN6Zp2fzPZRvTvtcxXy/OkeYJxc0bn72i1R+1qZBz9kj/LgH20GRlOe36DXMgQqV6tLbp
	 aKxicy0PTVPfhaL0yPn97pW0UMdTbpqxAewhAhkGcTpSTCfFGjCBgIlHrOap6s7pBb4c4
	 gPwuwDjhfRUNIlAoBFKRS1vMD0aYNNYxFZgAM3wPOJlNCssVYuyaNOy9fG5wbO+fRS+qa
	 zgmjdVitatIxTLi0yVt6iGR+xj3BIJdpupCqKO4sLiSY5mTfG0JPv7QFQOnK4NpEl7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cW61woCj;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E92606A33D;
	Mon,  7 Dec 2026 15:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E92606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cW61woCj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796657883;
	bh=nOydMdOVR/H2ouus9fbcl0l4HZECZCz2mi0TkpM0AbE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=cW61woCj/9QHTWf4fhnvbe6cWNXfBEdTYQaxEjCw7LAjbpXPEvl7F7tWrX9HG3VGb
	 MgaxXJQvqWUOap4lHcfj+vZxqsYkkOHIIPbddGYHlELyAmqF9KyCdojaJ79NRhiDDp
	 P6n/QCY/4NpFow8fSIaDF+3cZahrHRloheQD7SiSTzCKGTOsfic2X1ae/IeHszdAma
	 z0IA7wQMy2rHrFLbpASe/hjwq6lOUosXNgv5vx2L7pRcprQ7jds+xJt0jLBA2aOnvJ
	 vACPv6QSyc8PaunttTvrfhiYcHR7hIMBgvFCh8UG1fzEDn+SKje5sSJZCfJJDZXkEj
	 7vqnQD5dqg93Q==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6F13E17E03CC;
	Mon, 07 Dec 2026 16:38:01 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Mon, 07 Dec 2026 10:37:50 -0500
Subject: [PATCH v5 4/6] media: v4l2-core: Add v4l2-metrics interface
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
Message-Id: <20261207-v4l2-add-fdinfo-v5-4-635dab3d0e5b@collabora.com>
References: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
In-Reply-To: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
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

A struct v4l2_metrics is embedded in struct v4l2_fh and is initialized
and released by v4l2_fh_init() and v4l2_fh_exit(), so drivers don't
manage its lifetime. It defaults to a single core and an unknown driver
type. v4l2_show_fdinfo() also prints the mandatory "v4l2-driver" key for
all registered devices.

Drivers describe their context with:
 - v4l2_metrics_set_driver_type(): sets "v4l2-driver-type"
 - v4l2_metrics_set_core_count(): number of hardware cores to report

and account for each completed job with:
 - v4l2_metrics_update_hw_time(): adds to "v4l2-core-usage-time-<id>"
 - v4l2_metrics_update_hw_cycles(): adds to the optional
   "v4l2-core-usage-cycles-<id>", which is only shown once the driver
   has reported cycles

Counters are atomic so they can be updated from interrupt context.

From their show_fdinfo callback, drivers then call:
 - v4l2_metrics_show(): prints the driver type and per-core counters
 - v4l2_metrics_show_max_cur_freq(): prints "v4l2-maxfreq-<id>" and
   "v4l2-curfreq-<id>"

The frequency helper takes plain values instead of storing a clock
reference in struct v4l2_metrics because:
 - clocks are a device property, not per file handle state
 - it keeps clock handling out of v4l2-core
 - drivers manage clocks differently (single clock, clk_bulk, devfreq,
   ...), which a generic setter could not cover

DRM lets each driver print the documented clock keys itself. A helper
keeps the format consistent across V4L2 drivers instead.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/Makefile       |   2 +-
 drivers/media/v4l2-core/v4l2-dev.c     |   1 +
 drivers/media/v4l2-core/v4l2-fh.c      |   3 +
 drivers/media/v4l2-core/v4l2-metrics.c | 119 +++++++++++++++++++++++++++++++++
 include/media/v4l2-fh.h                |   3 +
 include/media/v4l2-metrics.h           |  55 +++++++++++++++
 6 files changed, 182 insertions(+), 1 deletion(-)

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
index 31b6b49964a7..c45587098586 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -490,6 +490,7 @@ static void v4l2_show_fdinfo(struct seq_file *m, struct file *filp)
 	if (!video_is_registered(vdev))
 		return;
 
+	seq_printf(m, "v4l2-driver:\t%s\n", vdev->v4l2_dev->name);
 	seq_printf(m, "v4l2-client-id:\t%llu\n", file_to_v4l2_fh(filp)->client_id);
 
 	if (vdev->fops->show_fdinfo)
diff --git a/drivers/media/v4l2-core/v4l2-fh.c b/drivers/media/v4l2-core/v4l2-fh.c
index 803f45a6a150..aa81a4db3bb7 100644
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
 
@@ -92,6 +94,7 @@ void v4l2_fh_exit(struct v4l2_fh *fh)
 	v4l2_event_unsubscribe_all(fh);
 	mutex_destroy(&fh->subscribe_lock);
 	fh->vdev = NULL;
+	v4l2_metrics_exit(&fh->metrics);
 }
 EXPORT_SYMBOL_GPL(v4l2_fh_exit);
 
diff --git a/drivers/media/v4l2-core/v4l2-metrics.c b/drivers/media/v4l2-core/v4l2-metrics.c
new file mode 100644
index 000000000000..eafdb1b312dd
--- /dev/null
+++ b/drivers/media/v4l2-core/v4l2-metrics.c
@@ -0,0 +1,119 @@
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
+#include <linux/types.h>
+#include <linux/seq_file.h>
+#include <linux/slab.h>
+#include <linux/clk.h>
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
+	metrics->cores = NULL;
+	metrics->num_cores = 0;
+	v4l2_metrics_set_core_count(metrics, 1);
+}
+
+void v4l2_metrics_exit(struct v4l2_metrics *metrics)
+{
+	kfree(metrics->cores);
+	metrics->cores = NULL;
+}
+
+void v4l2_metrics_set_core_count(struct v4l2_metrics *metrics, unsigned int num_cores)
+{
+	if (num_cores == metrics->num_cores)
+		return;
+
+	kfree(metrics->cores);
+
+	metrics->cores = kzalloc_objs(*metrics->cores, num_cores);
+	if (!metrics->cores) {
+		metrics->num_cores = 0;
+		return;
+	}
+
+	metrics->num_cores = num_cores;
+}
+EXPORT_SYMBOL_GPL(v4l2_metrics_set_core_count);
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
+	core->has_hw_usage_cycles = true;
+}
+EXPORT_SYMBOL_GPL(v4l2_metrics_update_hw_cycles);
+
+void v4l2_metrics_set_driver_type(struct v4l2_metrics *metrics, enum v4l2_driver_type type)
+{
+	if (type >= V4L2_DRIVER_TYPE_COUNT)
+		return;
+
+	metrics->driver_type = type;
+}
+EXPORT_SYMBOL_GPL(v4l2_metrics_set_driver_type);
+
+void v4l2_metrics_show(struct v4l2_metrics *metrics, struct seq_file *m)
+{
+	unsigned int core_id;
+
+	seq_printf(m, "v4l2-driver-type:\t%s\n", driver_type_name[metrics->driver_type]);
+
+	for (core_id = 0; core_id < metrics->num_cores; core_id++) {
+		struct v4l2_metrics_core *core = &metrics->cores[core_id];
+
+		seq_printf(m, "v4l2-core-usage-time-%u:\t%llu ns\n", core_id,
+			   (u64)atomic64_read(&core->hw_usage_time));
+
+		if (core->has_hw_usage_cycles)
+			seq_printf(m, "v4l2-core-usage-cycles-%u:\t%llu\n",
+				   core_id, (u64)atomic64_read(&core->hw_usage_cycles));
+	}
+}
+EXPORT_SYMBOL_GPL(v4l2_metrics_show);
+
+void v4l2_metrics_show_max_cur_freq(struct seq_file *m, unsigned long cur_freq,
+				    unsigned long max_freq, unsigned int core_id)
+{
+	seq_printf(m, "v4l2-maxfreq-%u:\t%lu Hz\n", core_id, max_freq);
+	seq_printf(m, "v4l2-curfreq-%u:\t%lu Hz\n", core_id, cur_freq);
+}
+EXPORT_SYMBOL_GPL(v4l2_metrics_show_max_cur_freq);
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
index 000000000000..c4734d90a585
--- /dev/null
+++ b/include/media/v4l2-metrics.h
@@ -0,0 +1,55 @@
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
+struct clk;
+struct seq_file;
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
+	bool has_hw_usage_cycles;
+};
+
+struct v4l2_metrics {
+	enum v4l2_driver_type driver_type;
+	struct v4l2_metrics_core *cores;
+	unsigned int num_cores;
+};
+
+void v4l2_metrics_init(struct v4l2_metrics *metrics);
+void v4l2_metrics_exit(struct v4l2_metrics *metrics);
+
+void v4l2_metrics_set_core_count(struct v4l2_metrics *metrics, unsigned int num_cores);
+void v4l2_metrics_update_hw_time(struct v4l2_metrics *metrics, u64 time_ns, unsigned int core_id);
+void v4l2_metrics_update_hw_cycles(struct v4l2_metrics *metrics, u64 cycles, unsigned int core_id);
+void v4l2_metrics_set_driver_type(struct v4l2_metrics *metrics, enum v4l2_driver_type type);
+
+void v4l2_metrics_show(struct v4l2_metrics *metrics, struct seq_file *m);
+void v4l2_metrics_show_max_cur_freq(struct seq_file *m, unsigned long cur_freq,
+				    unsigned long max_freq, unsigned int core_id);
+
+#endif /* V4L2_METRICS_H */

-- 
2.56.1


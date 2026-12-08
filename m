Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763357;
	b=3ZY/qGFx6mpOWcfLG93Oe1IShF4ctdLPjzd8XBcJZYdgXHGYYJy4a6GfAvrdheu0foVW
	 be8c6MK6afhS84XU3CRDqZLGE04O064Z1atkgIrRiYDlRtL8bR+GrIyl8jtf57HOQ/1cq
	 A0Xzc8oFbgteWfKkdwToJ0Zj/nXuxQb15O2Wkox9Z5DuC9cHKYAFwVLMtsnT7Q54RTlI9
	 NkWUJ93KzCUU+QXJ3VI21iy6nAqCbiTK9sfp/3Cvguq20r+kOpiysklGrGZohm7MShTZR
	 8I05UnZcjcqDldCzc9i2h+PtuQ+MQrZvNZDyLPSSTc7M5cDyUMnqNyyqJIo6YxdaEag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763357;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=8Toa/rt54gwoElThm4Koop/JGVhU2V981H4wxsn007A=;
	b=HRqBNO5M9V74wcLnWC6UVOI9dfjWXjtu48ZKdVQNNYZXsbFmWqTC/6Lh1Ybp3/moYcOf
	 FbbB9uMXMRcgRyq2yAKILJPtW/EP6J7EI3HE/nDtgUZiUmTjJEydQp7SYmarK8nwIUS/3
	 /HmzZbulfz60impYEFJEnNzIOxRtNxQClLCmeWfkyyLo2CF5ooGatvSdrwo4I8Jr8ls65
	 V/Pp/ifUmjSLDPqtr5YX7M6QnJKc0MY/ZDK4wBsXseo8oo3qH3cXlDmlw5kAemZn3m5du
	 KWON/s90A8yPQ4hxI0MR+1DCdGkQcJhwo/V+wBrxllZZ88LGqI4nlWCNUuQIbgHJ9FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lwzj5IWR;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41FE60A261E;
	Tue,  8 Dec 2026 20:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41FE60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lwzj5IWR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796763355;
	bh=ewnBBPDQ9y5KJL/GmCI2isNEMfg1FsWZP9kkUt3q6T8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=lwzj5IWR33fySO8DP2ksuXH43lXmZXD7K6dT5gUXjgNiT52YZaTGMX6bMslTAxkw7
	 T3n0xtyhcS/P7QSf0GlbayWH8T6cikOCPD1Aw4qnbqIWJBgT5SdJVbRJgUO3Clvo4g
	 V/1m4okY6o9LMW0ZgububHhrrrwCjg+XxsviYB5E1uq2muv/fuxIQA8PrUk+FUP747
	 +HXWRHrOTWPJ4TyiZ0rl2yEoxbAMVLW294YVqpicuVxuvTE3WPPVuef6scxlkNZC7Q
	 UHebWKRa5JWXMl7YtXkoxuApGBNEy/6tTnuEj24P2Pdk49KDFY8XsxGvVEwGpSH0bm
	 j5TDBZz76gtmg==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BB13A17E12B9;
	Tue, 08 Dec 2026 21:55:53 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 15:55:33 -0500
Subject: [PATCH v6 4/6] media: v4l2-core: Add v4l2-metrics interface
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
Message-Id: <20261208-v4l2-add-fdinfo-v6-4-f73e7cd756ba@collabora.com>
References: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
In-Reply-To: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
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
and released by v4l2_fh_init() so drivers don't manage its lifetime.
It defaults to a single core and an unknown driver type.

A limit of 32 cores is fixed so that there is no allocations needed at
initialization time.
It also ensures that missing v4l2_fh_exit() calls don't leak memory.

Drivers describe their context with:
 - v4l2_metrics_set_driver_type(): sets "v4l2-driver-type"
 - v4l2_metrics_set_core_count(): number of hardware cores to report

and account for each completed job with:
 - v4l2_metrics_update_hw_time(): adds to "v4l2-core-usage-time-<id>"
 - v4l2_metrics_update_hw_cycles(): adds to the optional
   "v4l2-core-usage-cycles-<id>", which is only shown once the counter is
   non-zero

Counters are atomic so they can be updated from interrupt context.

From their show_fdinfo callback, drivers then call:
 - v4l2_metrics_show(): prints the driver type and per-core counters
 - v4l2_metrics_show_cur_max_freq(): prints "v4l2-maxfreq-<id>" and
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
 drivers/media/v4l2-core/v4l2-fh.c      |   2 +
 drivers/media/v4l2-core/v4l2-metrics.c | 111 +++++++++++++++++++++++++++++
 include/media/v4l2-fh.h                |   3 +
 include/media/v4l2-metrics.h           | 125 +++++++++++++++++++++++++++++++++
 5 files changed, 242 insertions(+), 1 deletion(-)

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
 
diff --git a/drivers/media/v4l2-core/v4l2-fh.c b/drivers/media/v4l2-core/v4l2-fh.c
index 803f45a6a150..6a43b074a08c 100644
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
 
diff --git a/drivers/media/v4l2-core/v4l2-metrics.c b/drivers/media/v4l2-core/v4l2-metrics.c
new file mode 100644
index 000000000000..629a21c0a9de
--- /dev/null
+++ b/drivers/media/v4l2-core/v4l2-metrics.c
@@ -0,0 +1,111 @@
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
+#include <linux/string.h>
+#include <linux/types.h>
+#include <linux/seq_file.h>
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
+	memset(metrics, 0, sizeof(*metrics));
+	metrics->driver_type = V4L2_DRIVER_TYPE_UNKNOWN;
+	metrics->num_cores = 1;
+}
+
+int v4l2_metrics_set_core_count(struct v4l2_metrics *metrics, unsigned int num_cores)
+{
+	if (num_cores > V4L2_METRICS_MAX_CORES)
+		return -EINVAL;
+
+	if (num_cores == metrics->num_cores)
+		return 0;
+
+	memset(metrics->cores, 0, sizeof(metrics->cores));
+	metrics->num_cores = num_cores;
+
+	return 0;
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
+EXPORT_SYMBOL_GPL(v4l2_metrics_show);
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
index 000000000000..b31bf18a924a
--- /dev/null
+++ b/include/media/v4l2-metrics.h
@@ -0,0 +1,125 @@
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
+
+enum v4l2_driver_type {
+	V4L2_DRIVER_TYPE_UNKNOWN = 0,
+	V4L2_DRIVER_TYPE_STATELESS_ENCODER,
+	V4L2_DRIVER_TYPE_STATELESS_DECODER,
+
+	V4L2_DRIVER_TYPE_COUNT,
+};
+
+#define V4L2_METRICS_MAX_CORES	32
+
+struct v4l2_metrics_core {
+	atomic64_t hw_usage_time;
+	atomic64_t hw_usage_cycles;
+};
+
+struct v4l2_metrics {
+	enum v4l2_driver_type driver_type;
+	struct v4l2_metrics_core cores[V4L2_METRICS_MAX_CORES];
+	unsigned int num_cores;
+};
+
+void v4l2_metrics_init(struct v4l2_metrics *metrics);
+
+/**
+ * v4l2_metrics_set_core_count - Set the number of hardware cores
+ *
+ * @metrics: pointer to &struct v4l2_metrics
+ * @num_cores: number of hardware cores to report metrics for
+ *
+ * Sets the number of cores for which per-core metrics are reported. The
+ * default is a single core. When the number of cores changes, all per-core
+ * counters are reset, so this should be called when opening the file handle,
+ * before any usage is recorded.
+ *
+ * Return: 0 on success, or -EINVAL if @num_cores is greater than
+ * %V4L2_METRICS_MAX_CORES.
+ */
+int v4l2_metrics_set_core_count(struct v4l2_metrics *metrics, unsigned int num_cores);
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
+ * v4l2_metrics_set_driver_type - Set the type of the V4L2 device
+ *
+ * @metrics: pointer to &struct v4l2_metrics
+ * @type: type of the device, as &enum v4l2_driver_type
+ *
+ * Sets the value reported by the v4l2-driver-type key. The default is
+ * %V4L2_DRIVER_TYPE_UNKNOWN. Invalid values are ignored.
+ */
+void v4l2_metrics_set_driver_type(struct v4l2_metrics *metrics, enum v4l2_driver_type type);
+
+/**
+ * v4l2_metrics_show - Print the metrics in the fdinfo file
+ *
+ * @metrics: pointer to &struct v4l2_metrics
+ * @m: pointer to the fdinfo &struct seq_file
+ *
+ * Prints the v4l2-driver-type key and the per-core usage keys. Meant to be
+ * called from the &v4l2_file_operations.show_fdinfo callback of the driver.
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


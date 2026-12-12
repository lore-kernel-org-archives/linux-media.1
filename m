Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091264;
	b=lNJOTkNYlFNbCFI93RpV0UYlE+gDEc7gJJRoS9vzmUMYBG6o3ZzjWi3UMR2kstUD3ULH
	 WdNV/fxV0qRT1XGygohly2tQ15+IFGcXrnySJqUlFdgoS7MaAxn3JYGuLtNqBzeFEbnF/
	 O/HbzrvyZJUYn07am4KN39EKk+NcPCJlP3aJidSfvLd11Uq/RjebcbaBxsG0BkDTMVgPs
	 I5X+DXVYsnU+63d91dUFTWEmXLnzAtfuJCEgadCUk/kyIsri8LiqP9oS++l5fdJbLVm8S
	 qQjUefAdOWnyeSqUhVWG+R9kPf5SWuWJcqACYki25C0n6IXf70OnznT47zhtRfExK1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091264;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O36vqebDt66VoGkEm0DCaAFnt6FfOCtnCxSHZGgD86Y=;
	b=3tmwa/8ds1VlfH4Om44snih3seFEuRZj992ld2XC+jab3cXTcdczy4fLm5lTAdzj1jEF
	 NY8SWA9ahBNR5IEiopGmf5uK1RSZ59GMLnZfpFw5ssF7doVN3xDIGUDrGywuOR7ow1vSP
	 VH4lyuLL3fuSeMa76IYzu1ZDlGWtMw8hLBqvQTEtlcmS/gWUsPiFFoYFxAWcKhAHRIaPz
	 IOR3PBT+B5OMxPetgitx4ffbna1KAOv/woyC5jdFzJ4POSG/x6w1Y9tej6YipRoj2OZ9D
	 Az7QOGoYOsQtEHXiH2Fr+Z0a7hn2U5Y0opGD0M+jTzIOjH9ESjwVSsF96PoEQyVqfIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4376606A33F;
	Sat, 12 Dec 2026 16:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4376606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNvt-000000005Lr-0AeO;
	Sat, 12 Dec 2026 16:00:57 +0000
Date: Sat, 12 Dec 2026 16:00:54 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Bryan O'Donoghue <bod@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Gerald Loacker <gerald.loacker@wolfvision.net>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Cc: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH v2 4/6] media: rockchip: rkcif: restart the MIPI DMA when it
 slips
Message-ID: <8b698f325025d680e5a7ef7016e6d2ec3ed2af12.1797085955.git.daniel@makrotopia.org>
References: <cover.1797085955.git.daniel@makrotopia.org>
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
In-Reply-To: <cover.1797085955.git.daniel@makrotopia.org>

The MIPI DMA ends a frame after the configured number of lines and the
sensor frame start does not reset that count. A line dropped on the
CSI-2 link, which the receiver reports as a frame boundary or sequence
error, therefore leaves every later buffer composed of the tail of one
frame and the head of the next, with the Bayer phase flipped when the
offset is odd. Observed on an RV1126 with an IMX415 after a night of
streaming, reproducible on demand by shortening the D-PHY settle time.

Enable the frame start interrupts and read the line counter there: it
is zero in the vertical blanking while the DMA is in step and holds the
offset otherwise. Disabling and re-enabling the capture only pauses the
counter, so once a second frame confirms the offset the stream is
restarted through the existing stop and start paths, and the runtime
suspend in between resets the block. With other streams keeping the
block powered the restart is skipped and a warning given once; the
restarts are counted in debugfs next to the error counters.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2:
- rebased onto the RK3576 support; the RK3576 has no line counter
  register in the driver, so the check reads zero there
- v1: https://lore.kernel.org/linux-media/4d98fcb8e77fb75dc55944d92635c02634ff165d.1793702189.git.daniel@makrotopia.org/

 .../rockchip/rkcif/rkcif-capture-mipi.c       | 55 ++++++++++++++++
 .../platform/rockchip/rkcif/rkcif-common.h    |  8 +++
 .../platform/rockchip/rkcif/rkcif-stream.c    | 64 +++++++++++++++++++
 .../platform/rockchip/rkcif/rkcif-stream.h    |  2 +
 4 files changed, 129 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index cf21260808715..5fc2708cecb51 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -51,10 +51,17 @@
 #define RKCIF_MIPI_CTRL0_VC_ID(id)    ((id) << 8)
 #define RKCIF_MIPI_CTRL0_CAP_EN	      BIT(0)
 
+#define RKCIF_MIPI_INT_FRAME0_START(id) BIT((id) * 2 + 0)
+#define RKCIF_MIPI_INT_FRAME1_START(id) BIT((id) * 2 + 1)
 #define RKCIF_MIPI_INT_FRAME0_END(id) BIT(8 + (id) * 2 + 0)
 #define RKCIF_MIPI_INT_FRAME1_END(id) BIT(8 + (id) * 2 + 1)
 #define RKCIF_MIPI_INT_ALL_END GENMASK(15, 8)
 
+#define RKCIF_MIPI_LINE_CNT_MASK GENMASK(13, 0)
+
+/* a slipped frame boundary persists, so a second frame confirms it */
+#define RKCIF_MIPI_MISALIGNED_FRAMES 2
+
 #define RK3568_MIPI_INT_DMA_Y_FIFO_OVERFLOW BIT(16)
 #define RK3568_MIPI_INT_DMA_UV_FIFO_OVERFLOW BIT(17)
 #define RK3568_MIPI_INT_CONFIG_FIFO_OVERFLOW BIT(18)
@@ -612,6 +619,8 @@ const struct rkcif_mipi_match_data rkcif_rk3576_vicap_mipi_match_data = {
 		[RKCIF_MIPI_CTRL] = 0x20,
 		[RKCIF_MIPI_INTEN] = 0x74,
 		[RKCIF_MIPI_INTSTAT] = 0x78,
+		[RKCIF_MIPI_LINE_CNT_ID0_1] = RKCIF_REGISTER_NOTSUPPORTED,
+		[RKCIF_MIPI_LINE_CNT_ID2_3] = RKCIF_REGISTER_NOTSUPPORTED,
 	},
 	.regs_id = {
 		[RKCIF_ID0] = {
@@ -953,6 +962,41 @@ static void rkcif_mipi_debugfs_init(struct rkcif_interface *interface)
 		debugfs_create_ulong(match_data->errors[i].name, 0444,
 				     interface->debugfs_dir,
 				     &interface->error_count[i]);
+	debugfs_create_ulong("restarts", 0444, interface->debugfs_dir,
+			     &interface->restarts);
+}
+
+static u32 rkcif_mipi_line_cnt(struct rkcif_stream *stream)
+{
+	unsigned int index = RKCIF_MIPI_LINE_CNT_ID0_1 + stream->id / 2;
+	u32 val = rkcif_mipi_read(stream->interface, index);
+
+	return (val >> (stream->id % 2 * 16)) & RKCIF_MIPI_LINE_CNT_MASK;
+}
+
+/* the DMA frame boundary is a line count that only a block reset resyncs */
+static void rkcif_mipi_check_alignment(struct rkcif_stream *stream)
+{
+	u32 line;
+
+	if (!stream->streaming || stream->stopping || stream->restart_pending ||
+	    stream->realign_disabled)
+		return;
+
+	line = rkcif_mipi_line_cnt(stream);
+	if (!line) {
+		stream->misaligned_frames = 0;
+		return;
+	}
+
+	if (++stream->misaligned_frames < RKCIF_MIPI_MISALIGNED_FRAMES)
+		return;
+
+	stream->misaligned_frames = 0;
+	dev_warn(stream->rkcif->dev,
+		 "%s: frame starts at line %u, restarting the capture\n",
+		 stream->vdev.name, line);
+	rkcif_stream_restart(stream);
 }
 
 static void rkcif_mipi_queue_buffer(struct rkcif_stream *stream,
@@ -998,6 +1042,8 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	else
 		ctrl1 = RKCIF_XY_COORD(width, height);
 
+	int_mask |= RKCIF_MIPI_INT_FRAME0_START(stream->id);
+	int_mask |= RKCIF_MIPI_INT_FRAME1_START(stream->id);
 	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
 	int_mask |= rkcif_mipi_error_mask(interface);
@@ -1039,6 +1085,8 @@ static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
 
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL0, 0);
 
+	int_mask |= RKCIF_MIPI_INT_FRAME0_START(stream->id);
+	int_mask |= RKCIF_MIPI_INT_FRAME1_START(stream->id);
 	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
 
@@ -1086,6 +1134,10 @@ irqreturn_t rkcif_mipi_isr(int irq, void *ctx)
 		for (unsigned int j = 0; j < interface->streams_num; j++) {
 			struct rkcif_stream *stream = &interface->streams[j];
 
+			if (intstat & RKCIF_MIPI_INT_FRAME0_START(stream->id) ||
+			    intstat & RKCIF_MIPI_INT_FRAME1_START(stream->id))
+				rkcif_mipi_check_alignment(stream);
+
 			if (intstat & RKCIF_MIPI_INT_FRAME0_END(stream->id) ||
 			    intstat & RKCIF_MIPI_INT_FRAME1_END(stream->id)) {
 				ret = IRQ_HANDLED;
@@ -1096,6 +1148,9 @@ irqreturn_t rkcif_mipi_isr(int irq, void *ctx)
 					continue;
 				}
 
+				if (stream->restart_pending)
+					continue;
+
 				rkcif_stream_pingpong(stream);
 			}
 		}
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index 91301b3c7050b..d9f1cf044be5e 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -14,6 +14,7 @@
 #include <linux/clk.h>
 #include <linux/mutex.h>
 #include <linux/regmap.h>
+#include <linux/workqueue.h>
 
 #include <media/media-device.h>
 #include <media/media-entity.h>
@@ -158,6 +159,12 @@ struct rkcif_stream {
 	bool stopping;
 	wait_queue_head_t wq_stopped;
 
+	bool streaming;
+	bool restart_pending;
+	bool realign_disabled;
+	unsigned int misaligned_frames;
+	struct work_struct restart_work;
+
 	/* queue of available buffers plus spinlock that protects it */
 	spinlock_t driver_queue_lock;
 	struct list_head driver_queue;
@@ -201,6 +208,7 @@ struct rkcif_interface {
 
 	struct dentry *debugfs_dir;
 	unsigned long error_count[RKCIF_MIPI_ERRORS_MAX];
+	unsigned long restarts;
 
 	/* interrupt enable and status are shared by the streams of a block */
 	spinlock_t irq_reg_lock;
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
index 005a45eaf4972..30b3df3972f6b 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -248,6 +248,60 @@ static void rkcif_stream_queue_buffer(struct vb2_buffer *vb)
 	rkcif_stream_push_buffer(stream, buffer);
 }
 
+static void rkcif_stream_restart_work(struct work_struct *work)
+{
+	struct rkcif_stream *stream =
+		container_of(work, struct rkcif_stream, restart_work);
+	struct rkcif_device *rkcif = stream->rkcif;
+	u64 mask = BIT_ULL(stream->id);
+	int ret;
+
+	mutex_lock(&stream->vlock);
+	if (!stream->streaming || !stream->restart_pending)
+		goto out;
+
+	v4l2_subdev_disable_streams(&stream->interface->sd, RKCIF_IF_PAD_SRC,
+				    mask);
+	stream->stop_streaming(stream);
+
+	/* the runtime suspend resets the block and with it the line counter */
+	pm_runtime_put_sync(rkcif->dev);
+	if (!pm_runtime_suspended(rkcif->dev)) {
+		stream->realign_disabled = true;
+		dev_warn(rkcif->dev,
+			 "%s: cannot reset the block while other streams run\n",
+			 stream->vdev.name);
+	}
+	ret = pm_runtime_resume_and_get(rkcif->dev);
+	if (ret < 0) {
+		pm_runtime_get_noresume(rkcif->dev);
+		dev_err(rkcif->dev, "failed to resume for the restart: %d\n",
+			ret);
+		goto out;
+	}
+
+	stream->frame_phase = 0;
+	stream->queue_buffer(stream, 0);
+	stream->queue_buffer(stream, 1);
+	ret = stream->start_streaming(stream);
+	if (!ret)
+		ret = v4l2_subdev_enable_streams(&stream->interface->sd,
+						 RKCIF_IF_PAD_SRC, mask);
+	if (ret)
+		dev_err(rkcif->dev, "failed to restart the capture: %d\n", ret);
+	stream->interface->restarts++;
+
+out:
+	stream->restart_pending = false;
+	mutex_unlock(&stream->vlock);
+}
+
+void rkcif_stream_restart(struct rkcif_stream *stream)
+{
+	stream->restart_pending = true;
+	schedule_work(&stream->restart_work);
+}
+
 static int rkcif_stream_start_streaming(struct vb2_queue *queue,
 					unsigned int count)
 {
@@ -258,6 +312,9 @@ static int rkcif_stream_start_streaming(struct vb2_queue *queue,
 
 	stream->frame_idx = 0;
 	stream->frame_phase = 0;
+	stream->misaligned_frames = 0;
+	stream->realign_disabled = false;
+	stream->restart_pending = false;
 
 	ret = video_device_pipeline_start(&stream->vdev, &stream->pipeline);
 	if (ret) {
@@ -287,6 +344,8 @@ static int rkcif_stream_start_streaming(struct vb2_queue *queue,
 	if (ret < 0)
 		goto err_stop_stream;
 
+	stream->streaming = true;
+
 	return 0;
 
 err_stop_stream:
@@ -308,6 +367,9 @@ static void rkcif_stream_stop_streaming(struct vb2_queue *queue)
 	u64 mask;
 	int ret;
 
+	stream->streaming = false;
+	stream->restart_pending = false;
+
 	stream->stopping = true;
 	ret = wait_event_timeout(stream->wq_stopped, !stream->stopping,
 				 msecs_to_jiffies(1000));
@@ -550,6 +612,7 @@ int rkcif_stream_register(struct rkcif_device *rkcif,
 	spin_lock_init(&stream->driver_queue_lock);
 
 	init_waitqueue_head(&stream->wq_stopped);
+	INIT_WORK(&stream->restart_work, rkcif_stream_restart_work);
 
 	mutex_init(&stream->vlock);
 
@@ -621,6 +684,7 @@ int rkcif_stream_register(struct rkcif_device *rkcif,
 
 void rkcif_stream_unregister(struct rkcif_stream *stream)
 {
+	cancel_work_sync(&stream->restart_work);
 	video_unregister_device(&stream->vdev);
 	media_entity_cleanup(&stream->vdev.entity);
 }
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.h b/drivers/media/platform/rockchip/rkcif/rkcif-stream.h
index 590faf5d1a87a..61347179818f2 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.h
@@ -20,6 +20,8 @@
 
 void rkcif_stream_pingpong(struct rkcif_stream *stream);
 
+void rkcif_stream_restart(struct rkcif_stream *stream);
+
 int rkcif_stream_register(struct rkcif_device *rkcif,
 			  struct rkcif_stream *stream);
 
-- 
2.56.1

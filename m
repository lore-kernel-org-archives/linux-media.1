Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501251;
	b=G/Gsqg6RGxKYPVp/LDD9IheWQOH0Fdd2p/v2QNAaNeE4f4ndUFR9I69Jf0sVfwmCyQ6q
	 uHf3Eihj8VHleF5Ree3zMb41AiffDcTO+ulS89gE9PRkfVPW7N7dRjfz8JPYBPHlfeJlS
	 OSb0HbNmrtPW+GHOSPSedMuqOTlmSdy1Y/P0exijrrKibo0+yjy7rzuQlIEHmQf1p/e1+
	 zuzZjTzGCjPQWSSwH23p5yRK/BEyo7Fd826DUGPyc+xcG7QWhO483wwbnLLT8cFcRdwY3
	 8vLVZie6YTFg6EGc/iKFGd0PHSnReskzUIxfy8Yzq6XzaqhVXk9r1EoXxUIF1St2aOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501251;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EziiJl5vAdhVg2uaLOKHmAvhiykMQsZvBSeR7iiSHRA=;
	b=15cVcZi8IdgljbqFGG+7Z4ozAaxaIGxM8QQrf3uETKEcBtqOCzYktGPPPBTzcIVoBKAo
	 oKiV+PP9m2y0Xy4V3jPWFf2rEWPWqF3WGjvOt1bHq/ko7XNXkQvouGg+YXDzBxD/l+m0Y
	 8PB+bJmxNQaQOE601iMHToXdAjnN4xwjUKgS5If3dUJANHKUI2vJzjLr143gDgeezqhY1
	 8KYehoawrwWgzdknaDVbghaGuMKRXDuz7m0CTA5apQe2dpvTP6ueOI9WfvKTE5A7IBg6s
	 lfa44EtcSAXqtRQVLT0c5Aj4AYypSAWFbFCHrItMl5hMU4xq+IN8NVHv72eMW6+hb8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=cCfrbkYr;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6FF60A6F70;
	Thu, 17 Dec 2026 09:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6FF60A6F70
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=cCfrbkYr
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id CD9941F36;
	Thu, 17 Dec 2026 10:51:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501073;
	bh=gczq2+RpaUJuerUrmU1/ejU2LfLUJsPJ/zT/LBC0Aig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=cCfrbkYr9Sr0GIu2ZVLRjP7rx5eltT+eXymnH/z48OayBiF3O5ITn9M8F1JszPKdL
	 Ea+m0xybrD1iPFasIqdM0UnTw2dFyV808VAQlbWkAiXKLpgklrdI1ZZ1/XsKzTNueT
	 ztFL6QGNJ7TJ9y5H1f9GwDAHZPC+8J8GQ9SEGc0k=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:37 +0100
Subject: [PATCH v3 24/24] media: bcm2835-isp: Add support for multi-context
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
Message-Id: <20261217-multicontext-v3-24-29a163b875eb@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=59210;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=gczq2+RpaUJuerUrmU1/ejU2LfLUJsPJ/zT/LBC0Aig=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EZ41EyhfisSkIxImTB+ZFlsH4P5s5KMEkkf
 gedCa9cU/6JAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxGQAKCRByNAaPFqFW
 PH1cEACf+L3LjbEIfwsBD05MSgR82dPocjYOTJaIqotjLd/7gTVBO2ajMh0qEM38BLwteP6J4Jw
 K49Wry92kla1jcRhg7JbXsUaAIYNRd+V7cM3nLFCpbrf9ZzJNlUZlGwjxLC04ZauQScHHAGS6QO
 l7nfz0PHLIsIkENkbBumFLRmO1e473qKVgTMIz5wYRTjOsUwO0L39ARw47bizhrKZwouj69QLum
 d5bmAuBX4Rdx1oDsOvy1R2lEWCSP6jOVjQZ+GqmrrewyOt7kHuJKGiVZADPPbhs9LtN5aHXduvp
 pSXZH3uLWWKt6B/yHT+eRLT8F6PpBKxWxg5MUm9OTE5IoyPhleGf86bkbXoc1xGbr0Hm8yKXr+z
 U/R6tyTpnLfcdm4U4JnS4IV+BROcV+4a2u8GqVt9CWLASePqlIw3Y1HGxkREz+EMnanxOC5SmPf
 MFVY/WcA3rZyOLfMMfKA87P4uUjz39fkL+fpegINJCbfTkplneWlq0MtpcLdTkULf+QxFh61fJN
 Dg19KR/EHdvz9gbMlfrmYflZywMKPoK/NUGix2IPZRQMxQqh9rcHfJioiVkb9Y6+9Rlpe0up08Q
 kc3mtCPXeaqYMZLOpKsyOC+paW1M9GD4J0OQbjcZ5lk0C7LFm+F9+b+1SZGrK+fqm6rvqFfRWYq
 2gwH72yie/wupVg==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

Add support for context multiplexing to the BCM2835 ISP.

Move information that used to be per-node to the video context and
global information to the media context.

The media device context now owns the mmal_instance and the
mmal_components, while the single nodes context owns the mmal_port
instance associated with an execution context.

In order to associated a node context with the mmal_instance it is
connected to, implement the .bound() entity operation that allows
to call vchiq_mmal_port_parameter_set() which requires to know both the
mmal_instance and the mmal_port.

The parameters video node needs special handling and implements a
context different than the other video nodes as it handles the ISP
parameters buffer and the mapping of VC4 memory buffers for lens shading
tables handling.

Operations that used to work with a bcm2835_isp_node now operates on
a bcm2835_isp_node_context.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 .../broadcom/bcm2835-isp/bcm2835-isp-common.h      |  31 +-
 .../broadcom/bcm2835-isp/bcm2835-isp-params.c      | 210 +++++--
 .../broadcom/bcm2835-isp/bcm2835-v4l2-isp.c        | 617 +++++++++++++--------
 3 files changed, 565 insertions(+), 293 deletions(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-isp-common.h b/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-isp-common.h
index 60be0607b1ab..8005df6eba67 100644
--- a/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-isp-common.h
+++ b/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-isp-common.h
@@ -20,29 +20,42 @@
 
 struct dma_buf;
 
+struct bcm2835_isp_media_context {
+	struct media_device_context mdev_context;
+
+	struct vchiq_mmal_instance *mmal_instance;
+	struct vchiq_mmal_component *component;
+	atomic_t num_streaming;
+};
+
+static struct bcm2835_isp_media_context *
+bcm2835_isp_media_context(struct media_device_context *mdev_context)
+{
+	return container_of_const(mdev_context,
+				  struct bcm2835_isp_media_context,
+				  mdev_context);
+}
+
 struct bcm2835_isp_params {
 	struct device *dev;
 	struct v4l2_device *v4l2_dev;
-	struct vchiq_mmal_instance *mmal_instance;
-	struct vchiq_mmal_port *port;
 
 	struct video_device vdev;
+
 	struct media_pad pad;
-	struct vb2_queue queue;
 	struct mutex lock; /* params node vdev lock */
-
-	/* Lens shading state */
-	struct dma_buf *last_ls_dmabuf;
 };
 
+struct bcm2835_isp_params_context;
+
 struct bcm2835_isp_params *
 bcm2835_isp_params_register(struct v4l2_device *v4l2_dev, struct device *dev,
-			    struct vchiq_mmal_instance *mmal_instance,
-			    struct vchiq_mmal_port *port, int video_nr);
+			    int video_nr);
 
 void bcm2835_isp_params_unregister(struct bcm2835_isp_params *params);
 
-int bcm2835_isp_params_drop_ls_ref(struct bcm2835_isp_params *params);
+int bcm2835_isp_params_drop_ls_ref(struct media_device_context *mdev_context,
+				   struct bcm2835_isp_params *params);
 
 int bcm2835_isp_node_querycap(struct file *file, void *priv,
 			      struct v4l2_capability *cap);
diff --git a/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-isp-params.c b/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-isp-params.c
index 9e7ea086a84b..edadb7cc2472 100644
--- a/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-isp-params.c
+++ b/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-isp-params.c
@@ -29,6 +29,31 @@ MODULE_IMPORT_NS("DMA_BUF");
 #define BCM2835_ISP_PARAMS_BUF_SIZE \
 	v4l2_isp_buffer_size(BCM2835_ISP_PARAMS_MAX_SIZE)
 
+struct bcm2835_isp_params_context {
+	struct video_device_context vdev_context;
+
+	struct vchiq_mmal_instance *mmal_instance;
+	struct vchiq_mmal_component *component;
+	struct vchiq_mmal_port *port;
+
+	struct bcm2835_isp_params *params;
+
+	/* Lens shading state */
+	struct dma_buf *last_ls_dmabuf;
+};
+
+static const struct bcm2835_isp_media_context *
+bcm2835_isp_media_context_from_dev(struct bcm2835_isp_params_context *context)
+{
+	return bcm2835_isp_media_context(context->vdev_context.base.mdev_context);
+}
+
+static struct bcm2835_isp_params *
+bcm2835_isp_params_from_vdev(struct video_device *vdev)
+{
+	return container_of_const(vdev, struct bcm2835_isp_params, vdev);
+}
+
 /*
  * Catch unintended changes to params buffer layout, which is uAPI.
  * Update this when adding new blocks.
@@ -69,7 +94,7 @@ union bcm2835_isp_params_block {
 };
 
 typedef void (*bcm2835_isp_params_handler)(struct mmal_parameter_isp_parameters *mmal_param,
-					   struct bcm2835_isp_params *params,
+					   struct bcm2835_isp_params_context *context,
 					   union bcm2835_isp_params_block block);
 
 struct bcm2835_isp_params_buffer {
@@ -81,14 +106,18 @@ struct bcm2835_isp_params_buffer {
 #define to_bcm2835_isp_params_buf(vbuf) \
 	container_of(vbuf, struct bcm2835_isp_params_buffer, vb)
 
-static int isp_set_param(struct bcm2835_isp_params *params, u32 parameter,
-			 void *value, u32 value_size)
+static int isp_set_param(struct bcm2835_isp_params_context *context,
+			 u32 parameter, void *value, u32 value_size)
 {
-	return vchiq_mmal_port_parameter_set(params->mmal_instance, params->port,
+	const struct bcm2835_isp_media_context *mdev_context =
+		bcm2835_isp_media_context_from_dev(context);
+
+	return vchiq_mmal_port_parameter_set(mdev_context->mmal_instance,
+					     context->port,
 					     parameter, value, value_size);
 }
 
-static int map_ls_table(struct bcm2835_isp_params *params,
+static int map_ls_table(struct bcm2835_isp_params_context *context,
 			struct dma_buf *dmabuf, u32 *mem_handle_table)
 {
 	void *vcsm_handle;
@@ -105,7 +134,7 @@ static int map_ls_table(struct bcm2835_isp_params *params,
 
 	vc_sm_cma_free(vcsm_handle);
 
-	params->last_ls_dmabuf = dmabuf;
+	context->last_ls_dmabuf = dmabuf;
 
 	return 0;
 }
@@ -114,7 +143,7 @@ static int map_ls_table(struct bcm2835_isp_params *params,
 
 #define BCM2835_ISP_PARAMS_HANDLER(_name, _param_field, _mmal_substruct)	\
 static void bcm2835_isp_params_##_name(struct mmal_parameter_isp_parameters *mmal_param, \
-				       struct bcm2835_isp_params *params,	\
+				       struct bcm2835_isp_params_context *context,	\
 				       union bcm2835_isp_params_block block)	\
 {										\
 	memcpy(&mmal_param->_mmal_substruct.payload,				\
@@ -135,7 +164,7 @@ BCM2835_ISP_PARAMS_HANDLER(awb_gains, awb_gains, awb_gains)
 BCM2835_ISP_PARAMS_HANDLER(digital_gain, digital_gain, digital_gain)
 
 static void bcm2835_isp_params_lens_shading(struct mmal_parameter_isp_parameters *mmal_param,
-					    struct bcm2835_isp_params *params,
+					    struct bcm2835_isp_params_context  *context,
 					    union bcm2835_isp_params_block block)
 {
 	struct dma_buf *dmabuf = dma_buf_get(block.ls->ls.dmabuf);
@@ -155,8 +184,8 @@ static void bcm2835_isp_params_lens_shading(struct mmal_parameter_isp_parameters
 	 * Map the DMABUF from userspace to a VCSM CMA handle that the firmware
 	 * can import, reusing the old handle if DMABUF was unchanged.
 	 */
-	if (dmabuf != params->last_ls_dmabuf)
-		ret = map_ls_table(params, dmabuf,
+	if (dmabuf != context->last_ls_dmabuf)
+		ret = map_ls_table(context, dmabuf,
 				   &mmal_param->lens_shading.mem_handle_table);
 	else
 		mmal_param->lens_shading.mem_handle_table = prev_handle;
@@ -221,9 +250,10 @@ bcm2835_isp_params_block_types_info[] = {
 static_assert(ARRAY_SIZE(bcm2835_isp_params_handlers) ==
 	      ARRAY_SIZE(bcm2835_isp_params_block_types_info));
 
-static void bcm2835_isp_params_apply(struct bcm2835_isp_params *params,
+static void bcm2835_isp_params_apply(struct bcm2835_isp_params_context *context,
 				     struct bcm2835_isp_params_buffer *buf)
 {
+	struct bcm2835_isp_params *params = context->params;
 	const struct v4l2_isp_buffer *config = buf->config;
 	size_t block_offset = 0;
 	size_t max_offset = config->data_size;
@@ -236,12 +266,12 @@ static void bcm2835_isp_params_apply(struct bcm2835_isp_params *params,
 
 		block.data = &config->data[block_offset];
 		handler = bcm2835_isp_params_handlers[block.header->type];
-		handler(&mmal_param, params, block);
+		handler(&mmal_param, context, block);
 
 		block_offset += block.header->size;
 	}
 
-	ret = isp_set_param(params, MMAL_PARAMETER_ISP_SETTINGS, &mmal_param,
+	ret = isp_set_param(context, MMAL_PARAMETER_ISP_SETTINGS, &mmal_param,
 			    sizeof(mmal_param));
 
 	if (ret) {
@@ -300,7 +330,8 @@ static void bcm2835_isp_params_buf_cleanup(struct vb2_buffer *vb)
 
 static int bcm2835_isp_params_buf_prepare(struct vb2_buffer *vb)
 {
-	struct bcm2835_isp_params *params = vb2_get_drv_priv(vb->vb2_queue);
+	struct bcm2835_isp_params_context *context = vb2_get_drv_priv(vb->vb2_queue);
+	struct bcm2835_isp_params *params = context->params;
 	struct bcm2835_isp_params_buffer *buf =
 		to_bcm2835_isp_params_buf(to_vb2_v4l2_buffer(vb));
 	const struct v4l2_isp_buffer *config;
@@ -325,7 +356,7 @@ static int bcm2835_isp_params_buf_prepare(struct vb2_buffer *vb)
 
 static void bcm2835_isp_params_buf_queue(struct vb2_buffer *vb)
 {
-	struct bcm2835_isp_params *params = vb2_get_drv_priv(vb->vb2_queue);
+	struct bcm2835_isp_params_context *context = vb2_get_drv_priv(vb->vb2_queue);
 	struct bcm2835_isp_params_buffer *buf =
 		to_bcm2835_isp_params_buf(to_vb2_v4l2_buffer(vb));
 
@@ -333,7 +364,7 @@ static void bcm2835_isp_params_buf_queue(struct vb2_buffer *vb)
 	 * Apply params immediately - the firmware will apply them on the
 	 * next frame boundary.
 	 */
-	bcm2835_isp_params_apply(params, buf);
+	bcm2835_isp_params_apply(context, buf);
 }
 
 static const struct vb2_ops bcm2835_isp_params_vb2_ops = {
@@ -394,59 +425,113 @@ static const struct v4l2_file_operations bcm2835_isp_params_fops = {
 	.mmap = vb2_fop_mmap,
 };
 
-struct bcm2835_isp_params *
-bcm2835_isp_params_register(struct v4l2_device *v4l2_dev, struct device *dev,
-			    struct vchiq_mmal_instance *mmal_instance,
-			    struct vchiq_mmal_port *port, int video_nr)
+static int bcm2835_isp_params_alloc_context(struct media_entity *entity,
+					    struct media_entity_context **ctx)
 {
-	struct mmal_parameter_isp_parameters mmal_param = { 0 };
-	struct bcm2835_isp_params *params;
-	struct video_device *vdev;
+	struct video_device *vdev = media_entity_to_video_device(entity);
+	struct bcm2835_isp_params *params = bcm2835_isp_params_from_vdev(vdev);
+	struct bcm2835_isp_params_context *context;
 	struct vb2_queue *q;
 	int ret;
 
-	params = devm_kzalloc(dev, sizeof(*params), GFP_KERNEL);
-	if (!params)
-		return ERR_PTR(-ENOMEM);
-
-	params->dev = dev;
-	params->v4l2_dev = v4l2_dev;
-	params->mmal_instance = mmal_instance;
-	params->port = port;
+	*ctx = (struct media_entity_context *)kzalloc_obj(*context);
+	if (!*ctx)
+		return -ENOMEM;
 
-	/* Test if the firmware supports a combined parameter buffer */
-	ret = vchiq_mmal_port_parameter_set(params->mmal_instance,
-					    params->port,
-					    MMAL_PARAMETER_ISP_SETTINGS,
-					    &mmal_param, sizeof(mmal_param));
-	if (ret) {
-		dev_err(dev, "Please update to the latest firmware\n"
-			"\tMMAL_PARAMETER_ISP_SETTINGS failed with err %d\n",
-			ret);
-		return ERR_PTR(-EINVAL);
-	}
+	context = (struct bcm2835_isp_params_context *)*ctx;
+	context->params = params;
 
-	mutex_init(&params->lock);
+	video_device_init_context(vdev, &context->vdev_context);
 
-	/* Initialize vb2 queue */
-	q = &params->queue;
+	q = &context->vdev_context.queue;
 	q->type = V4L2_BUF_TYPE_META_OUTPUT;
 	q->io_modes = VB2_MMAP | VB2_DMABUF;
-	q->drv_priv = params;
+	q->drv_priv = context;
 	q->ops = &bcm2835_isp_params_vb2_ops;
 	q->mem_ops = &vb2_dma_contig_memops;
 	q->buf_struct_size = sizeof(struct bcm2835_isp_params_buffer);
 	q->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
-	q->dev = dev;
-	q->lock = &params->lock;
+	q->dev = params->dev;
+	q->lock = &context->vdev_context.queue_lock;
 
 	ret = vb2_queue_init(q);
+	if (ret < 0) {
+		dev_err(params->dev, "vb2_queue_init failed\n");
+		goto err_cleanup;
+	}
+
+	return 0;
+
+err_cleanup:
+	kfree(*ctx);
+	return ret;
+}
+
+static void bcm2835_isp_params_destroy_context(struct media_entity_context *ctx)
+{
+	struct video_device_context *vdev_context =
+		container_of_const(ctx, struct video_device_context, base);
+	struct bcm2835_isp_params_context *context =
+		container_of_const(vdev_context, struct bcm2835_isp_params_context,
+				   vdev_context);
+
+	vb2_queue_release(&vdev_context->queue);
+	video_device_cleanup_context(vdev_context);
+	kfree(context);
+}
+
+static int
+bcm2835_isp_params_bound_context(struct media_device_context *mdev_ctx,
+				 struct media_entity_context *ctx)
+{
+	struct bcm2835_isp_params_context *context =
+		(struct bcm2835_isp_params_context *)ctx;
+	struct bcm2835_isp_media_context *mdev_context =
+		(struct bcm2835_isp_media_context *)mdev_ctx;
+	struct mmal_parameter_isp_parameters mmal_param = { 0 };
+	int ret;
+
+	context->port = &mdev_context->component->input[0];
+
+	/* Test if the firmware supports a combined parameter buffer */
+	ret = vchiq_mmal_port_parameter_set(mdev_context->mmal_instance,
+					    context->port,
+					    MMAL_PARAMETER_ISP_SETTINGS,
+					    &mmal_param, sizeof(mmal_param));
 	if (ret) {
-		dev_err(dev, "Failed to init params vb2 queue\n");
-		mutex_destroy(&params->lock);
-		return ERR_PTR(ret);
+		dev_err(context->params->dev,
+			"Please update to the latest firmware\n"
+			"\tMMAL_PARAMETER_ISP_SETTINGS failed with err %d\n",
+			ret);
+		return -EINVAL;
 	}
 
+	return 0;
+}
+
+static const struct media_entity_operations bcm2835_isp_params_entity_ops = {
+	.alloc_context = bcm2835_isp_params_alloc_context,
+	.destroy_context = bcm2835_isp_params_destroy_context,
+	.bound = bcm2835_isp_params_bound_context,
+};
+
+struct bcm2835_isp_params *
+bcm2835_isp_params_register(struct v4l2_device *v4l2_dev, struct device *dev,
+			    int video_nr)
+{
+	struct bcm2835_isp_params *params;
+	struct video_device *vdev;
+	int ret;
+
+	params = devm_kzalloc(dev, sizeof(*params), GFP_KERNEL);
+	if (!params)
+		return ERR_PTR(-ENOMEM);
+
+	params->dev = dev;
+	params->v4l2_dev = v4l2_dev;
+
+	mutex_init(&params->lock);
+
 	/* Initialize video device */
 	vdev = &params->vdev;
 	vdev->device_caps = V4L2_CAP_META_OUTPUT | V4L2_CAP_STREAMING;
@@ -454,16 +539,16 @@ bcm2835_isp_params_register(struct v4l2_device *v4l2_dev, struct device *dev,
 	vdev->ioctl_ops = &bcm2835_isp_params_ioctl_ops;
 	vdev->minor = -1;
 	vdev->release = video_device_release_empty;
-	vdev->queue = q;
 	vdev->lock = &params->lock;
 	vdev->v4l2_dev = v4l2_dev;
 	vdev->vfl_dir = VFL_DIR_TX;
 	snprintf(vdev->name, sizeof(vdev->name), "%s", BCM2835_ISP_PARAMS_NAME);
 
+	vdev->entity.ops = &bcm2835_isp_params_entity_ops;
+
 	params->pad.flags = MEDIA_PAD_FL_SOURCE;
 	ret = media_entity_pads_init(&vdev->entity, 1, &params->pad);
 	if (ret) {
-		vb2_queue_release(q);
 		mutex_destroy(&params->lock);
 		return ERR_PTR(ret);
 	}
@@ -474,7 +559,6 @@ bcm2835_isp_params_register(struct v4l2_device *v4l2_dev, struct device *dev,
 	if (ret) {
 		dev_err(dev, "Failed to register params device node\n");
 		media_entity_cleanup(&vdev->entity);
-		vb2_queue_release(q);
 		mutex_destroy(&params->lock);
 		return ERR_PTR(ret);
 	}
@@ -492,7 +576,7 @@ void bcm2835_isp_params_unregister(struct bcm2835_isp_params *params)
 
 	dev_dbg(params->dev, "Unregistering params device node\n");
 
-	vb2_video_unregister_device(&params->vdev);
+	video_unregister_device(&params->vdev);
 	media_entity_cleanup(&params->vdev.entity);
 	mutex_destroy(&params->lock);
 }
@@ -502,15 +586,23 @@ void bcm2835_isp_params_unregister(struct bcm2835_isp_params *params)
  * the lens shading table.
  * Pass a null handle to remove that reference.
  */
-int bcm2835_isp_params_drop_ls_ref(struct bcm2835_isp_params *params)
+int bcm2835_isp_params_drop_ls_ref(struct media_device_context *mdev_context,
+				   struct bcm2835_isp_params *params)
 {
+	struct bcm2835_isp_params_context *context __free(video_device_context_put) =
+		(struct bcm2835_isp_params_context *)
+		video_device_context_get(mdev_context, &params->vdev);
+
 	struct bcm2835_isp_lens_shading ls = {
 		/* Must set a valid grid size for the FW */
 		.grid_cell_size = 16,
 	};
+	int ret;
+
+	context->last_ls_dmabuf = NULL;
 
-	params->last_ls_dmabuf = NULL;
+	ret = isp_set_param(context, MMAL_PARAMETER_LENS_SHADING_OVERRIDE, &ls,
+			    sizeof(ls));
 
-	return isp_set_param(params, MMAL_PARAMETER_LENS_SHADING_OVERRIDE, &ls,
-			     sizeof(ls));
+	return ret;
 }
diff --git a/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-v4l2-isp.c b/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-v4l2-isp.c
index a35c884cc9c4..6c37efc24072 100644
--- a/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-v4l2-isp.c
+++ b/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-v4l2-isp.c
@@ -92,27 +92,49 @@ struct bcm2835_isp_node {
 	int vfl_dir;
 	unsigned int id;
 	const char *name;
-	struct vchiq_mmal_port *port;
 	struct video_device vfd;
+	enum v4l2_buf_type buf_type;
 	struct media_pad pad;
 	struct mutex lock; /* top level device node lock */
-	struct mutex queue_lock;
 
-	struct vb2_queue queue;
+	/* Parent device structure */
+	struct bcm2835_isp_dev *dev;
+
+	bool registered;
+};
+
+static struct bcm2835_isp_node *
+bcm2835_isp_node_from_vdev(struct video_device *vdev)
+{
+	return container_of_const(vdev, struct bcm2835_isp_node, vfd);
+}
+
+struct bcm2835_isp_node_context {
+	struct video_device_context vdev_context;
+
 	unsigned int sequence;
 
-	/* The list of formats supported on the node. */
+	/* The list of formats supported on the context. */
 	struct bcm2835_isp_fmt const **supported_fmts;
 	unsigned int num_supported_fmts;
 
 	struct bcm2835_isp_q_data q_data;
-
-	/* Parent device structure */
-	struct bcm2835_isp_dev *dev;
-
-	bool registered;
+	struct bcm2835_isp_node *node;
+	struct vchiq_mmal_port *port;
 };
 
+static struct bcm2835_isp_node_context *
+bcm2835_isp_node_context_from_file(struct file *file)
+{
+	/*
+	 * 1) From file * to struct video_device_context *
+	 * 2) From struct video_device_context * to bcm2835_isp_node_context *
+	 */
+	return container_of_const(video_device_context_from_file(file,
+								 video_devdata(file)),
+				  struct bcm2835_isp_node_context, vdev_context);
+}
+
 /*
  * Structure representing the entire ISP device, comprising several input and
  * output nodes /dev/video<N>.
@@ -124,13 +146,10 @@ struct bcm2835_isp_dev {
 	struct media_entity entity;
 	bool media_device_registered;
 	bool media_entity_registered;
-	struct vchiq_mmal_instance *mmal_instance;
-	struct vchiq_mmal_component *component;
 	struct completion frame_cmplt;
 
 	struct bcm2835_isp_node node[BCM2835_ISP_NUM_NODES];
 	struct media_pad pad[BCM2835_ISP_NUM_ENTITY_PADS];
-	atomic_t num_streaming;
 
 	/* Extensible params node */
 	struct bcm2835_isp_params *params;
@@ -152,17 +171,23 @@ inline struct bcm2835_isp_dev *node_get_dev(struct bcm2835_isp_node *node)
 
 static inline bool node_is_output(struct bcm2835_isp_node *node)
 {
-	return node->queue.type == V4L2_BUF_TYPE_VIDEO_OUTPUT;
+	return node->buf_type == V4L2_BUF_TYPE_VIDEO_OUTPUT;
 }
 
 static inline bool node_is_capture(struct bcm2835_isp_node *node)
 {
-	return node->queue.type == V4L2_BUF_TYPE_VIDEO_CAPTURE;
+	return node->buf_type == V4L2_BUF_TYPE_VIDEO_CAPTURE;
 }
 
 static inline bool node_is_stats(struct bcm2835_isp_node *node)
 {
-	return node->queue.type == V4L2_BUF_TYPE_META_CAPTURE;
+	return node->buf_type == V4L2_BUF_TYPE_META_CAPTURE;
+}
+
+static const struct bcm2835_isp_media_context *
+bcm2835_isp_media_context_from_dev(struct bcm2835_isp_node_context *context)
+{
+	return bcm2835_isp_media_context(context->vdev_context.base.mdev_context);
 }
 
 static inline enum v4l2_buf_type index_to_queue_type(int index)
@@ -186,13 +211,14 @@ static const struct bcm2835_isp_fmt *get_fmt(u32 mmal_fmt)
 }
 
 static const
-struct bcm2835_isp_fmt *find_format_by_fourcc(unsigned int fourcc,
-					      struct bcm2835_isp_node *node)
+struct bcm2835_isp_fmt *
+find_format_by_fourcc(unsigned int fourcc,
+		      struct bcm2835_isp_node_context *context)
 {
 	const struct bcm2835_isp_fmt *fmt;
 
-	for (unsigned int i = 0; i < node->num_supported_fmts; i++) {
-		fmt = node->supported_fmts[i];
+	for (unsigned int i = 0; i < context->num_supported_fmts; i++) {
+		fmt = context->supported_fmts[i];
 		if (fmt->fourcc == fourcc)
 			return fmt;
 	}
@@ -202,12 +228,12 @@ struct bcm2835_isp_fmt *find_format_by_fourcc(unsigned int fourcc,
 
 static const
 struct bcm2835_isp_fmt *find_format(struct v4l2_format *f,
-				    struct bcm2835_isp_node *node)
+				    struct bcm2835_isp_node_context *context)
 {
-	return find_format_by_fourcc(node_is_stats(node) ?
+	return find_format_by_fourcc(node_is_stats(context->node) ?
 				     f->fmt.meta.dataformat :
 				     f->fmt.pix.pixelformat,
-				     node);
+				     context);
 }
 
 /* vb2_to_mmal_buffer() - converts vb2 buffer header to MMAL
@@ -244,7 +270,8 @@ static void mmal_buffer_cb(struct vchiq_mmal_instance *instance,
 			   struct mmal_buffer *mmal_buf)
 {
 	struct bcm2835_isp_buffer *q_buf;
-	struct bcm2835_isp_node *node = port->cb_ctx;
+	struct bcm2835_isp_node_context *context = port->cb_ctx;
+	struct bcm2835_isp_node *node = context->node;
 	struct bcm2835_isp_dev *dev = node_get_dev(node);
 	struct vb2_v4l2_buffer *vb2;
 
@@ -267,7 +294,7 @@ static void mmal_buffer_cb(struct vchiq_mmal_instance *instance,
 
 	/* vb2 timestamps in nsecs, mmal in usecs */
 	vb2->vb2_buf.timestamp = mmal_buf->pts * 1000;
-	vb2->sequence = node->sequence++;
+	vb2->sequence = context->sequence++;
 	vb2_set_plane_payload(&vb2->vb2_buf, 0, mmal_buf->length);
 	vb2_buffer_done(&vb2->vb2_buf, VB2_BUF_STATE_DONE);
 
@@ -311,10 +338,10 @@ static u32 translate_color_space(enum v4l2_colorspace color_space)
 	return MMAL_COLOR_SPACE_UNKNOWN;
 }
 
-static void setup_mmal_port_format(struct bcm2835_isp_node *node,
-				   struct vchiq_mmal_port *port)
+static void setup_mmal_port_format(struct bcm2835_isp_node_context *context)
 {
-	struct bcm2835_isp_q_data *q_data = &node->q_data;
+	struct bcm2835_isp_q_data *q_data = &context->q_data;
+	struct vchiq_mmal_port *port = context->port;
 
 	port->format.encoding = q_data->fmt->mmal_fmt;
 	/* Raw image format - set width/height */
@@ -327,8 +354,11 @@ static void setup_mmal_port_format(struct bcm2835_isp_node *node,
 	port->es.video.color_space = translate_color_space(q_data->colorspace);
 };
 
-static int setup_mmal_port(struct bcm2835_isp_node *node)
+static int setup_mmal_port(struct bcm2835_isp_node_context *context)
 {
+	const struct bcm2835_isp_media_context *mdev_context =
+		bcm2835_isp_media_context_from_dev(context);
+	struct bcm2835_isp_node *node = context->node;
 	struct bcm2835_isp_dev *dev = node_get_dev(node);
 	unsigned int enable = 1;
 	int ret;
@@ -336,11 +366,12 @@ static int setup_mmal_port(struct bcm2835_isp_node *node)
 	v4l2_dbg(2, debug, &dev->v4l2_dev, "%s: setup %s[%d]\n", __func__,
 		 node->name, node->id);
 
-	vchiq_mmal_port_parameter_set(dev->mmal_instance, node->port,
+	vchiq_mmal_port_parameter_set(mdev_context->mmal_instance, context->port,
 				      MMAL_PARAMETER_ZERO_COPY, &enable,
 				      sizeof(enable));
-	setup_mmal_port_format(node, node->port);
-	ret = vchiq_mmal_port_set_format(dev->mmal_instance, node->port);
+	setup_mmal_port_format(context);
+	ret = vchiq_mmal_port_set_format(mdev_context->mmal_instance,
+					 context->port);
 	if (ret < 0) {
 		v4l2_dbg(1, debug, &dev->v4l2_dev,
 			 "%s: vchiq_mmal_port_set_format failed\n",
@@ -348,11 +379,11 @@ static int setup_mmal_port(struct bcm2835_isp_node *node)
 		return ret;
 	}
 
-	if (node->q_data.sizeimage < node->port->minimum_buffer.size) {
+	if (context->q_data.sizeimage < context->port->minimum_buffer.size) {
 		v4l2_err(&dev->v4l2_dev,
 			 "buffer size mismatch sizeimage %u < min size %u\n",
-			 node->q_data.sizeimage,
-			 node->port->minimum_buffer.size);
+			 context->q_data.sizeimage,
+			 context->port->minimum_buffer.size);
 		return -EINVAL;
 	}
 
@@ -377,13 +408,14 @@ static int bcm2835_isp_node_queue_setup(struct vb2_queue *q,
 					unsigned int sizes[],
 					struct device *alloc_devs[])
 {
-	struct bcm2835_isp_node *node = vb2_get_drv_priv(q);
+	struct bcm2835_isp_node_context *context = vb2_get_drv_priv(q);
+	struct bcm2835_isp_node *node = context->node;
 	unsigned int size;
 
-	if (setup_mmal_port(node))
+	if (setup_mmal_port(context))
 		return -EINVAL;
 
-	size = node->q_data.sizeimage;
+	size = context->q_data.sizeimage;
 	if (size == 0) {
 		v4l2_err(&node_get_dev(node)->v4l2_dev,
 			 "%s: Image size unset in queue_setup for node %s[%d]\n",
@@ -397,12 +429,12 @@ static int bcm2835_isp_node_queue_setup(struct vb2_queue *q,
 	*nplanes = 1;
 	sizes[0] = size;
 
-	node->port->current_buffer.size = size;
+	context->port->current_buffer.size = size;
 
-	if (*nbuffers < node->port->minimum_buffer.num)
-		*nbuffers = node->port->minimum_buffer.num;
+	if (*nbuffers < context->port->minimum_buffer.num)
+		*nbuffers = context->port->minimum_buffer.num;
 
-	node->port->current_buffer.num = *nbuffers;
+	context->port->current_buffer.num = *nbuffers;
 
 	v4l2_dbg(2, debug, &node_get_dev(node)->v4l2_dev,
 		 "%s: Image size %u, nbuffers %u for node %s[%d]\n",
@@ -412,20 +444,22 @@ static int bcm2835_isp_node_queue_setup(struct vb2_queue *q,
 
 static int bcm2835_isp_buf_init(struct vb2_buffer *vb)
 {
-	struct bcm2835_isp_node *node = vb2_get_drv_priv(vb->vb2_queue);
-	struct bcm2835_isp_dev *dev = node_get_dev(node);
+	struct bcm2835_isp_node_context *context = vb2_get_drv_priv(vb->vb2_queue);
+	const struct bcm2835_isp_media_context *mdev_context =
+		bcm2835_isp_media_context_from_dev(context);
 	struct bcm2835_isp_buffer *buf =
 		to_bcm2835_isp_buffer(to_vb2_v4l2_buffer(vb));
 
 	buf->mmal.buffer = vb2_plane_vaddr(&buf->vb.vb2_buf, 0);
 	buf->mmal.buffer_size = vb2_plane_size(&buf->vb.vb2_buf, 0);
-	mmal_vchi_buffer_init(dev->mmal_instance, &buf->mmal);
+	mmal_vchi_buffer_init(mdev_context->mmal_instance, &buf->mmal);
 	return 0;
 }
 
 static int bcm2835_isp_buf_prepare(struct vb2_buffer *vb)
 {
-	struct bcm2835_isp_node *node = vb2_get_drv_priv(vb->vb2_queue);
+	struct bcm2835_isp_node_context *context = vb2_get_drv_priv(vb->vb2_queue);
+	struct bcm2835_isp_node *node = context->node;
 	struct bcm2835_isp_dev *dev = node_get_dev(node);
 	struct vb2_v4l2_buffer *vb2 = to_vb2_v4l2_buffer(vb);
 	struct bcm2835_isp_buffer *buf = to_bcm2835_isp_buffer(vb2);
@@ -442,16 +476,16 @@ static int bcm2835_isp_buf_prepare(struct vb2_buffer *vb)
 		}
 	}
 
-	if (vb2_plane_size(vb, 0) < node->q_data.sizeimage) {
+	if (vb2_plane_size(vb, 0) < context->q_data.sizeimage) {
 		v4l2_dbg(1, debug, &dev->v4l2_dev,
 			 "%s data will not fit into plane (%lu < %u)\n",
 			 __func__, vb2_plane_size(vb, 0),
-			 node->q_data.sizeimage);
+			 context->q_data.sizeimage);
 		return -EINVAL;
 	}
 
 	if (!V4L2_TYPE_IS_OUTPUT(vb->vb2_queue->type))
-		vb2_set_plane_payload(vb, 0, node->q_data.sizeimage);
+		vb2_set_plane_payload(vb, 0, context->q_data.sizeimage);
 
 	switch (vb->memory) {
 	case VB2_MEMORY_DMABUF:
@@ -508,13 +542,15 @@ static int bcm2835_isp_buf_prepare(struct vb2_buffer *vb)
 
 static void bcm2835_isp_node_buffer_queue(struct vb2_buffer *buf)
 {
-	struct bcm2835_isp_node *node = vb2_get_drv_priv(buf->vb2_queue);
+	struct bcm2835_isp_node_context *context = vb2_get_drv_priv(buf->vb2_queue);
+	const struct bcm2835_isp_media_context *mdev_context =
+		bcm2835_isp_media_context_from_dev(context);
 	struct bcm2835_isp_buffer *buffer =
 		to_bcm2835_isp_buffer(to_vb2_v4l2_buffer(buf));
-	struct bcm2835_isp_dev *dev = node_get_dev(node);
 
 	vb2_to_mmal_buffer(&buffer->mmal, &buffer->vb);
-	vchiq_mmal_submit_buffer(dev->mmal_instance, node->port, &buffer->mmal);
+	vchiq_mmal_submit_buffer(mdev_context->mmal_instance, context->port,
+				 &buffer->mmal);
 }
 
 static void bcm2835_isp_buffer_cleanup(struct vb2_buffer *vb)
@@ -528,26 +564,31 @@ static void bcm2835_isp_buffer_cleanup(struct vb2_buffer *vb)
 static int bcm2835_isp_node_start_streaming(struct vb2_queue *q,
 					    unsigned int count)
 {
-	struct bcm2835_isp_node *node = vb2_get_drv_priv(q);
+	struct bcm2835_isp_node_context *context = vb2_get_drv_priv(q);
+	struct bcm2835_isp_media_context *mdev_context =
+		(struct bcm2835_isp_media_context *)
+		bcm2835_isp_media_context_from_dev(context);
+	struct bcm2835_isp_node *node = context->node;
 	struct bcm2835_isp_dev *dev = node_get_dev(node);
 	int ret;
 
 	v4l2_dbg(1, debug, &dev->v4l2_dev, "%s: node %s[%d] (count %u)\n",
 		 __func__, node->name, node->id, count);
 
-	ret = vchiq_mmal_component_enable(dev->mmal_instance, dev->component);
+	ret = vchiq_mmal_component_enable(mdev_context->mmal_instance,
+					  mdev_context->component);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev, "%s: Failed enabling component, ret %d\n",
 			 __func__, ret);
 		return -EIO;
 	}
 
-	node->sequence = 0;
-	node->port->cb_ctx = node;
-	ret = vchiq_mmal_port_enable(dev->mmal_instance, node->port,
+	context->sequence = 0;
+	context->port->cb_ctx = context;
+	ret = vchiq_mmal_port_enable(mdev_context->mmal_instance, context->port,
 				     mmal_buffer_cb);
 	if (!ret)
-		atomic_inc(&dev->num_streaming);
+		atomic_inc(&mdev_context->num_streaming);
 	else
 		v4l2_err(&dev->v4l2_dev,
 			 "%s: Failed enabling port, ret %d\n", __func__, ret);
@@ -557,50 +598,56 @@ static int bcm2835_isp_node_start_streaming(struct vb2_queue *q,
 
 static void bcm2835_isp_node_stop_streaming(struct vb2_queue *q)
 {
-	struct bcm2835_isp_node *node = vb2_get_drv_priv(q);
+	struct bcm2835_isp_node_context *context = vb2_get_drv_priv(q);
+	struct bcm2835_isp_media_context *mdev_context =
+		(struct bcm2835_isp_media_context *)
+		bcm2835_isp_media_context_from_dev(context);
+	struct bcm2835_isp_node *node = context->node;
 	struct bcm2835_isp_dev *dev = node_get_dev(node);
 	int ret;
 
 	v4l2_dbg(1, debug, &dev->v4l2_dev, "%s: node %s[%d], mmal port %p\n",
-		 __func__, node->name, node->id, node->port);
+		 __func__, node->name, node->id, context->port);
 
 	init_completion(&dev->frame_cmplt);
 
 	/* Disable MMAL port - this will flush buffers back */
-	ret = vchiq_mmal_port_disable(dev->mmal_instance, node->port);
+	ret = vchiq_mmal_port_disable(mdev_context->mmal_instance,
+				      context->port);
 	if (ret)
 		v4l2_err(&dev->v4l2_dev,
 			 "%s: Failed disabling %s port, ret %d\n", __func__,
 			 node_is_output(node) ? "i/p" : "o/p",
 			 ret);
 
-	while (atomic_read(&node->port->buffers_with_vpu)) {
+	while (atomic_read(&context->port->buffers_with_vpu)) {
 		v4l2_dbg(1, debug, &dev->v4l2_dev,
 			 "%s: Waiting for buffers to be returned - %d outstanding\n",
-			 __func__, atomic_read(&node->port->buffers_with_vpu));
+			 __func__, atomic_read(&context->port->buffers_with_vpu));
 		ret = wait_for_completion_timeout(&dev->frame_cmplt,
 						  COMPLETE_TIMEOUT);
 		if (ret <= 0) {
 			v4l2_err(&dev->v4l2_dev,
 				 "%s: Timeout waiting for buffers to be returned - %d outstanding\n",
 				 __func__,
-				 atomic_read(&node->port->buffers_with_vpu));
+				 atomic_read(&context->port->buffers_with_vpu));
 			break;
 		}
 	}
 
-	atomic_dec(&dev->num_streaming);
+	atomic_dec(&mdev_context->num_streaming);
 	/* If all ports disabled, then disable the component */
-	if (atomic_read(&dev->num_streaming) == 0) {
-		ret = bcm2835_isp_params_drop_ls_ref(dev->params);
+	if (atomic_read(&mdev_context->num_streaming) == 0) {
+		ret = bcm2835_isp_params_drop_ls_ref(&mdev_context->mdev_context,
+						     dev->params);
 		if (ret) {
 			v4l2_err(&dev->v4l2_dev,
 				 "%s: Failed dropping LS buffer, ret %d\n",
 				 __func__, ret);
 		}
 
-		ret = vchiq_mmal_component_disable(dev->mmal_instance,
-						   dev->component);
+		ret = vchiq_mmal_component_disable(mdev_context->mmal_instance,
+						   mdev_context->component);
 		if (ret) {
 			v4l2_err(&dev->v4l2_dev,
 				 "%s: Failed disabling component, ret %d\n",
@@ -613,7 +660,7 @@ static void bcm2835_isp_node_stop_streaming(struct vb2_queue *q)
 	 * make them complete more quickly if we care, or even return them
 	 * ourselves.
 	 */
-	vb2_wait_for_all_buffers(&node->queue);
+	vb2_wait_for_all_buffers(&context->vdev_context.queue);
 }
 
 static const struct vb2_ops bcm2835_isp_node_queue_ops = {
@@ -626,10 +673,10 @@ static const struct vb2_ops bcm2835_isp_node_queue_ops = {
 	.stop_streaming		= bcm2835_isp_node_stop_streaming,
 };
 
-static const
-struct bcm2835_isp_fmt *get_default_format(struct bcm2835_isp_node *node)
+static const struct bcm2835_isp_fmt *
+get_default_format(struct bcm2835_isp_node_context *context)
 {
-	return node->supported_fmts[0];
+	return context->supported_fmts[0];
 }
 
 static inline unsigned int get_bytesperline(int width,
@@ -658,10 +705,13 @@ static const struct v4l2_file_operations bcm2835_isp_fops = {
 };
 
 static int populate_qdata_fmt(struct v4l2_format *f,
-			      struct bcm2835_isp_node *node)
+			      struct bcm2835_isp_node_context *context)
 {
+	const struct bcm2835_isp_media_context *mdev_context =
+		bcm2835_isp_media_context_from_dev(context);
+	struct bcm2835_isp_node *node = context->node;
 	struct bcm2835_isp_dev *dev = node_get_dev(node);
-	struct bcm2835_isp_q_data *q_data = &node->q_data;
+	struct bcm2835_isp_q_data *q_data = &context->q_data;
 	int ret;
 
 	if (!node_is_stats(node)) {
@@ -670,7 +720,7 @@ static int populate_qdata_fmt(struct v4l2_format *f,
 			 __func__, f->type, f->fmt.pix.width, f->fmt.pix.height,
 			 f->fmt.pix.pixelformat, f->fmt.pix.sizeimage);
 
-		q_data->fmt = find_format(f, node);
+		q_data->fmt = find_format(f, context);
 		q_data->width = f->fmt.pix.width;
 		q_data->height = f->fmt.pix.height;
 
@@ -689,7 +739,7 @@ static int populate_qdata_fmt(struct v4l2_format *f,
 			 __func__, f->fmt.meta.dataformat,
 			 f->fmt.meta.buffersize);
 
-		q_data->fmt = find_format(f, node);
+		q_data->fmt = find_format(f, context);
 		q_data->width = 0;
 		q_data->height = 0;
 		q_data->bytesperline = 0;
@@ -703,8 +753,9 @@ static int populate_qdata_fmt(struct v4l2_format *f,
 		 "%s: Calculated bpl as %u, size %u\n", __func__,
 		 q_data->bytesperline, q_data->sizeimage);
 
-	setup_mmal_port_format(node, node->port);
-	ret = vchiq_mmal_port_set_format(dev->mmal_instance, node->port);
+	setup_mmal_port_format(context);
+	ret = vchiq_mmal_port_set_format(mdev_context->mmal_instance,
+					 context->port);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev,
 			 "%s: Failed vchiq_mmal_port_set_format on port, ret %d\n",
@@ -712,12 +763,12 @@ static int populate_qdata_fmt(struct v4l2_format *f,
 		ret = -EINVAL;
 	}
 
-	if (q_data->sizeimage < node->port->minimum_buffer.size) {
+	if (q_data->sizeimage < context->port->minimum_buffer.size) {
 		v4l2_err(&dev->v4l2_dev,
 			 "%s: Current buffer size of %u < min buf size %u - driver mismatch to MMAL\n",
 			 __func__,
 			 q_data->sizeimage,
-			 node->port->minimum_buffer.size);
+			 context->port->minimum_buffer.size);
 		ret = -EINVAL;
 	}
 
@@ -743,17 +794,18 @@ int bcm2835_isp_node_querycap(struct file *file, void *priv,
 static int bcm2835_isp_node_g_fmt(struct file *file, void *priv,
 				  struct v4l2_format *f)
 {
-	struct bcm2835_isp_node *node = video_drvdata(file);
+	struct bcm2835_isp_node_context *context =
+		bcm2835_isp_node_context_from_file(file);
+	struct bcm2835_isp_node *node = context->node;
 
-	if (f->type != node->queue.type)
+	if (f->type != node->buf_type)
 		return -EINVAL;
 
 	if (node_is_stats(node)) {
 		f->fmt.meta.dataformat = V4L2_META_FMT_BCM2835_ISP_STATS;
-		f->fmt.meta.buffersize =
-			node->port->minimum_buffer.size;
+		f->fmt.meta.buffersize = context->port->minimum_buffer.size;
 	} else {
-		struct bcm2835_isp_q_data *q_data = &node->q_data;
+		struct bcm2835_isp_q_data *q_data = &context->q_data;
 
 		f->fmt.pix.width = q_data->width;
 		f->fmt.pix.height = q_data->height;
@@ -773,14 +825,16 @@ static int bcm2835_isp_node_g_fmt(struct file *file, void *priv,
 static int bcm2835_isp_node_enum_fmt(struct file *file, void *priv,
 				     struct v4l2_fmtdesc *f)
 {
-	struct bcm2835_isp_node *node = video_drvdata(file);
+	struct bcm2835_isp_node_context *context =
+		bcm2835_isp_node_context_from_file(file);
+	struct bcm2835_isp_node *node = context->node;
 
-	if (f->type != node->queue.type)
+	if (f->type != node->buf_type)
 		return -EINVAL;
 
-	if (f->index < node->num_supported_fmts) {
+	if (f->index < context->num_supported_fmts) {
 		/* Format found */
-		f->pixelformat = node->supported_fmts[f->index]->fourcc;
+		f->pixelformat = context->supported_fmts[f->index]->fourcc;
 		f->flags = 0;
 		return 0;
 	}
@@ -791,14 +845,16 @@ static int bcm2835_isp_node_enum_fmt(struct file *file, void *priv,
 static int bcm2835_isp_enum_framesizes(struct file *file, void *priv,
 				       struct v4l2_frmsizeenum *fsize)
 {
-	struct bcm2835_isp_node *node = video_drvdata(file);
+	struct bcm2835_isp_node_context *context =
+		bcm2835_isp_node_context_from_file(file);
+	struct bcm2835_isp_node *node = context->node;
 	struct bcm2835_isp_dev *dev = node_get_dev(node);
 	const struct bcm2835_isp_fmt *fmt;
 
 	if (node_is_stats(node) || fsize->index)
 		return -EINVAL;
 
-	fmt = find_format_by_fourcc(fsize->pixel_format, node);
+	fmt = find_format_by_fourcc(fsize->pixel_format, context);
 	if (!fmt) {
 		v4l2_dbg(1, debug, &dev->v4l2_dev, "Invalid pixel code: %x\n",
 			 fsize->pixel_format);
@@ -820,15 +876,17 @@ static int bcm2835_isp_enum_framesizes(struct file *file, void *priv,
 static int bcm2835_isp_node_try_fmt(struct file *file, void *priv,
 				    struct v4l2_format *f)
 {
-	struct bcm2835_isp_node *node = video_drvdata(file);
+	struct bcm2835_isp_node_context *context =
+		bcm2835_isp_node_context_from_file(file);
+	struct bcm2835_isp_node *node = context->node;
 	const struct bcm2835_isp_fmt *fmt;
 
-	if (f->type != node->queue.type)
+	if (f->type != node->buf_type)
 		return -EINVAL;
 
-	fmt = find_format(f, node);
+	fmt = find_format(f, context);
 	if (!fmt)
-		fmt = get_default_format(node);
+		fmt = get_default_format(context);
 
 	if (!node_is_stats(node)) {
 		bool is_rgb;
@@ -867,7 +925,7 @@ static int bcm2835_isp_node_try_fmt(struct file *file, void *priv,
 				      f->fmt.pix.height, fmt);
 	} else {
 		f->fmt.meta.dataformat = fmt->fourcc;
-		f->fmt.meta.buffersize = node->port->minimum_buffer.size;
+		f->fmt.meta.buffersize = context->port->minimum_buffer.size;
 	}
 
 	return 0;
@@ -876,10 +934,12 @@ static int bcm2835_isp_node_try_fmt(struct file *file, void *priv,
 static int bcm2835_isp_node_s_fmt(struct file *file, void *priv,
 				  struct v4l2_format *f)
 {
-	struct bcm2835_isp_node *node = video_drvdata(file);
+	struct bcm2835_isp_node_context *context =
+		bcm2835_isp_node_context_from_file(file);
+	struct bcm2835_isp_node *node = context->node;
 	int ret;
 
-	if (f->type != node->queue.type)
+	if (f->type != node->buf_type)
 		return -EINVAL;
 
 	ret = bcm2835_isp_node_try_fmt(file, priv, f);
@@ -890,15 +950,18 @@ static int bcm2835_isp_node_s_fmt(struct file *file, void *priv,
 		 "%s: Set format for node %s[%d]\n",
 		 __func__, node->name, node->id);
 
-	return populate_qdata_fmt(f, node);
+	return populate_qdata_fmt(f, context);
 }
 
 static int bcm2835_isp_node_s_selection(struct file *file, void *fh,
 					struct v4l2_selection *s)
 {
+	struct bcm2835_isp_node_context *context =
+		bcm2835_isp_node_context_from_file(file);
+	const struct bcm2835_isp_media_context *mdev_context =
+		bcm2835_isp_media_context_from_dev(context);
+	struct bcm2835_isp_node *node = context->node;
 	struct mmal_parameter_crop crop;
-	struct bcm2835_isp_node *node = video_drvdata(file);
-	struct bcm2835_isp_dev *dev = node_get_dev(node);
 
 	if (!node_is_output(node))
 		return -EINVAL;
@@ -914,13 +977,13 @@ static int bcm2835_isp_node_s_selection(struct file *file, void *fh,
 		 * dimensions.
 		 */
 		s->r.left = clamp_t(unsigned int, s->r.left, 0,
-				    node->q_data.width - MIN_DIM);
+				    context->q_data.width - MIN_DIM);
 		s->r.top = clamp_t(unsigned int, s->r.top, 0,
-				   node->q_data.height - MIN_DIM);
+				   context->q_data.height - MIN_DIM);
 		s->r.width = clamp_t(unsigned int, s->r.width, MIN_DIM,
-				     node->q_data.width - s->r.left);
+				     context->q_data.width - s->r.left);
 		s->r.height = clamp_t(unsigned int, s->r.height, MIN_DIM,
-				      node->q_data.height - s->r.top);
+				      context->q_data.height - s->r.top);
 		break;
 	default:
 		return -EINVAL;
@@ -931,7 +994,8 @@ static int bcm2835_isp_node_s_selection(struct file *file, void *fh,
 	crop.rect.width = s->r.width;
 	crop.rect.height = s->r.height;
 
-	return vchiq_mmal_port_parameter_set(dev->mmal_instance, node->port,
+	return vchiq_mmal_port_parameter_set(mdev_context->mmal_instance,
+					     context->port,
 					     MMAL_PARAMETER_CROP,
 					     &crop, sizeof(crop));
 }
@@ -939,9 +1003,12 @@ static int bcm2835_isp_node_s_selection(struct file *file, void *fh,
 static int bcm2835_isp_node_g_selection(struct file *file, void *fh,
 					struct v4l2_selection *s)
 {
+	struct bcm2835_isp_node_context *context =
+		bcm2835_isp_node_context_from_file(file);
+	const struct bcm2835_isp_media_context *mdev_context =
+		bcm2835_isp_media_context_from_dev(context);
+	struct bcm2835_isp_node *node = context->node;
 	struct mmal_parameter_crop crop;
-	struct bcm2835_isp_node *node = video_drvdata(file);
-	struct bcm2835_isp_dev *dev = node_get_dev(node);
 	u32 crop_size = sizeof(crop);
 	int ret;
 
@@ -951,8 +1018,8 @@ static int bcm2835_isp_node_g_selection(struct file *file, void *fh,
 	/* We can only return out an input crop. */
 	switch (s->target) {
 	case V4L2_SEL_TGT_CROP:
-		ret = vchiq_mmal_port_parameter_get(dev->mmal_instance,
-						    node->port,
+		ret = vchiq_mmal_port_parameter_get(mdev_context->mmal_instance,
+						    context->port,
 						    MMAL_PARAMETER_CROP,
 						    &crop, &crop_size);
 		if (!ret) {
@@ -967,8 +1034,8 @@ static int bcm2835_isp_node_g_selection(struct file *file, void *fh,
 		/* Default (i.e. no) crop window. */
 		s->r.left = 0;
 		s->r.top = 0;
-		s->r.width = node->q_data.width;
-		s->r.height = node->q_data.height;
+		s->r.width = context->q_data.width;
+		s->r.height = context->q_data.height;
 		ret = 0;
 		break;
 	default:
@@ -1019,9 +1086,12 @@ static const struct v4l2_ioctl_ops bcm2835_isp_node_ioctl_ops = {
  */
 #define MAX_SUPPORTED_ENCODINGS 70
 
-/* Populate node->supported_fmts with the formats supported by those ports. */
-static int bcm2835_isp_get_supported_fmts(struct bcm2835_isp_node *node)
+/* Populate context->supported_fmts with the formats supported by those ports. */
+static int bcm2835_isp_get_supported_fmts(struct bcm2835_isp_node_context *context)
 {
+	const struct bcm2835_isp_media_context *mdev_context =
+		bcm2835_isp_media_context_from_dev(context);
+	struct bcm2835_isp_node *node = context->node;
 	struct bcm2835_isp_dev *dev = node_get_dev(node);
 	struct bcm2835_isp_fmt const **list;
 	unsigned int i, j, num_encodings;
@@ -1029,7 +1099,8 @@ static int bcm2835_isp_get_supported_fmts(struct bcm2835_isp_node *node)
 	u32 param_size = sizeof(fourccs);
 	int ret;
 
-	ret = vchiq_mmal_port_parameter_get(dev->mmal_instance, node->port,
+	ret = vchiq_mmal_port_parameter_get(mdev_context->mmal_instance,
+					    context->port,
 					    MMAL_PARAMETER_SUPPORTED_ENCODINGS,
 					    &fourccs, &param_size);
 
@@ -1058,7 +1129,7 @@ static int bcm2835_isp_get_supported_fmts(struct bcm2835_isp_node *node)
 			    GFP_KERNEL);
 	if (!list)
 		return -ENOMEM;
-	node->supported_fmts = list;
+	context->supported_fmts = list;
 
 	for (i = 0, j = 0; i < num_encodings; i++) {
 		const struct bcm2835_isp_fmt *fmt = get_fmt(fourccs[i]);
@@ -1068,11 +1139,137 @@ static int bcm2835_isp_get_supported_fmts(struct bcm2835_isp_node *node)
 			j++;
 		}
 	}
-	node->num_supported_fmts = j;
+	context->num_supported_fmts = j;
+
+	return 0;
+}
+
+static int bcm2835_isp_node_alloc_context(struct media_entity *entity,
+					  struct media_entity_context **ctx)
+{
+	struct video_device *vdev = media_entity_to_video_device(entity);
+	struct bcm2835_isp_node *node = bcm2835_isp_node_from_vdev(vdev);
+	struct bcm2835_isp_dev *bcm2835_isp = node->dev;
+	struct bcm2835_isp_node_context *context;
+	struct vb2_queue *q;
+	int ret;
+
+	*ctx = (struct media_entity_context *)kzalloc_obj(*context);
+	if (!*ctx)
+		return -ENOMEM;
+
+	context = (struct bcm2835_isp_node_context *)*ctx;
+	context->node = node;
+
+	video_device_init_context(vdev, &context->vdev_context);
+
+	q = &context->vdev_context.queue;
+	q->type = node->buf_type;
+	q->io_modes = VB2_MMAP | VB2_DMABUF;
+	q->drv_priv = context;
+	q->ops = &bcm2835_isp_node_queue_ops;
+	q->mem_ops = &vb2_dma_contig_memops;
+	q->buf_struct_size = sizeof(struct bcm2835_isp_buffer);
+	q->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
+	q->dev = bcm2835_isp->dev;
+	/* get V4L2 to handle node->queue locking */
+	q->lock = &context->vdev_context.queue_lock;
+
+	ret = vb2_queue_init(q);
+	if (ret < 0) {
+		dev_err(bcm2835_isp->dev, "vb2_queue_init failed\n");
+		goto err_cleanup;
+	}
+
+	return 0;
+
+err_cleanup:
+	kfree(*ctx);
+	return ret;
+}
+
+static void bcm2835_isp_node_destroy_context(struct media_entity_context *ctx)
+{
+	struct video_device_context *vdev_context =
+		container_of_const(ctx, struct video_device_context, base);
+	struct bcm2835_isp_node_context *context =
+		container_of_const(vdev_context, struct bcm2835_isp_node_context,
+				   vdev_context);
+
+	/*
+	 * context->supported_fmts.list is free'd automatically as a managed
+	 * resource.
+	 */
+	context->supported_fmts = NULL;
+	context->num_supported_fmts = 0;
+
+	vb2_queue_release(&vdev_context->queue);
+	video_device_cleanup_context(vdev_context);
+	kfree(context);
+}
+
+static int
+bcm2835_isp_node_bound_context(struct media_device_context *mdev_ctx,
+			       struct media_entity_context *ctx)
+{
+	struct bcm2835_isp_node_context *context =
+		(struct bcm2835_isp_node_context *)ctx;
+	struct bcm2835_isp_media_context *mdev_context =
+		(struct bcm2835_isp_media_context *)mdev_ctx;
+	struct bcm2835_isp_node *node = context->node;
+	bool is_rgb;
+	int ret;
+
+	switch (node->buf_type) {
+	case V4L2_BUF_TYPE_VIDEO_OUTPUT:
+		context->port = &mdev_context->component->input[node->id];
+		break;
+	case V4L2_BUF_TYPE_VIDEO_CAPTURE:
+		context->port = &mdev_context->component->output[node->id];
+		break;
+	case V4L2_BUF_TYPE_META_CAPTURE:
+		context->port = &mdev_context->component->output[node->id];
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	ret = bcm2835_isp_get_supported_fmts(context);
+	if (ret)
+		return ret;
+
+	context->q_data.fmt = get_default_format(context);
+	context->q_data.width = DEFAULT_DIM;
+	context->q_data.height = DEFAULT_DIM;
+	context->q_data.bytesperline =
+		get_bytesperline(DEFAULT_DIM, context->q_data.fmt);
+	context->q_data.sizeimage = node_is_stats(node) ?
+				 context->port->recommended_buffer.size :
+				 get_sizeimage(context->q_data.bytesperline,
+					       context->q_data.width,
+					       context->q_data.height,
+					       context->q_data.fmt);
+	context->q_data.colorspace = context->q_data.fmt->colorspace_default;
+	context->q_data.ycbcr_enc =
+		V4L2_MAP_YCBCR_ENC_DEFAULT(context->q_data.colorspace);
+	context->q_data.xfer_func =
+		V4L2_MAP_XFER_FUNC_DEFAULT(context->q_data.colorspace);
+	is_rgb = context->q_data.colorspace == V4L2_COLORSPACE_SRGB ||
+		context->q_data.colorspace == V4L2_COLORSPACE_RAW;
+	context->q_data.quantization =
+		V4L2_MAP_QUANTIZATION_DEFAULT(is_rgb,
+					      context->q_data.colorspace,
+					      context->q_data.ycbcr_enc);
 
 	return 0;
 }
 
+static const struct media_entity_operations bcm2835_isp_node_entity_ops = {
+	.alloc_context = bcm2835_isp_node_alloc_context,
+	.destroy_context = bcm2835_isp_node_destroy_context,
+	.bound = bcm2835_isp_node_bound_context,
+};
+
 /*
  * Register a device node /dev/video<N> to go along with one of the ISP's input
  * or output nodes.
@@ -1081,29 +1278,23 @@ static int bcm2835_isp_register_node(struct bcm2835_isp_dev *dev,
 				     struct bcm2835_isp_node *node, int index)
 {
 	struct video_device *vfd;
-	struct vb2_queue *queue;
-	bool is_rgb;
 	int ret;
 
 	mutex_init(&node->lock);
-	mutex_init(&node->queue_lock);
 
 	node->dev = dev;
 	vfd = &node->vfd;
-	queue = &node->queue;
-	queue->type = index_to_queue_type(index);
+	node->buf_type = index_to_queue_type(index);
+
 	/*
 	 * Setup the node type-specific params.
 	 */
-	switch (queue->type) {
+	switch (node->buf_type) {
 	case V4L2_BUF_TYPE_VIDEO_OUTPUT:
 		vfd->device_caps = V4L2_CAP_VIDEO_OUTPUT | V4L2_CAP_STREAMING;
 		node->id = index;
 		node->vfl_dir = VFL_DIR_TX;
 		node->name = "output";
-		if (node->id >= ARRAY_SIZE(dev->component->input))
-			return -EINVAL;
-		node->port = &dev->component->input[node->id];
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE:
 		vfd->device_caps = V4L2_CAP_VIDEO_CAPTURE | V4L2_CAP_STREAMING;
@@ -1111,88 +1302,44 @@ static int bcm2835_isp_register_node(struct bcm2835_isp_dev *dev,
 		node->id = index - BCM2835_ISP_NUM_OUTPUTS;
 		node->vfl_dir = VFL_DIR_RX;
 		node->name = "capture";
-		if (node->id >= ARRAY_SIZE(dev->component->output))
-			return -EINVAL;
-		node->port = &dev->component->output[node->id];
 		break;
 	case V4L2_BUF_TYPE_META_CAPTURE:
 		vfd->device_caps = V4L2_CAP_META_CAPTURE | V4L2_CAP_STREAMING;
 		node->id = index - BCM2835_ISP_NUM_OUTPUTS;
 		node->vfl_dir = VFL_DIR_RX;
 		node->name = "stats";
-		if (node->id >= ARRAY_SIZE(dev->component->output))
-			return -EINVAL;
-		node->port = &dev->component->output[node->id];
 		break;
+	default:
+		return -EINVAL;
 	}
 
-	ret = bcm2835_isp_get_supported_fmts(node);
-	if (ret)
-		return ret;
-
 	/* Initialise the video node. */
 	vfd->vfl_type	= VFL_TYPE_VIDEO;
 	vfd->fops	= &bcm2835_isp_fops;
 	vfd->ioctl_ops	= &bcm2835_isp_node_ioctl_ops;
 	vfd->minor	= -1;
 	vfd->release	= video_device_release_empty;
-	vfd->queue	= &node->queue;
 	vfd->lock	= &node->lock;
 	vfd->v4l2_dev	= &dev->v4l2_dev;
 	vfd->vfl_dir	= node->vfl_dir;
 
-	node->q_data.fmt = get_default_format(node);
-	node->q_data.width = DEFAULT_DIM;
-	node->q_data.height = DEFAULT_DIM;
-	node->q_data.bytesperline =
-		get_bytesperline(DEFAULT_DIM, node->q_data.fmt);
-	node->q_data.sizeimage = node_is_stats(node) ?
-				 node->port->recommended_buffer.size :
-				 get_sizeimage(node->q_data.bytesperline,
-					       node->q_data.width,
-					       node->q_data.height,
-					       node->q_data.fmt);
-	node->q_data.colorspace = node->q_data.fmt->colorspace_default;
-	node->q_data.ycbcr_enc =
-		V4L2_MAP_YCBCR_ENC_DEFAULT(node->q_data.colorspace);
-	node->q_data.xfer_func =
-		V4L2_MAP_XFER_FUNC_DEFAULT(node->q_data.colorspace);
-	is_rgb = node->q_data.colorspace == V4L2_COLORSPACE_SRGB ||
-		node->q_data.colorspace == V4L2_COLORSPACE_RAW;
-	node->q_data.quantization = V4L2_MAP_QUANTIZATION_DEFAULT(is_rgb,
-								  node->q_data.colorspace,
-								  node->q_data.ycbcr_enc);
-
-	queue->io_modes = VB2_MMAP | VB2_DMABUF;
-	queue->drv_priv = node;
-	queue->ops = &bcm2835_isp_node_queue_ops;
-	queue->mem_ops = &vb2_dma_contig_memops;
-	queue->buf_struct_size = sizeof(struct bcm2835_isp_buffer);
-	queue->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
-	queue->dev = dev->dev;
-	queue->lock = &node->queue_lock;
-
-	ret = vb2_queue_init(queue);
-	if (ret < 0) {
-		v4l2_err(&dev->v4l2_dev, "vb2_queue_init failed\n");
-		return ret;
-	}
-
 	/* Define the device names */
 	snprintf(vfd->name, sizeof(node->vfd.name), "%s-%s%d", BCM2835_ISP_NAME,
 		 node->name, node->id);
 
+	node->vfd.entity.ops = &bcm2835_isp_node_entity_ops;
+
 	node->pad.flags = node_is_output(node) ? MEDIA_PAD_FL_SOURCE : MEDIA_PAD_FL_SINK;
 	ret = media_entity_pads_init(&node->vfd.entity, 1, &node->pad);
 	if (ret)
-		goto queue_cleanup;
+		return ret;
 
 	ret = video_register_device(vfd, VFL_TYPE_VIDEO, video_nr);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev,
 			 "Failed to register video %s[%d] device node\n",
 			 node->name, node->id);
-		goto queue_cleanup;
+		media_entity_cleanup(&node->vfd.entity);
 	}
 
 	node->registered = true;
@@ -1203,10 +1350,6 @@ static int bcm2835_isp_register_node(struct bcm2835_isp_dev *dev,
 		 node->name, node->id, vfd->num);
 
 	return 0;
-
-queue_cleanup:
-	vb2_queue_release(&node->queue);
-	return ret;
 }
 
 /* Unregister one of the /dev/video<N> nodes associated with the ISP. */
@@ -1218,20 +1361,78 @@ static void bcm2835_unregister_node(struct bcm2835_isp_node *node)
 		 "Unregistering node %s[%d] device node /dev/video%d\n",
 		 node->name, node->id, node->vfd.num);
 
-	if (node->registered) {
+	if (node->registered)
 		video_unregister_device(&node->vfd);
-		vb2_queue_release(&node->queue);
-	}
 
-	/*
-	 * node->supported_fmts.list is free'd automatically
-	 * as a managed resource.
-	 */
-	node->supported_fmts = NULL;
-	node->num_supported_fmts = 0;
 	node->registered = false;
 }
 
+static int bcm2835_isp_media_alloc_context(struct media_device *mdev,
+					   struct media_device_context **ctx)
+{
+	struct bcm2835_isp_media_context *context;
+	int ret;
+
+	*ctx = (struct media_device_context *)kzalloc_obj(*context);
+	if (!*ctx)
+		return -ENOMEM;
+	context = (struct bcm2835_isp_media_context *)*ctx;
+
+	media_device_init_context(mdev, &context->mdev_context);
+
+	ret = vchiq_mmal_init(mdev->dev, &context->mmal_instance);
+	if (ret)
+		goto error_free_context;
+
+	ret = vchiq_mmal_component_init(context->mmal_instance, "ril.isp",
+					&context->component);
+	if (ret) {
+		dev_err(mdev->dev,
+			"%s: failed to create ril.isp component\n", __func__);
+		goto error_free_context;
+	}
+
+	if (context->component->inputs < BCM2835_ISP_NUM_OUTPUTS ||
+	    context->component->outputs < BCM2835_ISP_NUM_CAPTURES +
+					  BCM2835_ISP_NUM_METADATA) {
+		dev_err(mdev->dev,
+			"%s: ril.isp returned %d i/p (%d expected), %d o/p (%d expected) ports\n",
+			__func__, context->component->inputs,
+			BCM2835_ISP_NUM_OUTPUTS, context->component->outputs,
+			BCM2835_ISP_NUM_CAPTURES + BCM2835_ISP_NUM_METADATA);
+		ret = -EINVAL;
+		goto error_free_context;
+	}
+
+	atomic_set(&context->num_streaming, 0);
+
+	return 0;
+
+error_free_context:
+	kfree(context);
+	return ret;
+}
+
+static void bcm2835_isp_media_destroy_context(struct media_device_context *ctx)
+{
+	struct bcm2835_isp_media_context *context =
+					(struct bcm2835_isp_media_context *)ctx;
+
+	if (context->component)
+		vchiq_mmal_component_finalise(context->mmal_instance,
+					      context->component);
+
+	vchiq_mmal_finalise(context->mmal_instance);
+
+	media_device_cleanup_context(&context->mdev_context);
+	kfree(context);
+}
+
+static const struct media_device_ops bcm2835_isp_media_device_ops = {
+	.alloc_context = bcm2835_isp_media_alloc_context,
+	.destroy_context = bcm2835_isp_media_destroy_context,
+};
+
 static void media_controller_unregister(struct bcm2835_isp_dev *dev)
 {
 	v4l2_dbg(2, debug, &dev->v4l2_dev,
@@ -1332,6 +1533,8 @@ static int bcm2835_isp_init(struct vchiq_device *device,
 	strscpy(dev->mdev.model, BCM2835_ISP_NAME, sizeof(dev->mdev.model));
 	snprintf(dev->mdev.bus_info, sizeof(dev->mdev.bus_info), "platform:%s",
 		 BCM2835_ISP_NAME);
+	dev->mdev.ops = &bcm2835_isp_media_device_ops;
+	dev->mdev.flags = MEDIA_DEVICE_FL_CONTEXT;
 	media_device_init(&dev->mdev);
 
 	dev->v4l2_dev.mdev = &dev->mdev;
@@ -1340,33 +1543,6 @@ static int bcm2835_isp_init(struct vchiq_device *device,
 	if (ret)
 		return ret;
 
-	ret = vchiq_mmal_init(&device->dev, &dev->mmal_instance);
-	if (ret)
-		goto error_unregister_v4l2;
-
-	ret = vchiq_mmal_component_init(dev->mmal_instance, "ril.isp",
-					&dev->component);
-	if (ret) {
-		v4l2_err(&dev->v4l2_dev,
-			 "%s: failed to create ril.isp component\n", __func__);
-		goto error_unregister_v4l2;
-	}
-
-	if (dev->component->inputs < BCM2835_ISP_NUM_OUTPUTS ||
-	    dev->component->outputs < BCM2835_ISP_NUM_CAPTURES +
-					BCM2835_ISP_NUM_METADATA) {
-		v4l2_err(&dev->v4l2_dev,
-			 "%s: ril.isp returned %d i/p (%d expected), %d o/p (%d expected) ports\n",
-			  __func__, dev->component->inputs,
-			  BCM2835_ISP_NUM_OUTPUTS,
-			  dev->component->outputs,
-			  BCM2835_ISP_NUM_CAPTURES + BCM2835_ISP_NUM_METADATA);
-		ret = -EINVAL;
-		goto error_unregister_v4l2;
-	}
-
-	atomic_set(&dev->num_streaming, 0);
-
 	for (unsigned int i = 0; i < BCM2835_ISP_NUM_NODES; i++) {
 		struct bcm2835_isp_node *node = &dev->node[i];
 
@@ -1377,8 +1553,6 @@ static int bcm2835_isp_init(struct vchiq_device *device,
 
 	/* Register extensible params node */
 	dev->params = bcm2835_isp_params_register(&dev->v4l2_dev, dev->dev,
-						  dev->mmal_instance,
-						  &dev->component->input[0],
 						  video_nr + BCM2835_ISP_NUM_NODES);
 	if (IS_ERR(dev->params)) {
 		ret = PTR_ERR(dev->params);
@@ -1396,7 +1570,6 @@ static int bcm2835_isp_init(struct vchiq_device *device,
 error_unregister_nodes:
 	for (unsigned int i = 0; i < BCM2835_ISP_NUM_NODES; i++)
 		bcm2835_unregister_node(&dev->node[i]);
-error_unregister_v4l2:
 	v4l2_device_unregister(&dev->v4l2_dev);
 	return ret;
 }
@@ -1417,12 +1590,6 @@ static void bcm2835_isp_remove(struct vchiq_device *device)
 
 	v4l2_device_unregister(&bcm2835_isp->v4l2_dev);
 	media_controller_unregister(bcm2835_isp);
-
-	if (bcm2835_isp->component)
-		vchiq_mmal_component_finalise(bcm2835_isp->mmal_instance,
-					      bcm2835_isp->component);
-
-	vchiq_mmal_finalise(bcm2835_isp->mmal_instance);
 }
 
 static int bcm2835_isp_probe(struct vchiq_device *device)

-- 
2.56.1


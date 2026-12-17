Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501247;
	b=WsKYJf1wzWRP54zcrp7L3EaieXu7sE9Y1ZoTitGZmOaxAujHuQUejbRJ7x9EsrDtYI+w
	 4QnSOUjrVJ3YtmW78jdRsA+fou24JP0FPuIi2lOhdgRPc03nSuIPStdEuY8N4dOtL+V5W
	 Nj11a/Dn2/BoBW+YtEg9u8cM3kOse7N6jFimESIrSkAdtHgGGYNFd/UTaL9MpYKOzPUYu
	 RyiyITQUyR3Eez8mzOPVp5A/tfvmq3nRI/cBeRYq/uChivv4AP42r/wnnOaIfiuTQEMPL
	 GfA1/9SM8WI5zm1S2B9s+xy72nmW2YH3hdR3cwFHF3IFCmesaSpyTNmxdVVyI5lTOEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501247;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QvC5+0ZL3C/TanicuoLJ2LrFI+Dq5WmSJmC7OOgH6hk=;
	b=UqQaeulAXuNtL4ixtDCyDaXqkqYUB2FW5+ELuDJIbuoOQ/Y4ioxpMi4Q2qLzeTJEdZPf
	 1GYBj62ld2IvpJ3BzKV6T0usmR2earajjvoICdLUBvzzFvRcD5uUBc5SjJ+dOEQw8lXXi
	 ettRsFMyzYRW5HBTpmYPhaqtYGS+KRuQopxRBZr3HS+eEuTKaANTDduq5PgKAXRDTa0+H
	 mXmKGjBoF567B85nSVq9jr4aQ4zgYaQwQkh0StlFFLIB2ENl4zxDkZY6XT8Z5OY3+Y+o1
	 vSkZNdz1O2Srspg/RwbLYxeGU9ycdLLSQoDffBcAltV4lp0fcioJ0qDy4M6HZbYiB6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=lOBQXv3F;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58986606A681;
	Thu, 17 Dec 2026 09:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58986606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=lOBQXv3F
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 81E2E593;
	Thu, 17 Dec 2026 10:51:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501071;
	bh=PBn/bcLL5pN/IEBmJLyjhtJpcxOuB7ZOCPKtJEA8k8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=lOBQXv3FQ5MpEs3Hd+J7Z65mzNdcRyjozhCQUgvC8L9cEhnJ/ohZ+79CAc8opQFLL
	 +C5PnZ0co22/WMO2IvPVZ6mR+eaS7/O9UnvaY4h8IZvm1B3Nqq73b7Iz4UxSQNwAG8
	 sqfqFDEYZI7cMF08hArXUy3+RAuvwSa95Alvz7zY=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:36 +0100
Subject: [PATCH v3 23/24] media: bcm2835-isp: Remove support for multiple
 instances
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
Message-Id: <20261217-multicontext-v3-23-29a163b875eb@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7696;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=PBn/bcLL5pN/IEBmJLyjhtJpcxOuB7ZOCPKtJEA8k8Q=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EZb+bWZbgLCVGgDFw3fDXjj2efCORMNHEpG
 RGph2DWXbyJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxGQAKCRByNAaPFqFW
 PJ1FEACkTHNDD/rnupMhwlYGZ2NDIgIKmBAJgK4Yu7+X1an1StijZkr0ptDD54Z+5DWI/2vT1cs
 oFv4mDs2cX+SzOW4+mW9AblXSKQ+9AoB/3kO5Z1S7Wd10tET3xx60wbmDEXiqRIGLpZSaMhta7E
 /LXvva/A8ToH0zpmU8MXEaaiAmmlC7C0z50u2KxgKMOV3Pkvl1QkqNyBOgyoV7aFJLoRF6Gh9Tq
 eNUzVu+dJrP6fEZq+BCl8IvzPAfkq87VYoM/2zY77hgHeH0sEzc25X+3QAsFmc01+eWK6/7LFOC
 8WYSA32oiO58VxZLALWgmpdR0lg+csyK4r6NhNmdMeQKebk4o5XpVrWx4MyuOIUneZ4v3X114nf
 KCORm/drJLfnJHmxm5sLzfVF+giXomh2O0WdayzeuTvJZKDJbQXCYBrGeKOc8wq5BtYVpbN/Eos
 MUfrlrKruGGeMTANLDHxffvppD1N7uEfRzmTv9boLCymQCn72iKgtD+c19RVlVIFrn2Ue+zSV2U
 WHIYXkIP2iuyxy7wWxoCabNdD+I40H6agbyDXei2GpJTCE8jxLGpzhWatS9PlVYLaB9BhaY2mMU
 gMQGo2jSVoYOmWb35luaggDiOMnQnZ2YEzDb77TTy5IJ7vk8IAnHhDDFWT+G80MO4lp1kT2P2vE
 ElWh8hzkDEGSmiA==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

Remove support for multiple ISP instances in the bcm2835-isp driver.

The driver will be ported to multi-context, and a single instance has
to be registered in the system.

Remove from the driver BCM2835_ISP_NUM_INSTANCES and rework the isp
registration and removal functions.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 .../broadcom/bcm2835-isp/bcm2835-v4l2-isp.c        | 125 +++++++++------------
 1 file changed, 52 insertions(+), 73 deletions(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-v4l2-isp.c b/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-v4l2-isp.c
index cc9f4a71df5f..a35c884cc9c4 100644
--- a/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-v4l2-isp.c
+++ b/drivers/media/platform/broadcom/bcm2835-isp/bcm2835-v4l2-isp.c
@@ -23,20 +23,13 @@
 #include "bcm2835-isp-fmts.h"
 #include "bcm2835-isp-common.h"
 
-/*
- * There is no standard API today for multiplexing ISP instances, so we hardcode
- * the number of instances to 1 here. The firmware backend can work with more.
- */
-#define BCM2835_ISP_NUM_INSTANCES 1
-
 MODULE_IMPORT_NS("DMA_BUF");
 
 static unsigned int debug;
 module_param(debug, uint, 0644);
 MODULE_PARM_DESC(debug, "activates debug info");
 
-static unsigned int video_nr[BCM2835_ISP_NUM_INSTANCES] = { 13 };
-module_param_array(video_nr, uint, NULL, 0644);
+static unsigned int video_nr = 13;
 MODULE_PARM_DESC(video_nr, "base video device numbers");
 
 #define BCM2835_ISP_NAME "bcm2835-isp"
@@ -1085,7 +1078,6 @@ static int bcm2835_isp_get_supported_fmts(struct bcm2835_isp_node *node)
  * or output nodes.
  */
 static int bcm2835_isp_register_node(struct bcm2835_isp_dev *dev,
-				     unsigned int instance,
 				     struct bcm2835_isp_node *node, int index)
 {
 	struct video_device *vfd;
@@ -1195,7 +1187,7 @@ static int bcm2835_isp_register_node(struct bcm2835_isp_dev *dev,
 	if (ret)
 		goto queue_cleanup;
 
-	ret = video_register_device(vfd, VFL_TYPE_VIDEO, video_nr[instance]);
+	ret = video_register_device(vfd, VFL_TYPE_VIDEO, video_nr);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev,
 			 "Failed to register video %s[%d] device node\n",
@@ -1329,36 +1321,11 @@ static int media_controller_register(struct bcm2835_isp_dev *dev)
 	return ret;
 }
 
-static void bcm2835_isp_remove_instance(struct bcm2835_isp_dev *dev)
+static int bcm2835_isp_init(struct vchiq_device *device,
+			    struct bcm2835_isp_dev *dev)
 {
-	if (!IS_ERR_OR_NULL(dev->params))
-		bcm2835_isp_params_unregister(dev->params);
-
-	for (unsigned int i = 0; i < BCM2835_ISP_NUM_NODES; i++)
-		bcm2835_unregister_node(&dev->node[i]);
-
-	v4l2_device_unregister(&dev->v4l2_dev);
-	media_controller_unregister(dev);
-
-	if (dev->component)
-		vchiq_mmal_component_finalise(dev->mmal_instance,
-					      dev->component);
-
-	vchiq_mmal_finalise(dev->mmal_instance);
-}
-
-static int bcm2835_isp_probe_instance(struct vchiq_device *device,
-				      struct bcm2835_isp_dev **dev_int,
-				      unsigned int instance)
-{
-	struct bcm2835_isp_dev *dev;
 	int ret;
 
-	dev = devm_kzalloc(&device->dev, sizeof(*dev), GFP_KERNEL);
-	if (!dev)
-		return -ENOMEM;
-
-	*dev_int = dev;
 	dev->dev = &device->dev;
 	dev->mdev.dev = &device->dev;
 
@@ -1374,17 +1341,15 @@ static int bcm2835_isp_probe_instance(struct vchiq_device *device,
 		return ret;
 
 	ret = vchiq_mmal_init(&device->dev, &dev->mmal_instance);
-	if (ret) {
-		v4l2_device_unregister(&dev->v4l2_dev);
-		return ret;
-	}
+	if (ret)
+		goto error_unregister_v4l2;
 
 	ret = vchiq_mmal_component_init(dev->mmal_instance, "ril.isp",
 					&dev->component);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev,
 			 "%s: failed to create ril.isp component\n", __func__);
-		return ret;
+		goto error_unregister_v4l2;
 	}
 
 	if (dev->component->inputs < BCM2835_ISP_NUM_OUTPUTS ||
@@ -1396,7 +1361,8 @@ static int bcm2835_isp_probe_instance(struct vchiq_device *device,
 			  BCM2835_ISP_NUM_OUTPUTS,
 			  dev->component->outputs,
 			  BCM2835_ISP_NUM_CAPTURES + BCM2835_ISP_NUM_METADATA);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto error_unregister_v4l2;
 	}
 
 	atomic_set(&dev->num_streaming, 0);
@@ -1404,40 +1370,64 @@ static int bcm2835_isp_probe_instance(struct vchiq_device *device,
 	for (unsigned int i = 0; i < BCM2835_ISP_NUM_NODES; i++) {
 		struct bcm2835_isp_node *node = &dev->node[i];
 
-		ret = bcm2835_isp_register_node(dev, instance, node, i);
+		ret = bcm2835_isp_register_node(dev, node, i);
 		if (ret)
-			return ret;
+			goto error_unregister_nodes;
 	}
 
 	/* Register extensible params node */
 	dev->params = bcm2835_isp_params_register(&dev->v4l2_dev, dev->dev,
 						  dev->mmal_instance,
 						  &dev->component->input[0],
-						  video_nr[instance] + BCM2835_ISP_NUM_NODES);
-	if (IS_ERR(dev->params))
-		return PTR_ERR(dev->params);
+						  video_nr + BCM2835_ISP_NUM_NODES);
+	if (IS_ERR(dev->params)) {
+		ret = PTR_ERR(dev->params);
+		goto error_unregister_nodes;
+	}
 
 	ret = media_controller_register(dev);
 	if (ret)
-		return ret;
+		goto error_unregister_params;
 
 	return 0;
+
+error_unregister_params:
+	bcm2835_isp_params_unregister(dev->params);
+error_unregister_nodes:
+	for (unsigned int i = 0; i < BCM2835_ISP_NUM_NODES; i++)
+		bcm2835_unregister_node(&dev->node[i]);
+error_unregister_v4l2:
+	v4l2_device_unregister(&dev->v4l2_dev);
+	return ret;
 }
 
 static void bcm2835_isp_remove(struct vchiq_device *device)
 {
-	struct bcm2835_isp_dev **bcm2835_isp_instances;
+	struct bcm2835_isp_dev *bcm2835_isp;
 
-	bcm2835_isp_instances = vchiq_get_drvdata(device);
-	for (unsigned int i = 0; i < BCM2835_ISP_NUM_INSTANCES; i++) {
-		if (bcm2835_isp_instances[i])
-			bcm2835_isp_remove_instance(bcm2835_isp_instances[i]);
-	}
+	bcm2835_isp = vchiq_get_drvdata(device);
+	if (!bcm2835_isp)
+		return;
+
+	if (!IS_ERR_OR_NULL(bcm2835_isp->params))
+		bcm2835_isp_params_unregister(bcm2835_isp->params);
+
+	for (unsigned int i = 0; i < BCM2835_ISP_NUM_NODES; i++)
+		bcm2835_unregister_node(&bcm2835_isp->node[i]);
+
+	v4l2_device_unregister(&bcm2835_isp->v4l2_dev);
+	media_controller_unregister(bcm2835_isp);
+
+	if (bcm2835_isp->component)
+		vchiq_mmal_component_finalise(bcm2835_isp->mmal_instance,
+					      bcm2835_isp->component);
+
+	vchiq_mmal_finalise(bcm2835_isp->mmal_instance);
 }
 
 static int bcm2835_isp_probe(struct vchiq_device *device)
 {
-	struct bcm2835_isp_dev **bcm2835_isp_instances;
+	struct bcm2835_isp_dev *bcm2835_isp;
 	int ret;
 
 	ret = dma_set_mask_and_coherent(&device->dev, DMA_BIT_MASK(32));
@@ -1447,29 +1437,18 @@ static int bcm2835_isp_probe(struct vchiq_device *device)
 		return ret;
 	}
 
-	bcm2835_isp_instances = devm_kzalloc(&device->dev,
-					     sizeof(*bcm2835_isp_instances) *
-						      BCM2835_ISP_NUM_INSTANCES,
-					     GFP_KERNEL);
-	if (!bcm2835_isp_instances)
+	bcm2835_isp = devm_kzalloc_obj(&device->dev, *bcm2835_isp);
+	if (!bcm2835_isp)
 		return -ENOMEM;
 
-	vchiq_set_drvdata(device, bcm2835_isp_instances);
+	vchiq_set_drvdata(device, bcm2835_isp);
 
-	for (unsigned int i = 0; i < BCM2835_ISP_NUM_INSTANCES; i++) {
-		ret = bcm2835_isp_probe_instance(device,
-						 &bcm2835_isp_instances[i], i);
-		if (ret)
-			goto error;
-	}
+	ret = bcm2835_isp_init(device, bcm2835_isp);
+	if (ret)
+		return ret;
 
 	dev_info(&device->dev, "Loaded V4L2 %s\n", BCM2835_ISP_NAME);
 	return 0;
-
-error:
-	bcm2835_isp_remove(device);
-
-	return ret;
 }
 
 static struct vchiq_device_id device_id_table[] = {

-- 
2.56.1


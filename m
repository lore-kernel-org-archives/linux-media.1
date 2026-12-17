Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501225;
	b=aSOQU0cEnEYGuTWGDSWZk2MwTuLjo+NxJS4WifO1dpkrZY1JZqaox/P1QbmysqZRmgPI
	 t//sV6dt2vYoCXximgiDVGBfWlco2CtqqjV0mf7dk2Mkb+SF3C7X748Y3nLvUHqbCg/W3
	 zxCXmdb94IVC5galtt9S9utvGdoVrCqkF6SRDSNQ+ToTtd0g9uUaWGt5enVySG5JPviWD
	 nUxQ6gbqkISmirjI6Dv3KixQjVmhBdYUL2/XnKF26PJdVxfy82T1rYjnq/+7rqGF/maUZ
	 VonN3mUV2th7o6dQ8kklhoTKWWRlCyPurJ7b+qGMQtc9ddKRVeaUWIyTu9/GSsLgzdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501225;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BppCNg7//yIgPcGIM2fs4B+jYame/rcDbzNN9LZqboE=;
	b=FOyl9bP9mIVcnV3opLWGWS2XpMLcJV1PwbbQ5RJgTCBv0SZ6uXI1eyTgc35cAr6sIOZn
	 9kYMzSJkpLb6DOAuj8CeQaJIipgznVB+NqOQHEF2hzv75cXlrZnYFZVIOFEMn/1lkI3Gr
	 zJtZWIwVgTXj3oyXBkCjLlEs3oksFWxrlstYTsFFh0PHqfIAOjHokjD1mRh4+bEKebHIn
	 Pe77d6mP/K1BZkPi7SUu221KWdkKy9Hh8EvCFH53Myja7opTdnfMYjjgI7NonSvn+zQDP
	 pb39iw5j/Et9qisp60lgNRTa1MCx/fgbhtQdLh0Oq5+jSF4NZOWJSoFQuRQEACGmeaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=o9QWUcB5;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C011D606A32E;
	Thu, 17 Dec 2026 09:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C011D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=o9QWUcB5
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 94BE6C6A;
	Thu, 17 Dec 2026 10:50:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501045;
	bh=w71L2wGU5Gy/3vjjSYndVz8uKLeQFMQem7Y/9dIQTSw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=o9QWUcB5K/z8/8Il5LcLNNXJhVWuhu4R7MJvNn2Rp9nhwj7f+pYZUFICGqVGqfCU1
	 3OCtI0DCQkIgLMSFtllRpqSKgcg0uGkP8Jo+aqbN2WmdPEelP3gmQlklYWINaqzrO/
	 cetdamBXZb+OVrUZ4JS58EYP5uWEJIYe7FUpQ+9s=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:16 +0100
Subject: [PATCH v3 03/24] media: media-entity: Introduce
 media_entity_context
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
Message-Id: <20261217-multicontext-v3-3-29a163b875eb@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8093;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=w71L2wGU5Gy/3vjjSYndVz8uKLeQFMQem7Y/9dIQTSw=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EXXyTBekkydLk55HK4+fE6Jz4NTnnVIyJbl
 29KFisz81GJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxFwAKCRByNAaPFqFW
 PLgqEACxwhP9Lv2rO1xr7i0hQ5/9sP70brjjvxKHnmhbDV7WA+HG7exLP0T0YUbWnex0kn+Yhqc
 pDbt2SuFWA+2gOVx1tEYSFkMDuF9ey5VROWM5+hkdXTKY7sppWR08MUV5thtFnCnygn1oG2d3qy
 v+ISjS+1pr8eUz3inYn0Wk08caxw+j2XtC0gu/4yfAc9AIET7OuWKGLPrUPGhX91Cc2M2yoY5cw
 a7plbB8cbrSUmPssQzRU//7DrgVT/2bOyerbTmlAfRPxXGkb70O1v3cYc4a6QR+hDhbL9I7bpUJ
 /hT6ROi6dU5oQinD8kZsadJ0IO4iG7HImtUuDukdj9VZwYA3Ov05isWxLur9UYTT9wNxyrD1Vx0
 /qQ1i0UZelqv1k0Zb7RxAF+mskVGztfH5Wm/EhpKygfEJs2xKOrrnvIMoC3aGBBr1IhMPILtzxn
 chZzPxcVT/8uVwZOw3MYvMQ9sdSMxjr/r4AOuHvS6xaNtn+Wh8EYr81iqX+bN+UAfqo3s6Wd7MY
 EUtWXzYTyllXQTgXJUwUCgZ4igtMllEjvHyDepeqkQ7W8gZglaAEt4mbFPxQqyQv9ew2aDQDvxc
 +I33mox+P2x1Fy7303NScnOIvLFqUMfb/s89wSDLq5bHDS/RfTNrP0hTGQo+PfcADn422evI4em
 ToUf4Fri1McfVUg==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

Introduce the 'struct media_entity_context' type, which serves for
reference counting and introduce new media entity operations to
allow drivers to allocate and free a media entity context and get
notified when a context gets bound.

The newly introduced type will be used as a base type for the
device context types (video_device_context and v4l2_subdevice_context)
that will be introduced in the next patches.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 drivers/media/mc/mc-entity.c |  44 +++++++++++++++++
 include/media/media-entity.h | 111 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 155 insertions(+)

diff --git a/drivers/media/mc/mc-entity.c b/drivers/media/mc/mc-entity.c
index 7938f785e2e3..b28e1830378f 100644
--- a/drivers/media/mc/mc-entity.c
+++ b/drivers/media/mc/mc-entity.c
@@ -1682,3 +1682,47 @@ struct media_link *__media_entity_next_link(struct media_entity *entity,
 	return NULL;
 }
 EXPORT_SYMBOL_GPL(__media_entity_next_link);
+
+static void media_entity_release_context(struct kref *refcount)
+{
+	struct media_entity_context *ctx =
+		container_of(refcount, struct media_entity_context, refcount);
+
+	ctx->entity->ops->destroy_context(ctx);
+}
+
+struct media_entity_context *
+media_entity_context_get(struct media_entity_context *ctx)
+{
+	if (!ctx)
+		return ERR_PTR(-EINVAL);
+
+	kref_get(&ctx->refcount);
+
+	return ctx;
+}
+EXPORT_SYMBOL_GPL(media_entity_context_get);
+
+void media_entity_context_put(struct media_entity_context *ctx)
+{
+	if (ctx)
+		kref_put(&ctx->refcount, media_entity_release_context);
+}
+EXPORT_SYMBOL_GPL(media_entity_context_put);
+
+void media_entity_init_context(struct media_entity *entity,
+			       struct media_entity_context *ctx)
+{
+	if (!ctx)
+		return;
+
+	ctx->entity = entity;
+	kref_init(&ctx->refcount);
+	INIT_LIST_HEAD(&ctx->list);
+}
+EXPORT_SYMBOL_GPL(media_entity_init_context);
+
+void media_entity_cleanup_context(struct media_entity_context *ctx)
+{
+}
+EXPORT_SYMBOL_GPL(media_entity_cleanup_context);
diff --git a/include/media/media-entity.h b/include/media/media-entity.h
index fa393e840669..873392cf3491 100644
--- a/include/media/media-entity.h
+++ b/include/media/media-entity.h
@@ -15,11 +15,14 @@
 #include <linux/bug.h>
 #include <linux/container_of.h>
 #include <linux/fwnode.h>
+#include <linux/kref.h>
 #include <linux/list.h>
 #include <linux/media.h>
 #include <linux/minmax.h>
 #include <linux/types.h>
 
+struct media_device_context;
+
 /* Enums used internally at the media controller to represent graphs */
 
 /**
@@ -248,6 +251,34 @@ struct media_pad {
 	struct media_pipeline *pipe;
 };
 
+/**
+ * struct media_entity_context - A media entity execution context
+ * @mdev_context: The media device context this media entity is bound to.
+ *		  The field is initialized when the entity is bound to a media
+ *		  device context.
+ * @entity: The media entity this context belongs to
+ * @refcount: The kref reference counter
+ * @list: The list entry to link the entity context in the media device context
+ *
+ * This type represent the 'base class' used to implement execution context for
+ * video device contexts and subdevice contexts. Those types embeds an instance
+ * of 'struct media_entity_context' as their first member, allowing the MC core
+ * to implement type polymorphism and handle video device and subdevice contexts
+ * transparently.
+ *
+ * The main function of this type is to provide reference counting and a
+ * list_head handle for the 'derived' context types
+ *
+ * Drivers are not expected to use this type directly, but only the MC core
+ * will.
+ */
+struct media_entity_context {
+	struct media_device_context *mdev_context;
+	struct media_entity *entity;
+	struct kref refcount;
+	struct list_head list;
+};
+
 /**
  * struct media_entity_operations - Media entity operations
  * @get_fwnode_pad:	Return the pad number based on a fwnode endpoint or
@@ -269,6 +300,23 @@ struct media_pad {
  *			media_entity_has_pad_interdep().
  *			Optional: If the operation isn't implemented all pads
  *			will be considered as interdependent.
+ * @alloc_context:	Allocate a media entity context. Drivers are allowed to
+ *			sub-class the entity context type by defining a driver
+ *			specific type that embeds an instance of either a
+ *			video_device_context or subdevice_context as first
+ *			member, and allocate the size of a driver-specific type
+ *			in the implementation of this operation. Returns 0 for
+ *			success, or an error code < 0 otherwise. This operation
+ *			is mandatory for drivers that support multi-context
+ *			operations.
+ * @destroy_context:	Release a media entity context previously allocated by
+ *			the driver. This operation is mandatory for drivers that
+ *			support multi-context operations.
+ * @bound:		Callback for drivers after the media entity context
+ *			has been bound to a media device context. The callback
+ *			is useful for drivers that want to use information from
+ *			the media context they have been bound to. Returns 0
+ *			for success, or an error code < 0 otherwise. Optional.
  *
  * .. note::
  *
@@ -284,6 +332,11 @@ struct media_entity_operations {
 	int (*link_validate)(struct media_link *link);
 	bool (*has_pad_interdep)(struct media_entity *entity, unsigned int pad0,
 				 unsigned int pad1);
+	int (*alloc_context)(struct media_entity *entity,
+			     struct media_entity_context **context);
+	void (*destroy_context)(struct media_entity_context *context);
+	int (*bound)(struct media_device_context *mdev_context,
+		     struct media_entity_context *context);
 };
 
 /**
@@ -1447,3 +1500,61 @@ struct media_link *__media_entity_next_link(struct media_entity *entity,
 					     MEDIA_LNK_FL_DATA_LINK))
 
 #endif
+
+/**
+ * media_entity_context_get - Increase the media entity context reference count
+ *			      and return a reference to it
+ *
+ * @ctx: the media entity context
+ *
+ * Increase the media entity context reference count. The reference count
+ * is increased by the V4L2 core when:
+ *
+ * - a new context is allocated when bounding a media entity to a media device
+ *   context (by kref_init())
+ * - the media pipeline the context is part of starts streaming
+ *
+ * Drivers are not supposed to use this function directly but rather go through
+ * the video device and v4l2 subdevice layers.
+ */
+struct media_entity_context *
+media_entity_context_get(struct media_entity_context *ctx);
+
+/**
+ * media_entity_context_put - Decrease the media entity context reference count
+ *
+ * @ctx: the media entity context
+ *
+ * Decrease the media entity context reference count. The reference count
+ * is decreased by the V4L2 core when:
+ *
+ * - the file descriptor that refers to a bound context is closed
+ * - the media pipeline the context is part of stops streaming
+ *
+ * Drivers are not supposed to use this function directly but rather go through
+ * the video device and v4l2 subdevice layers.
+ */
+void media_entity_context_put(struct media_entity_context *ctx);
+
+/**
+ * media_entity_init_context - Initialize the media entity context
+ *
+ * @entity: the media entity this context belongs to
+ * @ctx: the media entity context
+ *
+ * Initialize the media entity context by initializing the kref reference
+ * counter. The intended caller of this function are the video device context
+ * and subdevice context initialize functions.
+ */
+void media_entity_init_context(struct media_entity *entity,
+			       struct media_entity_context *ctx);
+
+/**
+ * media_entity_cleanup_context - Cleanup the media entity context
+ *
+ * @ctx: the media entity context
+ *
+ * Cleanup the media entity context. The intended caller of this function are
+ * the video device and subdevice context cleanup functions.
+ */
+void media_entity_cleanup_context(struct media_entity_context *ctx);

-- 
2.56.1


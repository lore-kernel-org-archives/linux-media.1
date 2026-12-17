Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501243;
	b=d3yh5VYgL4kKPjswFw82xHtmaiZLTf9KW8KQHZjMakzPwwQabCWrbDzruJrGbvcOm18i
	 Fpos4SAd+IQ/iMCOHLX/doLxTcDl0qtkHHnb25MYqQXg047KaZn6MCmOw5TW88zFWFwyf
	 NWQ+AKsHJfLJr1Nh+YboqrNSUEuXhFugXKzLP05x++I4JoyxG6XHbboB97XN6zkwt1b12
	 TLEm12MU7YZDaQQ1Z7MbrXy0e3TSaX0pURfTzOGMEK1PxwL88vj3i0DAKKVBwMJzXyB7I
	 ZfAlFX6gHO0ZFH4vLM+scSB7cO6nKsNv/3SEuvaE+tLjtuRCqNLSquroy8Jck7zlQKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501243;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ew1OfpINc4eumwVppcu6XX3tGmYOP/mX4dLJKpAxjWk=;
	b=Gn7v7yoA4q4xg1LShYfzNT0/7gW7WIZf1dFAqV0X+hrHvBwQZwgJlCH5mPCXgsmz+0+c
	 8V03ogz6trgMhZysNjkds82J0PMAlXEYK7u87DQyPjUZM28niYXW+TsrufupRJTBtI+ur
	 sbeQew309/RMhec7oEchB/XzUoo1ZTDINPRlsZtyTj2Q5Znbnvm3wctlogE37JfUnRuUy
	 LxKyBnOJZ1SWhMT4BYK2Lp926UirmhieMkHFmGoMjn6UvXQHSqumJLtS5jvR1tA450NHI
	 1i1NB36vgLxrLQnwL0o1I+2fD8wfnKKeYRZugXR6gfEy+MVn/VC3NM/FUHbVWeQo2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=IUgEYjsd;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11D560A3835;
	Thu, 17 Dec 2026 09:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A11D560A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=IUgEYjsd
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 5787C1D0C;
	Thu, 17 Dec 2026 10:51:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501066;
	bh=JWufEN8Ac+RVKpJYb1SNivuqOXXjA/MMif73JeBLAAc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=IUgEYjsd52t+S1mZr4R1Q/sDkiF/eGPpZMLwW+bmIzwGmJ3s1L8C7XwpzmXLrqB5F
	 Bitw4Hfg8Brj2KbL63w5qSWAeL6QnMvVhe1rutI8dLZpV3M6kCwUGx+yxF0z6K2jgT
	 0dB2p17dw9frBiACU4BMvSOSxhmEAE9rL/8ylGvo=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:32 +0100
Subject: [PATCH v3 19/24] media: mc-entity: Add link_validate_context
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
Message-Id: <20261217-multicontext-v3-19-29a163b875eb@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3554;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=JWufEN8Ac+RVKpJYb1SNivuqOXXjA/MMif73JeBLAAc=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EZVt4kRd16bzYgYHI1VE8+YQNF4Sgxh9ezZ
 xUaMA7P4/iJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxGQAKCRByNAaPFqFW
 PMN7EACg/3Em2NpQJ05Wui7qNfxTy2dvCpYsGEKInoYNjstEW5xqDtyI0Iou4gs1NpjujAzFbsv
 qhmN8C1T2NRSG9Lxt+XV3ixn/mxrkAKTtlDz2KJtVXL7XwtMXDww2QAE2g4HJSUIbAHK5tG2kwh
 sqe0PBkwn9UBljPGWrt5YjfOU9fDk47iLa56KhhlYKrm9pAkRS2RSZuTXypAy5/0Rrzy04XV56+
 3kH2YterT5cnor4mQpGcW36dIDihU77sZbpLK53dcJIwc3mzPKa6crjrUI9TdwdMV5Ww1/yDj0j
 DJlR70vTlBiHdhyQsSKEXL4jllLHZmjtW9cXYQ4VwcY2RoWO0GDoDZi6O06154Qr2Z38bzjZOxg
 5Dte1tvq6OmE1MlfZmHtqayeXR+qAD9Z2aR+1zM93skSwDCp8I9mn74TwohlYUN6YjBLTn6934I
 bt5vl8UFwqA6hJuBH8e41kRS0cjvKNtNvkLK1V21F3QwNhZGz+FHXh3BZQl4BVb6Gyzi27ZgU63
 sReU7guwad+GiXC/XKRM1/9jFqfdwselD4VZWOMBU76qbuylTsgjWjxlY7DVSkAbv04snn8eenr
 f/NxyLJtcCr8KdJnFHIKuoNNH+6hqmkePODHskyQOlTbKkM1RLkHsdhQb2EYXYE/ptdF4duOITe
 aX+90/r1Y91FYyQ==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

Add an 'override' of the link_validate() media entity operation that
accepts a media_device_context as second argument to allow entities
to validate the link state in the provided media_device context.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 drivers/media/mc/mc-entity.c | 23 +++++++++++++++++++----
 include/media/media-entity.h |  6 ++++++
 2 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/media/mc/mc-entity.c b/drivers/media/mc/mc-entity.c
index eb94430082c2..cf413afbe9fd 100644
--- a/drivers/media/mc/mc-entity.c
+++ b/drivers/media/mc/mc-entity.c
@@ -888,6 +888,8 @@ __media_pipeline_start_context(struct media_pad *origin,
 		 * the connected sink pad to avoid duplicating checks.
 		 */
 		for_each_media_entity_data_link(entity, link) {
+			const struct media_entity_operations *ops;
+
 			/* Skip links unrelated to the current pad. */
 			if (link->sink != pad && link->source != pad)
 				continue;
@@ -906,13 +908,23 @@ __media_pipeline_start_context(struct media_pad *origin,
 			if (link->sink != pad)
 				continue;
 
-			if (!entity->ops || !entity->ops->link_validate)
+			ops = entity->ops;
+			if (!ops || (!ops->link_validate &&
+				     !ops->link_validate_context))
 				continue;
 
-			ret = entity->ops->link_validate(link);
+			if (mdev_context && ops->link_validate_context)
+				ret = ops->link_validate_context(link,
+								 mdev_context);
+			else
+				ret = entity->ops->link_validate(link);
+
 			if (ret) {
 				dev_dbg(mdev->dev,
-					"Link '%s':%u -> '%s':%u failed validation: %d\n",
+					"%sink '%s':%u -> '%s':%u failed validation: %d\n",
+					(mdev_context &&
+					 ops->link_validate_context) ?
+					"Context l" : "L",
 					link->source->entity->name,
 					link->source->index,
 					link->sink->entity->name,
@@ -921,7 +933,10 @@ __media_pipeline_start_context(struct media_pad *origin,
 			}
 
 			dev_dbg(mdev->dev,
-				"Link '%s':%u -> '%s':%u is valid\n",
+				"%sink '%s':%u -> '%s':%u is valid\n",
+				(mdev_context &&
+				 ops->link_validate_context) ?
+				"Context l" : "L",
 				link->source->entity->name,
 				link->source->index,
 				link->sink->entity->name,
diff --git a/include/media/media-entity.h b/include/media/media-entity.h
index 7ce1e95ffbc2..101d02d5b79f 100644
--- a/include/media/media-entity.h
+++ b/include/media/media-entity.h
@@ -294,6 +294,10 @@ struct media_entity_context {
  * @link_validate:	Return whether a link is valid from the entity point of
  *			view. The media_pipeline_start() function
  *			validates all links by calling this operation. Optional.
+ * @link_validate_context: Return whether a link is valid from the entity
+ *			context point of view. The
+ *			media_pipeline_start_context() function validates all
+ *			links calling this operation. Optional.
  * @has_pad_interdep:	Return whether two pads of the entity are
  *			interdependent. If two pads are interdependent they are
  *			part of the same pipeline and enabling one of the pads
@@ -334,6 +338,8 @@ struct media_entity_operations {
 			  const struct media_pad *local,
 			  const struct media_pad *remote, u32 flags);
 	int (*link_validate)(struct media_link *link);
+	int (*link_validate_context)(struct media_link *link,
+				     struct media_device_context *mdev_context);
 	bool (*has_pad_interdep)(struct media_entity *entity, unsigned int pad0,
 				 unsigned int pad1);
 	int (*alloc_context)(struct media_entity *entity,

-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501236;
	b=yzx5F1uSlyb2KDLc/PLaci1lrs6ayqq1UIht8VRtwF1SdQxFQJ28Bv7LuxjMfI76lK2Y
	 H+8WwX1pz1ipD2fjGz8bkArMCSefCynD1LePMOoPZXJlXT4jj9Z1vNSr8V83PqgsYGLhI
	 C+S6O/mX8UjoqLJ7vOKjwrPoPZsIB/P3pnwGOa/BFxoPvhfBL0FfV81ZDXq4H36n6u+2O
	 5A1bPkmNgSVujEli2lz52jIWaeumnPK/e9rmDULd83MnMXyokpDDNIRVj0aHj9NxC+e0S
	 KRJ3dKpwsqVTkn9H2XFW8tu0uyUK7KW3nAGdCwsjcl3EDndR2wmA+XxdCfL/1OX9CNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501236;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=f2mcElUmJqj4xoikDejQYvbE9/e5Z4IlXdsAPxJ7Swg=;
	b=sQPChJZzqkq8RZMWDXFVBZQxWUJWqC63ttFgVEoYezW02PQ/ikqQ1a8sRpqxcPEg6UgE
	 PqQJ7snjCgUEt2hmkbiWuM41Ilv3CbwQKPaLS5XcSzr64fEmP7rkAvzWMDzCUIYaWcRzy
	 K5n4m7DYbOwMuH+K/nLA7RbP+1UqK5m09mRx7ToD9owf2+PBqJXWfLH2d/vZ0RXDIHKU3
	 YfESUMyvru6khdqX4uLSBqweHWUkqHEj8lUaeC+dWyDMeJglnc3DakrIMjtpjUEHTl+db
	 W1LQpo6BBGZUn4QyJvAnIIXkrLDru3bmDcGeFsf+tSIvcXAsQ74tr9i9IjLwmjevNbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ITpUV0l+;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B4360A263F;
	Thu, 17 Dec 2026 09:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B4360A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ITpUV0l+
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 8CC5D232A;
	Thu, 17 Dec 2026 10:50:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501058;
	bh=CRUmnTyKM9EabBXx+Gb64S2S6TJuKdlPWGDrnaUPt1k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ITpUV0l+k7c63QinDBiraol/Ynko902utt7/Aovvfw5dyRXCoxpjgtDqUkyzXczVz
	 PggApDDbObk/v9K1+psF54LB9Le75GSOS67cdD37Rr47LXHoHROTjeka/YT82arM5m
	 P7mpaUqfrR7/FWL+//w6jWmmtunHnBslOpG6aCJ8=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:26 +0100
Subject: [PATCH v3 13/24] media: v4l2-subdv: Introduce
 VIDIOC_SUBDEV_BIND_CONTEXT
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
Message-Id: <20261217-multicontext-v3-13-29a163b875eb@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4692;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=CRUmnTyKM9EabBXx+Gb64S2S6TJuKdlPWGDrnaUPt1k=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EY0DOZA9Uo79Svf6uMbBV4FRS785R8p4rDb
 TxFl8t+BIOJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxGAAKCRByNAaPFqFW
 PJ7hEACEDsrMNcNewla0sL9o+cE5eiKV3vYnvb8PIXdjQjM6vgmFSqOcGtqM/U/agNvWyPEjZe7
 YzMEHrdbhNGHLidi8bVJMWQEilmGk2SIJZ8ykuonsqTu+YgfCpFtToMj3A7TjtM+1pEhWIB53IT
 kQ+6GSeLRIjUB7lEVNPC8dIGtdVhmDX0r7uYYea++FRb0nem9XOuIpHYuR6OpquYTDS7/sKqOVd
 uaiVjWE0jk5ieoFOmXFu6SGSb8Etpp89+dIPDW533shLaa9vgKrz5U8Q+s9xmN7/0AH2xGsnp1h
 wV9FTgL2jmFai64ZkdSSYmsc2UvF/jXNn7QFhEtjpLYg2iNGtvGmtTpZe7UUvkkMdMzwApzoRmk
 9cudpd3yMCYJwbg2rRquFpspRmiZsHgmBmQOfC0OhwHQbGgqNc7Tg/81g/nYYd2jsbTxmIQksa0
 4rP5g91jXXtsLtAkOomxlWQ3vTjK8uUeYM9R2LYJSWSEVtsW4SsEDLqe38QIZS7zhzQruCMTWyv
 Y0G4yMxf8YaoV0QxZwfKtT0maJ+wi4jKX/TUTVOpptGVeZ5Oyw2Ou6jZcKXCpKCQD9MYCCDxSQm
 KEmTpNkg0oXuHgftm63IzOmhlVL3r5Ggq8C4A54FYY+/+64O/9+2FjJlRHSi/I62hmhRKXykOQO
 d4EuenSGlNolJAw==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

Introduce a new ioctl in V4L2 subdev to allocate a subdevice context
and associate it with a media device context.

The ioctl handler calls the entity ops to let the driver allocate a
new context and initialize the subdev state there contained.

The new subdevice context is bound to the media device context
associated with the file descriptor provided by userspace as the new
ioctl argument.

The newly allocated context is stored in the v4l2_subdev_fh handle
that represent the open file handle on which the ioctl has been called.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 drivers/media/v4l2-core/v4l2-subdev.c | 61 +++++++++++++++++++++++++++++++++++
 include/uapi/linux/v4l2-subdev.h      | 11 +++++++
 2 files changed, 72 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index 2681899f0ae5..a8733566ab81 100644
--- a/drivers/media/v4l2-core/v4l2-subdev.c
+++ b/drivers/media/v4l2-core/v4l2-subdev.c
@@ -150,6 +150,8 @@ static int subdev_close(struct file *file)
 
 	if (sd->internal_ops && sd->internal_ops->close)
 		sd->internal_ops->close(sd, subdev_fh);
+	if (subdev_fh->context)
+		v4l2_subdev_context_put(subdev_fh->context);
 	module_put(subdev_fh->owner);
 	v4l2_fh_del(vfh, file);
 	v4l2_fh_exit(vfh);
@@ -697,6 +699,46 @@ static void v4l2_subdev_copy_routes(struct v4l2_subdev_routing *routing,
 	routing->num_routes = state->routing.num_routes;
 }
 
+static int subdev_do_bind_context(struct v4l2_subdev *sd,
+				  struct v4l2_subdev_context **context,
+				  struct media_device_context *mdev_context)
+{
+	static struct lock_class_key key;
+	struct v4l2_subdev_state *state;
+	int ret;
+
+	ret = sd->entity.ops->alloc_context(&sd->entity,
+					    (struct media_entity_context **)
+					    context);
+	if (ret)
+		return ret;
+
+	state = __v4l2_subdev_state_alloc(sd, "context->state->lock", &key);
+	if (IS_ERR(state)) {
+		ret = PTR_ERR(state);
+		goto err_put_context;
+	}
+	(*context)->state = state;
+
+	/*
+	 * Bind the newly created video device context to the media device
+	 * context identified by the file descriptor.
+	 */
+	ret = media_device_bind_context(mdev_context,
+					(struct media_entity_context *)
+					*context);
+	if (ret)
+		goto err_free_state;
+
+	return 0;
+
+err_free_state:
+	__v4l2_subdev_state_free((*context)->state);
+err_put_context:
+	v4l2_subdev_context_put(*context);
+	return ret;
+}
+
 static long subdev_do_ioctl(struct file *file, unsigned int cmd, void *arg,
 			    struct v4l2_subdev_state *state)
 {
@@ -1171,6 +1213,25 @@ static long subdev_do_ioctl(struct file *file, unsigned int cmd, void *arg,
 		return 0;
 	}
 
+	case VIDIOC_SUBDEV_BIND_CONTEXT: {
+		struct v4l2_subdev_bind_context *c = arg;
+		struct media_device_context *mdev_context;
+		int ret;
+
+		if (!sd->entity.ops || !sd->entity.ops->alloc_context ||
+		    !sd->entity.ops->destroy_context)
+			return -ENOTTY;
+
+		mdev_context = media_device_context_get_from_fd(c->context_fd);
+		if (!mdev_context)
+			return -EINVAL;
+
+		ret = subdev_do_bind_context(sd, &subdev_fh->context,
+					     mdev_context);
+		media_device_context_put(mdev_context);
+		return ret;
+	}
+
 	case VIDIOC_SUBDEV_G_CLIENT_CAP: {
 		struct v4l2_subdev_client_capability *client_cap = arg;
 
diff --git a/include/uapi/linux/v4l2-subdev.h b/include/uapi/linux/v4l2-subdev.h
index 2347e266cf75..6184cc0153a9 100644
--- a/include/uapi/linux/v4l2-subdev.h
+++ b/include/uapi/linux/v4l2-subdev.h
@@ -243,6 +243,16 @@ struct v4l2_subdev_routing {
 	__u32 reserved[11];
 };
 
+/**
+ * struct v4l2_subdev_bind_context - Subdev context information
+ *
+ * @context_fd: The file descriptor of the media_device instance the subdevice
+ *		has to be bound to
+ */
+struct v4l2_subdev_bind_context {
+	__u32 context_fd;
+};
+
 /*
  * The client is aware of streams. Setting this flag enables the use of 'stream'
  * fields (referring to the stream number) with various ioctls. If this is not
@@ -285,6 +295,7 @@ struct v4l2_subdev_client_capability {
 #define VIDIOC_SUBDEV_S_SELECTION		_IOWR('V', 62, struct v4l2_subdev_selection)
 #define VIDIOC_SUBDEV_G_ROUTING			_IOWR('V', 38, struct v4l2_subdev_routing)
 #define VIDIOC_SUBDEV_S_ROUTING			_IOWR('V', 39, struct v4l2_subdev_routing)
+#define VIDIOC_SUBDEV_BIND_CONTEXT		_IOWR('V', 50, struct v4l2_subdev_bind_context)
 #define VIDIOC_SUBDEV_G_CLIENT_CAP		_IOR('V',  101, struct v4l2_subdev_client_capability)
 #define VIDIOC_SUBDEV_S_CLIENT_CAP		_IOWR('V',  102, struct v4l2_subdev_client_capability)
 

-- 
2.56.1


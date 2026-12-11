Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996410;
	b=DXY/gFhhAyGyyGZZTbTQICZZAIktc5GL2f1FS3X4bK2VqaJsU4GIXqMNQxGnNcsW9GYq
	 xjwh3V1DNEPrmtRZLjhZVMqYOIeGEm0007IhRaNANxsJ3IC8pSlSHnPli+b+ZED2UOAfg
	 Bnm9PciNEoqp3JdnSo3Bao7UArAdepYOMp9rA6txXf20dSF46h0fioMOFtJ2gNA/1xfFR
	 jYFEo7uiPkAGOdXkoMaUBJambZqS/avG6p4okX4QpumeZ157jhJ3cb9DijyP6WuU6o9d7
	 6R6XRaBGCLRjBG7qFmUl2j09GtcRXLuvk4STSr0CxVqLkS2ywWtdCdCn8A6tkAjhm/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tuE2Its1FhnNiPHJLZYKGDDo0k6cFi9+0Le54uzJorI=;
	b=ZhC1J2Wrb6Yg5pC/UvjuCH9nFHO/BVmK0ZrPXs4pULa+LcPIBkJASQD6TFUdaHSl6m6/
	 iT3ibrGMB5xaTBmd0cTDqhNCt0r2YjCBm/Xek84JfYFclKseXvpcKiBxn17j5jv4n8WVX
	 cCDhet6lVEufmFDSBALijpPOMbETArTyGuMq2nC8AoKrBPccCzl5C4WQUcb6bu3qHASkN
	 0ynsG1fuBecaqD7WIIUOm6sXIMD5v41/uRoqVF30Mxh0P+ktKApcWOEVcjub8cPItB/Gd
	 CLBuAtAXU1444zRFDj95JdCBBq8TdYdfoowO6oH85JIeREEeo7YXn06C/0LHXhqB1mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIJBJ2Fb;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C9B606A335
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 13:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C9B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIJBJ2Fb
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so814359a12.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996408; x=1797601208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tuE2Its1FhnNiPHJLZYKGDDo0k6cFi9+0Le54uzJorI=;
        b=pIJBJ2FbWeBdctovmPHLThqRmb/wHW19uq2fMTlwsVdHPJfEaxvtYPLQcT9uPmFvR4
         t+iPnkmvIR5F+pT4duJwV0T75L/Alax1LE308arg0LUbhAMFk8AO2mUh67jVEXy+gCEZ
         AzpvRstVUARY5nAALmo0bXX5X0m05E1g1XzK98bsUlBA9EsZKlXb52Dbu1S57kP3B3xt
         6ccKVQ7Ac1A9ix8gK8W8tYXAcIjVHicgrsMOd25OOm2+q6k+D12YU5LgUMMq+yCKMV4w
         dVTYqUorK1GlXd4yCLmP08gMZApn03NoG7tAPQs7u0FpW90JfMnIri6AkSIuqVsKF55C
         rlTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996408; x=1797601208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tuE2Its1FhnNiPHJLZYKGDDo0k6cFi9+0Le54uzJorI=;
        b=CfDAVjV8XQ7qDYUJBniIzw7Tr47Pvzv6b0Mx90fhJzQM0YXxqHueMEDdKi9kaw3+Hz
         TpeuaOUqx4rcqsktpPZ2OLYVvbRBFpU+HLrPNvBUUA5y9t5G+xg9o2sxmNZN8Ojb2Swk
         MFZAfdHGsCr9gvi14e3hfL2t0d5LpwPxbnWZ3Iq5UEt3FvebieBaWbZeeTRMMFuX7Qtm
         0PYDKKi51GLmcu2p5oxrOXAgU6wDMDaNxY2PpUE6btZqnqjcBrxn3Y8B+drd9480Zyjr
         RhoizNIKVtIvw3bperArGGauFQwMSlT5VdsmYCffAeWHNqlljbUlb2+QL0xmZwTdJZf7
         sCqw==
X-Gm-Message-State: AB4q+uHrlhS93t6+KBe195zexxk0rxUbL4soO4+EGDyYDbaXa6wUy7LY
	Sl7PWSaSNRe0/oSnyaHEuSxDiO6CQL+vIfggr2jHZawSSEtyhuuw+WmT1ZbfRQ==
X-Gm-Gg: AZFdTZfsb4x3CkzeyDWcARzVWJPstAZhkh2rwKWP1u96y5V4eUdLuTIN00zin3M+e5Z
	LC6iVT8m+WRb2OD//DZkq14gm89Xn34L1HWBiriiJIG2jtr8BdQ83HGfnZ48nyXMzkpiTvFycpo
	6uZdm+5Y6TbShHGyaVZBdoEeIMxX8Wj9Ikj/VdWhv5EnbJdB5+2NeNKrvAUZc7X9dlH09+QHWFn
	s7GyJRZ0bT6LOpLv/hq8dX/tImHpG8TMQRtgOSRE3J/23HT7G3FK8NCsISaeYKlahj+jJtmyG5p
	KtmMWQzUWSI7yZZe8IrFhKhnL9dj3zblg3Zsj3AGXvsxbmJj6OxvfISzfv3+drRwnBhy/MNLqjC
	OqAf8HPCMCujzkuzspzIpeAGgh2/QhJIrphWwRsySbovUU+E0m+2aFTuPHU8PCefPg16W7Jkfp7
	fIEof6UK486Fp884vg1Wek0krtZZp8WXa4F/n46lQ4rRF1x4irIQzcam0ErDnMf1+O8DhMDW4gu
	ONtgA9AgiNQB7/Nq+GSVgvd7PrhY/li9J+jTFygaaOXp/TQRXjWptA/ARUZLRooNCJRbI67x3dC
	SsuDMKNgM3xurTBb9wf+2I17nU5CdaUsrDA4fyA+SvdqG9Ggg7At26YIqSccIt7ADSC0NCRosQR
	JafC5XquiCw==
X-Received: by 2002:a05:6402:4593:b0:6b7:d69a:a3d3 with SMTP id 4fb4d7f45d1cf-6c16d93d880mr1722641a12.39.1796996408517;
        Fri, 11 Dec 2026 05:40:08 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm728461a12.1.2026.12.11.05.40.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:40:08 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/1 RESEND] media: i2c: mt9m114: Add get_fwnode_pad operation for IFP
Date: Fri, 11 Dec 2026 15:38:54 +0200
Message-ID: <20261211133854.161899-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211133854.161899-1-clamor95@gmail.com>
References: <20261211133854.161899-1-clamor95@gmail.com>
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

Currently, the driver's binding exposes only one endpoint, which maps to
the IFP subdevice's SOURCE pad. This configuration causes failures for
many devices using this camera because both the DT binding and the
one-to-one pad mapping logic map the endpoint to the wrong pad. Fix this
by implementing the get_fwnode_pad operation for the IFP, which correctly
matches the endpoint to the corresponding IFP pad.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/media/i2c/mt9m114.c | 39 +++++++++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/drivers/media/i2c/mt9m114.c b/drivers/media/i2c/mt9m114.c
index c6c950d5c8f3d..583cf47aa652e 100644
--- a/drivers/media/i2c/mt9m114.c
+++ b/drivers/media/i2c/mt9m114.c
@@ -9,6 +9,7 @@
  * itself based on work from Andrew Chew <achew@nvidia.com>.
  */
 
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/errno.h>
@@ -1019,14 +1020,6 @@ static int mt9m114_stop_streaming(struct mt9m114 *sensor)
 	return ret;
 }
 
-/* -----------------------------------------------------------------------------
- * Common Subdev Operations
- */
-
-static const struct media_entity_operations mt9m114_entity_ops = {
-	.link_validate = v4l2_subdev_link_validate,
-};
-
 /* -----------------------------------------------------------------------------
  * Pixel Array Control Operations
  */
@@ -1383,6 +1376,10 @@ static const struct v4l2_subdev_internal_ops mt9m114_pa_internal_ops = {
 	.init_state = mt9m114_pa_init_state,
 };
 
+static const struct media_entity_operations mt9m114_pa_entity_ops = {
+	.link_validate = v4l2_subdev_link_validate,
+};
+
 static int mt9m114_pa_init(struct mt9m114 *sensor)
 {
 	struct v4l2_ctrl_handler *hdl = &sensor->pa.hdl;
@@ -1405,7 +1402,7 @@ static int mt9m114_pa_init(struct mt9m114 *sensor)
 
 	/* Initialize the media entity. */
 	sd->entity.function = MEDIA_ENT_F_CAM_SENSOR;
-	sd->entity.ops = &mt9m114_entity_ops;
+	sd->entity.ops = &mt9m114_pa_entity_ops;
 	pads[0].flags = MEDIA_PAD_FL_SOURCE;
 	ret = media_entity_pads_init(&sd->entity, 1, pads);
 	if (ret < 0)
@@ -2097,6 +2094,23 @@ static int mt9m114_ifp_registered(struct v4l2_subdev *sd)
 	return 0;
 }
 
+/*
+ * The IFP has only one fwnode endpoint, which corresponds to the pad
+ * linked to the PA (PA SINK), while it should be the SOURCE for the
+ * next media device in the pipe.
+ */
+static int mt9m114_ifp_get_fwnode_pad(struct media_entity *entity,
+				      struct fwnode_endpoint *endpoint)
+{
+	struct v4l2_subdev *sd = media_entity_to_v4l2_subdev(entity);
+	struct mt9m114 *sensor = ifp_to_mt9m114(sd);
+	struct fwnode_handle *fwnode = dev_fwnode(&sensor->client->dev);
+	struct fwnode_handle *ifp_ep __free(fwnode_handle) =
+		fwnode_graph_get_next_endpoint(fwnode, NULL);
+
+	return endpoint->local_fwnode == ifp_ep ? 1 : -ENXIO;
+}
+
 static const struct v4l2_subdev_video_ops mt9m114_ifp_video_ops = {
 	.s_stream = mt9m114_ifp_s_stream,
 };
@@ -2124,6 +2138,11 @@ static const struct v4l2_subdev_internal_ops mt9m114_ifp_internal_ops = {
 	.unregistered = mt9m114_ifp_unregistered,
 };
 
+static const struct media_entity_operations mt9m114_ifp_entity_ops = {
+	.link_validate = v4l2_subdev_link_validate,
+	.get_fwnode_pad = mt9m114_ifp_get_fwnode_pad,
+};
+
 static int mt9m114_ifp_init(struct mt9m114 *sensor)
 {
 	struct v4l2_subdev *sd = &sensor->ifp.sd;
@@ -2141,7 +2160,7 @@ static int mt9m114_ifp_init(struct mt9m114 *sensor)
 
 	/* Initialize the media entity. */
 	sd->entity.function = MEDIA_ENT_F_PROC_VIDEO_ISP;
-	sd->entity.ops = &mt9m114_entity_ops;
+	sd->entity.ops = &mt9m114_ifp_entity_ops;
 	pads[0].flags = MEDIA_PAD_FL_SINK;
 	pads[1].flags = MEDIA_PAD_FL_SOURCE;
 	ret = media_entity_pads_init(&sd->entity, 2, pads);
-- 
2.53.0


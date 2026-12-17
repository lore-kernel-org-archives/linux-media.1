Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501234;
	b=ZoPWxYhxjbWLLuuwOx9dGFhnfFa8BhkBpv0uRSyvZjF8WX8TfLoKCFUKcaUaUTJ00ikD
	 Y22M137MtOwpL+ecz1SjRBwzvkFjPTQyb6sY8zJb4BGHZMvZlVTcb8Y4mWiRiCQRY6IRv
	 7ficY+xBXcvptA2ZaV8oftI2N4ex2ATK457KY41uMBZF+3Qq/xaGMQquvjR3V3/1xnKSr
	 qRpOeXdwdpjHPAaszgJ7pk3i8i3uWl35dhY6qCaicaLftBiW9aPLVn0+b8yzF/TsUPbst
	 95OgnhXQkeV5Y4dNFBD/LgGaxPGbwcTHNSi6INBTJtBZqTJ21wW/tajZgy4W8LodYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501234;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CoueNlZZ8SAWWEBsGVB1jNh7lAGaX3ih9GD/UL8r+2M=;
	b=u4U1451IK0yXEqGGAuUlNer4q9MtSQUrcBvAiLeOHifddUsbxqCN+1mhzjdrNGsuluMT
	 QF4py167F/HsinsaSsy4xtmVkvDiDhB/8ZjvHtFjIqafwO0OM0cDcg4BOvN3883NWZq74
	 PGbYaqmM+fiE3dD0itxWCF/dLwWQ85F3ZdOSYJhVHm7eidYidRQruCgZH0g3HgFCNPpbt
	 4lx3ygT9/qBM0oQmfKgNN9ASnahrQE2d+1G0idt7AN34EhSoMQfl7zceRP9mL8J7Cz59T
	 zTqDs2vhUTNt/3YhSwWfNGxH/evTXBP1QKp4I7Nt59tJ5uaXCq40F4xw9kQr6LaxLxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=K6CL8UD2;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB65606A32E;
	Thu, 17 Dec 2026 09:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB65606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=K6CL8UD2
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id A0CEB2072;
	Thu, 17 Dec 2026 10:50:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501054;
	bh=I2FS7NRhZByhaWXWjTYSsMFjSBlfi8fpxIuXQpvlyfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=K6CL8UD2LWPCU7dQwe8sv+eOAxP3ATrqDk3BxL7agsL7VvBveLiZquaukY7W2sbCN
	 OYLvdAuem8cBUOEWgrQ+jHO47Sm131GhwWg9vIkRhJgPCP0WsdWCgu1l984ickE0of
	 RDcru9bLVTqp5q1lHWvE6WYMaWeQfh53pn52G1yE=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:23 +0100
Subject: [PATCH v3 10/24] media: v4l2-dev: Add
 video_device_context_from_queue()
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
Message-Id: <20261217-multicontext-v3-10-29a163b875eb@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3025;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=I2FS7NRhZByhaWXWjTYSsMFjSBlfi8fpxIuXQpvlyfY=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EYUEdY9ZvSuxadCW/jVPLYPNw013JhUxb1W
 siHnto20JuJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxGAAKCRByNAaPFqFW
 PKAdD/4mMPmbLAK+nopCpkgIEM32LWulD6OlA/FYLC2c5wrvCRGebv3b+4o3f5FlA57zIPor4ny
 vsV+eHUQm/Pc5j2Gker5zWor40jodDzN7WD5DX3NMUQ7VFabvpNxEHNAOoLUQSUi0EuwtEBuRZJ
 COduEF09pDgwrWJo94O9AyN66VYFE2kdOo7KZGf3zT7L4aXIFNnr7HN7ySbD7tZGRnj3WHgV8qF
 RnJrdOvD+Ry1abfq2W4SohYz3kUDLHsWnm7n2zgpRM4NZXSZfB33t3XQc/s464Xj2U6T1/VZNxD
 QW7eXqed06MjySv9QdJ53S00M4ft8BSUJtXOBkEec+Fsg8/xColpQ4y6ZqmDCsbTMpGjJE+5yEU
 Bs5B91hucvmnEn6Z5/15JPXC6+bkYz/hUgPFon0vAVkn9t3bGpITlwYQD+ZjZvvZM5ow8ltdxZy
 sOJsbEE5zg44+FIOgQak7p3Yomv33TKNKv6/ASQtF71QlLpmEdVRda2q1wl+S9aj1VIpFUcqFy9
 36H07Xug8cJ+iEZTWH2820x/frclER1TivGkg0qm0KVGTCXOyoHMa4fHdAmvSqEesmlW7kLfymw
 lZxsbLuY7CRgWhNhhCAr8akyagLyVg6pJ1XJRN4rztO6/uW29ExIZ1MBc/4SPNtSB7I7+E2A+yf
 fyUXVluJGn9lbaw==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

Introduce an helper function to get a video_device_context from
a videobuf2 queue.

Device drivers that support multi-context operations will receive in
their vb2_ops callbacks implementation a vb2_queue argument that is
embedded in a video device context, either a context created by binding
the video device to a media device context or the video device default
context. This helper allows those drivers to retrieve the context
the vb2_queue is embedded with.

As the intended callers of this helpers are vb2_ops callbacks
implementation, called by the videobuf2 core in response to an operation
on a file handle, the returned context is guaranteed to be valid for
the whole duration of the callback.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 include/media/v4l2-dev.h | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/include/media/v4l2-dev.h b/include/media/v4l2-dev.h
index f5a2bad2afb3..0fe8248975f2 100644
--- a/include/media/v4l2-dev.h
+++ b/include/media/v4l2-dev.h
@@ -822,6 +822,42 @@ void video_device_cleanup_context(struct video_device_context *ctx);
 struct video_device_context *
 video_device_context_from_file(struct file *filp, struct video_device *vdev);
 
+/**
+ * video_device_context_from_queue - Get a video device context associated with
+ *				     a vb2 queue
+ *
+ * @q: the videobuf2 queue
+ *
+ * Return the video device context this videobuf2 queue belongs to.
+ *
+ * Device drivers that support multi-context operations will always be provided
+ * with a device context to work with, either a context created by userspace
+ * by binding the video device to a media device context or the video device
+ * default context. The videobuf2 queue that context-aware drivers operates will
+ * always be contained in either one of those contexts.
+ *
+ * This function should be used by driver-specific callbacks implementation of
+ * the vb2_ops which receive a videobuf2 as argument. Being the vb2_ops callback
+ * called by the videobuf2 core in response to a userspace operation on an open
+ * file handle, callers of this function are guaranteed to always receive a
+ * valid context reference by this function. The reference will remain valid for
+ * the whole function scope of the vb2_ops callback that has received the
+ * videobuf2 queue as argument. Likewise, accessing the media device context
+ * from the video device context returned by this function is always safe within
+ * the same function scope.
+ *
+ * Drivers that do not support multi-context operations shall never use
+ * this function.
+ *
+ * This function does not increase the reference count of the returned video
+ * device context.
+ */
+static inline struct video_device_context *
+video_device_context_from_queue(struct vb2_queue *q)
+{
+	return container_of(q, struct video_device_context, queue);
+}
+
 #endif /* CONFIG_MEDIA_CONTROLLER */
 
 #endif /* _V4L2_DEV_H */

-- 
2.56.1


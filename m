Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501241;
	b=zmdoIcdm2a6Y9eHHDvPqbnZtbZcmBhrf3KMp/zY+kRTzeO7on/JhzKlTmtnaQgKzphiB
	 iv+i66+72hg7LpKcIQlPPeHzyzy1tMGHLHX9kPoJosBRrfaGGUAMwCgZS4Iv+5owAeLK3
	 /1zex+ETfthLPVRrzz1PQoMiP7p/YVZj4xmzrwGpw4xCIGOv4Beq++RT7U0EUVbzVTpE2
	 I+2K889Jo17IfQg7vzDeZUAl1C40JxRUPuC3fONDsugvwwHRhPJz7usnaKiLtbs+ltg6F
	 oCYOQmgW7nKs6RHRt0JdQBl4tjTsYIRtvRwftIB0Pg0mienHswxMOEPlvwynkvL4xtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501241;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oJvAHbeeXex0zDLPUwcxlCXNJPy7OSWyXbodUNLPsXY=;
	b=LwMV1LYY3pTytSftVEQGqLeGGAqpGi/c0lcFMQ3HO5LaEop19bwqp1yEfsLQ5iIshJCy
	 4cUbk37lTwhC/FxoCQ0eFWLEbzvxynngJAOB/3/F2FErkE7HaE/EkCgI1yHA6tq8ysERT
	 /i1pzIYuBJZzhbM/c5Ta7DMsbwRfJavhq0edBezkM0fTEZSMCGpZ4IM0jfyyXnFGaTMgd
	 DSXBmbTpwyrMNeJeprYS9jf372oiF0OHCSzg51SNAbLMM9PZdQCTJIw+2BD272jlF/cdD
	 NH5w/gAUFJTEJ0PZCaV+gPKauZSxli/N+O9ZTzUINeA0hgnyxuOf2rwInanWgnU2elg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=UnJBJDC8;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3A5606A6A0;
	Thu, 17 Dec 2026 09:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3A5606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=UnJBJDC8
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id B85261716;
	Thu, 17 Dec 2026 10:51:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501063;
	bh=TpfzHVA4QljoNLLq9uKUa4cvfX8yDEaF0vmvNbhPcKc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=UnJBJDC8t3tbihMzRW0d0GniAtTnomvG66oLdm6bSzRnek3tGog+ozyt5+3MnhpJl
	 pGmn/v/dNnPSjM68Wqq89B1Ge1IEipPJD1SH3aRzc8Wf1gElsoXCgViZtPaA9lGlxi
	 ZIfFiFm4OTRmLiY6p06sP4nHN/UhYX018l17YBMw=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:30 +0100
Subject: [PATCH v3 17/24] media: v4l2-subdev: Get state from context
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
Message-Id: <20261217-multicontext-v3-17-29a163b875eb@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=TpfzHVA4QljoNLLq9uKUa4cvfX8yDEaF0vmvNbhPcKc=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EZ8ae45XCI3rg1pXXLbGpdE95TCYAN5BCyg
 pZXTGt8mDCJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxGQAKCRByNAaPFqFW
 PJxZD/9Uxl4wKO+2pt1PwU3n3FBN6XDkTCGI2DvqcWoWJbpCbp/KQTy2ubUj48IMSIm2SxmPUNf
 TN3gSXFqLIK7R3jn64rzsghAj1mLDsLT2bfXv0hsZvMIjM7hgkusPuAbQARUfYQCatD+4c5DMXn
 YmT/PjnWJc0TbtZQaaiUlx8eSXrZQNRdvQckeiXQU5tpYulMsfjQBH1WMihJxw21sMkYnlbmTcf
 jf/sOFm97C28QJJdsMGfibURLjdlWpqhucLWKzEx0qR/OPwXtxEIQ+oAnqCwgFeklzvm+FZuvDa
 aXwk6sEgaLBUdYqurZ7o1GIKKCpvC8a8u3kysnFVCZnRnKIw/lCtoTawxCH0WsjNd2+bid1d/SS
 in3PSNQyYpUV1ieyS4Jt7Wr0grj5jsk5kwm2BvVHMB4EnDfYE5Zhyer1PdE9O+5Jw+gyPpikHWG
 VmU5UWlsLnx35g9dq7C+5XfMXsVClvS4kEK1KwRf/UbsQzI0c3Ev0k32hQ787YenUt5E7QIb7cB
 xEJMIh4UiRm05CaCjwl8sYHZl6mPCY+F9qR4+zt9l5rcCRBe7053bi1eHGoEFwV+duh1r/sFSna
 qTwGRw0uWxGtanOg93gM5QPoUuyTPIHzDtEirOgGkf4zBYB+IVW+okCSyBHXw2pVo9Gp2tl1zG0
 nlUXEoe7rdIfIwg==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

The V4L2 subdev ioctl handler retrieves the correct subdev
state inspecting the 'which' field of the ioctl argument.

So far the subdev state either come from the file handle in case of
V4L2_SUBDEV_FORMAT_TRY or from the active state stored in the subdev
directly in case of V4L2_SUBDEV_FORMAT_ACTIVE.

With the introduction of multi-contexts support, there will be a subdev
state associated to each bound context. If we have a valid context,
use the state from there in case of V4L2_SUBDEV_FORMAT_ACTIVE, and
default to the subdev active state in case the context is not valid.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 drivers/media/v4l2-core/v4l2-subdev.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index 3f94928098de..decee0aeb6e6 100644
--- a/drivers/media/v4l2-core/v4l2-subdev.c
+++ b/drivers/media/v4l2-core/v4l2-subdev.c
@@ -783,9 +783,20 @@ subdev_ioctl_get_state(struct v4l2_subdev *sd, struct v4l2_subdev_fh *subdev_fh,
 		break;
 	}
 
-	return which == V4L2_SUBDEV_FORMAT_TRY ?
-			     subdev_fh->state :
-			     v4l2_subdev_get_unlocked_active_state(sd);
+	/*
+	 * If which is FORMAT_TRY return the state stored in the file handle.
+	 * If a context has been allocated because the subdev has been bound
+	 * then return the state stored in the context. Otherwise default to the
+	 * subdevice active state.
+	 */
+
+	if (which == V4L2_SUBDEV_FORMAT_TRY)
+		return subdev_fh->state;
+
+	if (subdev_fh->context)
+		return v4l2_subdev_get_unlocked_active_state(subdev_fh->context);
+
+	return v4l2_subdev_get_unlocked_active_state(sd);
 }
 
 static void v4l2_subdev_copy_routes(struct v4l2_subdev_routing *routing,

-- 
2.56.1


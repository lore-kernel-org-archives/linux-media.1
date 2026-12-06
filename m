Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585486;
	b=b15OURzURoJyutBFmTlmGuov6CDuio1oWvAlsOaEFvox/GPxTVgHXQP309g4l5wJMVvU
	 b5FYvIR+KhvyaLwzXZ8A2R7lSz3h2l3lx91nxxm7GfwGi3j8s/3f5ZrEpoBH59aIf6e1u
	 lge72eWbsRAWn8gYzIRw6yGVJx52hyXyBvEcxvIcHmre7NzLnFGs/CEGJOZ76AtJHjJ/D
	 seqFeR0usFZ8NMy+tgu7UMiTfexd1J5VaiI2Nj9kg/i+BxLJWGvq+VQJ6z7UYyRcdfG6m
	 oGdTSeMaoRwnoTc5Xb38zP+sp/2bxLt45FUqnkwvPxdU2rlHkHIgD0H/uwMqByv0TNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585486;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LERRzHFl+e9Mr6iGpD3i3AmBA42HtOFyUaiUsvMeAgM=;
	b=Ugubsb3IYzYByQN5y65slQvkvuoFb0tNbfsHRQjK+snR/SsH5K6pe+XwQ18Vn8XBzMo2
	 hQ7Byh6oIWLbwwj9j7BoKn06rWR5NkpfSlVXIvBBHKrfdItAqrMz7xmgIMpEB106fGs+X
	 KB1ABTmmC9bLddfmJutZdh5ubEXy+U0IG+4X6fGUKVQ+U2LWgY4xn3L9T2i3yx00PT8u1
	 J/RWAtEOYC5aqhlBCBE+GyRh/I5wcK8rfNkm3lxA4c3hHKPBkQJovzJmDraMezLXZLQ1z
	 2BDJnIqFOUmmEVdQ6LycvCqXhOetelzMU1tW8+/Xyp/GSaPvEn6WnpcN6Jnk3rQh18w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR97qiOo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46049606A337;
	Sun,  6 Dec 2026 19:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR97qiOo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585486;
	b=L/KmGKrQeMGcy0mshUGZ4Wwf+bvhgJgRbbeVQD5wo7gpf2hpihForiyJbD6A1Eq3axmS
	 4Zj9WSkMhTpMaPM7lQfo+0HwCsqONDN2WXTCiMmEQ7/cv7PoOzpIVsWWD14kK5FVkFdCP
	 XaRfzXYiJqSFzoVOrbE+dNAX2a6M33HPUXIc5ZL1Ruawqm8dRYhI+hJ/e/RSQcJUj03wv
	 ewySt699mJ5BeMD+JsUxFCB+56jxFaGwtGsg/qFCOZj80yMksqnSWUEdN6HDzpVAFdN4U
	 vz7mZ0spksis0qgARstmnVZW5aiji2skoFsp9TiIhInm7hsHs3tcXrZgqd+sKLzonDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585486;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LERRzHFl+e9Mr6iGpD3i3AmBA42HtOFyUaiUsvMeAgM=;
	b=qNS93TEVB7LRd2T2elLY7isMpol8bRcnH4n8HWq/AT5NX2cf44iWroNdvwKjF0BTLl7B
	 cDwMHy4VzE7Kj5miYt1qCagj8nE4E3P3XYehu1EhpOUaqNLXUqEg8W7K8q+9LK0f+Isny
	 ITj3mpuAfyCGPu7KGnmTmPtliHZ2MZ6CFMauh8g9cqisVGGKy0HvAdpWciAVK6rdzxKJI
	 vhLnUanXtO3PDLSSc6E4Kud0tUqNr6fJgtaCgW0P5U5jm9k2b6UtDZ0s+ZhJScZZL9QeW
	 gLmINShrgLJjGOJLKN412UJFNZ/+VL/AH2yQawTagwx8bn9M2lRfZ3nYn/G4T94axsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 994011F0092B;
	Sun,  6 Dec 2026 19:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585486;
	bh=LERRzHFl+e9Mr6iGpD3i3AmBA42HtOFyUaiUsvMeAgM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RR97qiOosQyk70iaiS8z3Pzqs3UUL2aUcdIoX1c+wKrd/sqMQV0yxkwPcGWWcU+FU
	 52/XmMoMhJMW4DRNbj5kHtFB3QduzvhdkDk5DxSTcCb2JARDFeje6j7mgwZ5vHGih0
	 GMgQ+avOQaE77b9XRAeaX/QrB2vNgsN1M32WHPlUiem0Bv6cq4qytKYsfXukMKD0E3
	 +RLKMHEs+M+d5iCQi0XUbbcOdq8HyRhUIKx3AfvNsDVY/DP8HuK0SKtCbpFUM7WWmk
	 2qu1FwCu75G8M3GsB73AFxL/cDhgg2kUsCrSaTh33VVFbAznF6D1rbBWA7IEgz1HrX
	 Aj1TGnO07VIbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D9AC508CB;
	Sun,  6 Dec 2026 19:31:24 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:31:23 +0100
Subject: [PATCH v4 2/4] media: i2c: ov7251: use
 pm_runtime_put_autosuspend()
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
Message-Id: <20261206-ov7251-strobe-ncont-v4-2-f4562c3cf5b5@gmail.com>
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
In-Reply-To: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jacopo Mondi <jacopo@jmondi.org>, 
 Todor Tomov <todor.too@gmail.com>, Daniel Scally <djrscally@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585483; l=1610;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=avwoi5PNftvuCCK6hbFfirhWxzIg8G0e59sOUjthrO4=;
 b=0oBpysIY//47XQeKkyLGt470Q72WMb7CiEcvNb6Wab6gZiMO1N+fe+nHYGh/NFZsmhS7TfbLb
 Pbvih2Qy1U3Aaap1vXlSWTM6oQceDuc4A4Rc7tGbmS20pE9XRzdOaHV
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

ov7251_probe() configures runtime PM autosuspend with a 1000 ms delay,
but ov7251_s_ctrl() and ov7251_s_stream() call pm_runtime_put(),
immediately powering down the sensor on stream stop or control writes
instead of keeping it in software standby across the autosuspend window.

Use pm_runtime_put_autosuspend() in ov7251_s_ctrl() and
ov7251_s_stream().

Fixes: 207f4162f1c9 ("media: i2c: Add pm_runtime support to ov7251")
Tested-by: Antoine Pichot <antoine.pichot@gmail.com> # Surface Book 2 (IPU3)
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/media/i2c/ov7251.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index b3de3f727df3..fbb056274ad2 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -906,7 +906,7 @@ static int ov7251_s_ctrl(struct v4l2_ctrl *ctrl)
 		break;
 	}
 
-	pm_runtime_put(ov7251->dev);
+	pm_runtime_put_autosuspend(ov7251->dev);
 
 	return ret;
 }
@@ -1154,14 +1154,14 @@ static int ov7251_s_stream(struct v4l2_subdev *subdev, int enable)
 	} else {
 		ret = ov7251_write_reg(ov7251, OV7251_SC_MODE_SELECT,
 				       OV7251_SC_MODE_SELECT_SW_STANDBY);
-		pm_runtime_put(ov7251->dev);
+		pm_runtime_put_autosuspend(ov7251->dev);
 	}
 
 	v4l2_subdev_unlock_state(state);
 	return ret;
 
 err_power_down:
-	pm_runtime_put(ov7251->dev);
+	pm_runtime_put_autosuspend(ov7251->dev);
 	v4l2_subdev_unlock_state(state);
 	return ret;
 }

-- 
2.56.1



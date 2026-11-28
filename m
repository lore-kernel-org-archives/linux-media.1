Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795898470;
	b=4GijZXA7HfP7ICzlc9ETW1JZnFaOEndwwpeaGXQ9eXBDFWKufY0JoVx0sL1DTzpUrKbZ
	 KSMX8Tuidz0BCoyxfFOaqoxSdZbvRJQPqycW1GxqHS8widGM5azKsTbOJVRGyXWnO1hOP
	 mzu6YEay2wI7X8mrFzrj8WQZTIM54l4JA959iOLHnKE5IlxeYNssuPMcJ7nt+syq2CCGw
	 RaqCAu4yp10XLQ57QwUYMKQTUkCu0dhILAdWc4cWy6Jg0/DI1g0cESaFs0N+7Q1LEvj5i
	 4vHcoL+8E5GLPfkup9Ho1x6ejCLvPkvtJm9a5o4e9eBQJfn++4yxRE7lNAWK9pedlHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898470;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c9B+RjELAVv0+zxmwu0vYaxBr/+edjaZC50bshS1uYw=;
	b=k7m6BDWIIQMn2L+fenm8ahtgwqSG/vDD9EuJoYKkg71b5ttKh0e1vAKJDRiDOvowOfSH
	 vsLfA2vcwrCOue8ttKg+LSFKSsTKscE3/XrbUxYfbRIpPKQWOU1jdPCLY8DB6TDi8q4Ge
	 Cc6q6shONFEU4KGq3YI9U83Fauoj4S5Q/2q/tH00PASRqBzmBExGLd0k3TXYlUCUC4C/s
	 dTBaxr13frn/GaQyBpOkn1JJ9+J/esGQHYb5aXziZlilaf/j/hHXMlbnpqZa+4fJ1nvc5
	 LdMeWP3FbmKNuO422Pv36uNGz4JBuXBo5OjoysQ0j4AHPZf898iHMFrCk/9DFBA+BEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUE3aoZT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A98606A329;
	Sat, 28 Nov 2026 20:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUE3aoZT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795898470;
	b=VAy5RWDEN5fo4PksZou6QMvAYacxKojAZ2LCaJVTwyF+bG8UAQavlfFK+woNZhE/4u2M
	 f6kIZC5pl47NtPnPFgx7x0KoGwvZqTMN/wwVeZAYYe2plP0rDcJ8nm9CTGCalyv80s2PB
	 xR/CbGgmhYssXVJryv186uSIV4fUNQcxy208tszNLRRYUz+T9Wbw8QBi7sGKYZH5dXTWj
	 r5gqCbQsqijxxFC48d+gpzxb29Go9WipCAX6T0IioCKu8v+CF3vAl1F+hq6UtnHh4Yqj3
	 d1Tv/haaUfPPgXIPkBub/levbVLSaKmq10bxuY5S9TQkmu96/DOSG8R5CwruOK0w7Lw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795898470;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c9B+RjELAVv0+zxmwu0vYaxBr/+edjaZC50bshS1uYw=;
	b=QDsjE0IRz2Sv5BZWefNbnum+ZUmfLwertXH3iNJOWiVg7jdzkV1l0CCGxWSX2picR3GY
	 rh+6/61Wc+Ly2hWYVyGgyPvkWtBuckP/oPBB0EEo9d+CN/d4+cdLk9/LY/vxnPFgMIMOa
	 U16si8QFvBtfVTtJAjlFPivahoRbABBzISJULPwHUsg1UT+q0EVOyIXAAp7pi9Z8ruVAv
	 cFg/M6XAC613dh7LQ8rGxH10r5lvN9HRP0WqRHeEQXZX7ENeTEcQM3AE9lCPx7FT6zcrv
	 WAeCa4r7ScEIGQ9RXkecR0HJPTe5dN1zyH/vINSR1xbVNAJ6iuJjFEvPds+z06vwMlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9830C1F00898;
	Sat, 28 Nov 2026 20:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795898470;
	bh=c9B+RjELAVv0+zxmwu0vYaxBr/+edjaZC50bshS1uYw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TUE3aoZThbb20tn3C0g4X5/lVzHH2wK82GuY8du8Kpj78dZvUS6NRNSM+tw78EGyk
	 suMjJRx3q9X5Z1KImF1CMvPWcDn0wsLOzkavg3eXbpuNj3NCg1x52CAzzvO/pV5xI+
	 kuY/lJaX6xTCVMAFNCb7sSsarw6xKjFJ6W416DDOJy0yYhkkRriUeoCutq65C8zkLM
	 O9C4V6SM0KyfyXR44Vv2ac0POW4Wql7JqPifSRwzgPkpQawfEnUzkeff6pK3KuKuSI
	 UkARURU/09e2eNQoc1XtJOsjsK0EunVMkgmkl3vG8sZ6QUjVnFGhRS4e3HzN08VhPm
	 VRpVI5h3afxdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2A7274E234;
	Sat, 28 Nov 2026 20:41:09 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 21:41:08 +0100
Subject: [PATCH v2 2/3] media: i2c: ov7251: use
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
Message-Id: <20261128-ov7251-strobe-ncont-v2-2-9428bbb6347e@gmail.com>
References: <20261128-ov7251-strobe-ncont-v2-0-9428bbb6347e@gmail.com>
In-Reply-To: <20261128-ov7251-strobe-ncont-v2-0-9428bbb6347e@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795898468; l=1466;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=4+jnej36VRHVSIe3byc32TNoOJR7alJczgCt59RWw48=;
 b=Em4Un5+jvFYN3nCUyhL6bJmDSUdmP5lW0xlzTGMjs6vX9w7bvXpyxWrH9D2ypOyfpQn2+Yq8V
 XPpi8qL4lIuDvws1M46lpp5dX6YAJjWx2dVS2bJkj+9s4mIXB5pSkzQ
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
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/media/i2c/ov7251.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index 393260929f29..8c6e610586cd 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -905,7 +905,7 @@ static int ov7251_s_ctrl(struct v4l2_ctrl *ctrl)
 		break;
 	}
 
-	pm_runtime_put(ov7251->dev);
+	pm_runtime_put_autosuspend(ov7251->dev);
 
 	return ret;
 }
@@ -1153,14 +1153,14 @@ static int ov7251_s_stream(struct v4l2_subdev *subdev, int enable)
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
2.56.0



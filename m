Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629613;
	b=Fl+7UazcpjTRLkmnWgnGT5s0H9jurVL4vt7ZPz5w1hsL9o+8GW3Y5Ar8JFUm+s/t8yuD
	 42aMVWYJglc17Tag7sTT7tiBGJjS7GrkFHl+vJCqLLYKSFxJje94yd9H6ih2Xo8kESEie
	 RM3tQJ3Hq3w3IJU641ohZCDFpY5aqRYVgvfCj4UDa3+RwxWm7cx+hpyS8oULx8uR8T62h
	 djG4sp50/vioQ88GsTT4aPYtuxZ8hhvAcvjRNsdEHj2evU4ni2UQt9r5WLStOyN/aCVVh
	 aLHT1d4Xt+09wbF4O1NE6MmTA7pic9WhEYrWfYeXiagtxMWQGoAPjSJ9GD8yn+aoXPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629613;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LERRzHFl+e9Mr6iGpD3i3AmBA42HtOFyUaiUsvMeAgM=;
	b=hDS9FKw6ctJW7ol/rnYVIb3fwBh07nLjmH0zkI5BAr6ZGvFfa4aa+cKUGOf3kiV5Es5Q
	 NapU5A6BFN6mrQa1bVuzbwLZqV9m/LsGFt9EW74OdjdxDRBSOQq/gUgjnY/ebFzvbBS4l
	 utAbaN+vRrR25dMDEUp2gNd8UXn6QgVKennx/3Je8BKxKgbLM1NmRnun7OsFCdawh9B4U
	 Sb7ZoATE3QItRDgXoL7Fz/OTDvSp+BXiDem25+I5wIZX/GvSi+kWueSkGYevoHrqUctkV
	 SJ7Pm8VLRYU1nb3Q9i11saLwDCPpSa2lEsl16yOYBcTy+W0rTErL8Qm2jXYpZRSgZPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1OxVtkp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76183606A332;
	Mon,  7 Dec 2026 07:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1OxVtkp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796629613;
	b=mEONJWN3LfNBkr9AQVr6kbZ3llwJmInEaKI2yxgE1bzkpBruKgXQYDBJbEMsvn2taco3
	 P3nerHAg/48PbuKd+YyuSYbaO8BS5WSBvIzyqVnhvycoP/2jhI8qITWrwUTD+O4KQf5ZV
	 RFdodTdqPy6NydE0HVdNR3xqRfqvkpfoZ3oDsdeaDwR7BSOWQxcAdZHo5X4vp2/KxKdRp
	 HS4mSH5qv0w/gCDPc0b3F/d+lIYE1dZQsjXMCHFCRqZA3kdeY9aCj2OnisYysiYXFAv8p
	 Q/Ob8Aij3i223nx4vdrRvncSGekynUSdDRx2FfeilsYV/d0dsJ1SodalkDtBjVfPhgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LERRzHFl+e9Mr6iGpD3i3AmBA42HtOFyUaiUsvMeAgM=;
	b=iICuVzta8UnjJIS61HHYNRYYuhYLA01MTOhjTxoQVhGYrU5jiNX6cYa0lta6jKH6JluU
	 OpHqSI2QJ6i+/9sdRwuaYfkM5c0Z8ILgEObkotjzTVgneHO6oMWJEYPEpt5cK4GP76deP
	 eSzW5j/dI4LWd2e700UU5Ikoi41qbMvE+gh2bJZCFfk9N4ZuZmlM9AG/8kJFvyHF9yW2U
	 5JX0IhInb14zGfQyb6jQ7LoFNBlRPiezxS2RS9RRsWCAoII5RAWgY55dFcQJI3NmIWChX
	 0lws6JofUVQKRnts8YPKl4quxXTMdexcPnefai2fWwEYH/Cxvx23gw92ay+3cmtKoaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6259E1F00A10;
	Mon,  7 Dec 2026 07:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629613;
	bh=LERRzHFl+e9Mr6iGpD3i3AmBA42HtOFyUaiUsvMeAgM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J1OxVtkppnwWf6J8fCsO/AHlVpxkDvtrx3IHZMfuIE9eJmSmPPdZZgk1R6utgqPFa
	 L1dRhjAQXgTPLUjurJAPTk4+f5lLCB7zryCbKeoskhHuR/dDRDdne7Z7flxHEIz0z0
	 OhpCyYOkmhnCPedIQnsW+LBwIj3wqC1UBp1p7FRgiKc4W3OuifHW1B9Dbc/635haya
	 d6DaNiPjLz58Lkxt/5OoJuzIB6zWwuPvPfy2LollFZH1bxS2vyAw5Q5LcjRi8k7XNQ
	 ApDN3Q300PlHPwjWiLs2pVkwSpMYJ1HOG+RbQ0jaY8VIRc3OpHV76Jp0noQaCEKqRn
	 hFDppzE2jE4lg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE27350B76;
	Mon,  7 Dec 2026 07:46:51 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 08:46:51 +0100
Subject: [PATCH v5 2/3] media: i2c: ov7251: use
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
Message-Id: <20261207-ov7251-strobe-ncont-v5-2-74e17dbc55d9@gmail.com>
References: <20261207-ov7251-strobe-ncont-v5-0-74e17dbc55d9@gmail.com>
In-Reply-To: <20261207-ov7251-strobe-ncont-v5-0-74e17dbc55d9@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>, 
 Daniel Scally <djrscally@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796629610; l=1610;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=avwoi5PNftvuCCK6hbFfirhWxzIg8G0e59sOUjthrO4=;
 b=sfQb/L4q4/UVPe46vvvndzsasOpAVTxaR2WEe8qBz3w46YVPU+ABVms6E9tR/jCqEPLzMKnxp
 7z50jXcRimkCAYpo0dg0AJfmz7Da4B05OmPcWMkLXqL+jCrrIyCvWEt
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



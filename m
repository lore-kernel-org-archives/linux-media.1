Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798373477;
	b=T+mQNkucNf0OjpD4w04h3JeIwV+whDZa9FJIQPylxqiiiOoqsbmiTzgZLRWb9yhYvOWs
	 jNnAJ0lpz6aiPwwk9vIGFqODccb+YhfFayL73+Atq6dO1WW/8unQ7yAuRU4hzn2xvI8A0
	 TBbtpHXcmUCrO08juyBLS2v4b/bWmdw6Rwil5qBJhgGmi6qdbBhwpkpvz1qOLuz8bSF4p
	 dxGd06rRh5UGq/pvJa9CnJmzkRTwEq94cXSA7GjxEGjcURQAT2Tn9DWghxfZhi+Lvb5fu
	 w6i9RLrlyQ07qZTcpOLzZjYZAqHdrXR4P00LyLvuaQxbtr5RJ62yfPd/bwyl9ntyjAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373477;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=1CO08/DBtZJ0oFQ3bA1AJ1SM9F8i4ISbaU2C98KV2EI=;
	b=wPhSOrRXnW5s1qOwqsM0DNRBWVTZZsAfn9HJSVQCP7gXjxgj5CRBa4d23LNgwT4eZ4JA
	 oQU/PvjjG5+GCoCfuK/3WCiWd5rgEPJGFoAx2pDAQob/yEr18aOq3lInytE/tBNPXIbkl
	 EJnbIMtZyPiYI4UNp+aTHtmF/3+G1lCgcpu3trQYKO0B50tiay5fMhLmYnTrnsDtqLund
	 BIzn4oV1PCWiQ2S66T+E/FNkrYad61XhmiNb2MYpWDVwQVP4ORccKeLsgfT7d2SQl/NsL
	 Kz0BLIES1+2GoLJitOgXAukSG3QUa2gIHeYhyCDPL6Ad1idSfz4ktQIsZne25lMhxJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=adinetech.com;
	spf=pass smtp.mailfrom=adinetech.com;
	dkim=pass header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=gZ7P7qJF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A939F606A31A;
	Sun, 27 Dec 2026 12:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A939F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=adinetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=adinetech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=gZ7P7qJF
ARC-Seal: i=1; a=rsa-sha256; t=1798373438; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=EQU70iv4EjVe9U9DQxC2vor74yVHZv3ydHMT7Il0j/MaqVzU408BNGCICU7dDzRwYvdxiK4zBjhWjqacRLrueNDTMh7jKZ5I5pbGl7xwTtKY2skWItss3ME01kylW8DhakOD8pqaYgyjGtXKg1yC55LUCFvDi5/9m+uy3M7giqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798373438; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1CO08/DBtZJ0oFQ3bA1AJ1SM9F8i4ISbaU2C98KV2EI=; 
	b=ch8jT5YsiyXvNZduPFBNwp1MaD4lU6GU38/EoLkcb0nh7MlYE0Wq7zSNG1r7TdrWvEws+ZohKOppSU1wEP+UPPP7yhSbrV/X0GBLPQsunsmyKeBBFjoMIDPYn0IjHr5qIE3DYXH6ihtrGDQhTtTKXHYF1KEwOGbRFcBvZvm+0jY=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=adinetech.com;
	spf=pass  smtp.mailfrom=hello@adinetech.com;
	dmarc=pass header.from=<hello@adinetech.com>
DKIM-Signature: a=rsa-sha256; b=gZ7P7qJFfAvnenhMWk4J9v1DQ6q4DYQBE4jTUePr7MXu4ebrjLcDprFZYg0vqT+JMZqotmGJnA5vZy/lSW4YrzwRm2klJr1qMOr9ijIf/sHlAh91YJSeLDeA281Fg0VfP/LHwBMNkAzs1D86NDdGlvT/kfCiGozmrV6K6KyVLQ8=; c=relaxed/relaxed; s=zmail; d=adinetech.com; v=1; bh=1CO08/DBtZJ0oFQ3bA1AJ1SM9F8i4ISbaU2C98KV2EI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798373436003710.1748198605608;
	Sun, 27 Dec 2026 17:40:36 +0530 (IST)
From: Adine Vikash <hello@adinetech.com>
To: Martin Kepplinger-Novakovic <martink@posteo.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adine Vikash <hello@adinetech.com>
Subject: [PATCH 1/2] media: i2c: hi846: reset ret after pm_runtime_get_if_in_use()
Date: Sun, 27 Dec 2026 17:40:30 +0530
Message-ID: <20261227121031.66191-2-hello@adinetech.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227121031.66191-1-hello@adinetech.com>
References: <20261227121031.66191-1-hello@adinetech.com>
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
X-ZohoMailClient: External

Commit 04fc06f6dc15 ("media: hi846: fix usage of
pm_runtime_get_if_in_use()") reused 'ret' to store the return value of
pm_runtime_get_if_in_use() in hi846_set_ctrl().

When the device is active, pm_runtime_get_if_in_use() returns 1. For
V4L2_CID_EXPOSURE and V4L2_CID_VBLANK, hi846_write_reg_16() only writes
to *err on failure and never clears a positive value, causing
hi846_set_ctrl() to return 1 on success. __v4l2_ctrl_handler_setup()
treats any non-zero return as an error and aborts streaming.

Also handle negative errors other than -EAGAIN (such as -EINVAL when
runtime PM is disabled) without falling through to pm_runtime_put(),
and reset ret to 0 before executing the control switch.

Fixes: 04fc06f6dc15 ("media: hi846: fix usage of pm_runtime_get_if_in_use()")
Signed-off-by: Adine Vikash <hello@adinetech.com>
---
 drivers/media/i2c/hi846.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/hi846.c b/drivers/media/i2c/hi846.c
index 7ca899c..6a131c6 100644
--- a/drivers/media/i2c/hi846.c
+++ b/drivers/media/i2c/hi846.c
@@ -1354,8 +1354,10 @@ static int hi846_set_ctrl(struct v4l2_ctrl *ctrl)
 	}
 
 	ret = pm_runtime_get_if_in_use(&client->dev);
-	if (!ret || ret == -EAGAIN)
-		return 0;
+	if (ret <= 0)
+		return ret == -EAGAIN ? 0 : ret;
+
+	ret = 0;
 
 	switch (ctrl->id) {
 	case V4L2_CID_ANALOGUE_GAIN:
-- 
2.50.1 (Apple Git-155)


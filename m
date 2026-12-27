Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798373477;
	b=0U408ZeQlSIWRfUYSxLTj98TfBhmikbmLZQJhR8JPKu8cayoi5h6RS/2cGq7VJ8AiIkw
	 CiUXQ5XaAWNR2k/1n2UDY7VbyhRGYVquDBy/4fimyQIyDrGrzmKJgvXax3Z3CpEBdXuK7
	 PlU/kc6zwTuRWCLYP6zGzjptUdUH1b15MeRlAwiCJnNjmlZ2eT5PZQ+Mzf6r2fSn75g2Y
	 AU/3TXztLzJuCqsmCIeqKeJoHat87PlJIGXsWYml+38afHmyLYEcwqkzBmcGP3+Y0MHX+
	 RxI9BrMN6vAYTlVhFTn2ke3O2oGvEL48GFfXZ4pU5dV6cuwx8kYQgUoXjinxy+15/zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373477;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=DptzadtAYLwJmfJ1+Gq4Mf/eGMMF5yBB8DYZTdZdeQM=;
	b=tcFljvjwgapr1mvUAbpcjQRcYItvyS+p7unZPapYbds7Y+I7nrDsj7DUf4CRInoVlZ1y
	 Qx852rwwdwSGJCJHUUB7ezzkT4HQseBiXnbvqD59hJjTvLu6JLvPl/gq/chEy7m2VUOhp
	 j4S6F0ANwBs2SeHgeD45B677JVNUGnGU0T4YiwmSfjB5nGpVL8xGVqxYuynH287auKfjP
	 QVko5IvqcGk/+o2ogN/BA2ZD4zR1MbIcGpHlxXcS+J7SgghgQ2VaIhh3e5dfTif2l+apS
	 09EnDcYK7Izg5FwYz0O4O47O1+u6zFGFkfSFaijFi8e8wevENtfcHUdthXT7xlx4MLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=adinetech.com;
	spf=pass smtp.mailfrom=adinetech.com;
	dkim=pass header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=paoMqt5N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9471606A31F;
	Sun, 27 Dec 2026 12:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9471606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=adinetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=adinetech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=paoMqt5N
ARC-Seal: i=1; a=rsa-sha256; t=1798373438; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Vu9U/Zqn2FeyYrjCudzKI+lObyn3U5B26PKDqAtPWXTq3C4qAd/XBijpnHss3qowBDuWy6IfbzdRLq4z/OQfcJ9GGhFwiCPFqtZXh2VQteh1pSm6Au9520rHU+y1fZQ4c7jgJxKHFUMZ/wA2rfPuNOX+Dnt1VoL2KZqyE4fO7jM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798373438; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=DptzadtAYLwJmfJ1+Gq4Mf/eGMMF5yBB8DYZTdZdeQM=; 
	b=bA6KpClKVSTYteYSN6Q3Cl2vspgxD5NuikjebRSkdwVnmtzvB6UmMSHHFTnnh17IIT8obpet+HuDmHtTxqq382B3KAtrl1dhnLfO1bn2NczCLxKHAqUHD6ids78WR+hcnSLI6dN9MVDjnKHB+CGAQ2VfnEW45gYoiVCoO5pV+Ug=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=adinetech.com;
	spf=pass  smtp.mailfrom=hello@adinetech.com;
	dmarc=pass header.from=<hello@adinetech.com>
DKIM-Signature: a=rsa-sha256; b=paoMqt5NJFPwhEziIboz8W5DNogB2Q8TKcNMBkDNP+xurqT7mQGv+V8cW8Zl/lWEvuwHkDtBbl+fjhADIDXAKrCbm+44EslMt6x+kt/AbUkBzFuz2dW9Tx0OPbszsBbutFp631aUjZpHjt2OUPhzWmSiOr2R0jKm7nhORHty+HY=; c=relaxed/relaxed; s=zmail; d=adinetech.com; v=1; bh=DptzadtAYLwJmfJ1+Gq4Mf/eGMMF5yBB8DYZTdZdeQM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798373436698352.85539549615464;
	Sun, 27 Dec 2026 17:40:36 +0530 (IST)
From: Adine Vikash <hello@adinetech.com>
To: Martin Kepplinger-Novakovic <martink@posteo.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adine Vikash <hello@adinetech.com>
Subject: [PATCH 2/2] media: i2c: hi846: check lane table of the newly selected mode
Date: Sun, 27 Dec 2026 17:40:31 +0530
Message-ID: <20261227121031.66191-3-hello@adinetech.com>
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

hi846_set_format() validates the 2-lane/4-lane register list against
hi846->cur_mode before calling v4l2_find_nearest_size() to pick the
requested mode.

Because probe initializes cur_mode to supported_modes[0] (640x480),
which only has a 2-lane register list, 4-lane users always fail with
-EINVAL and can never switch to a 4-lane mode.

Look up the target mode into a local variable first and validate its
lane register list before updating hi846->fmt and hi846->cur_mode.

Fixes: e8c0882685f9 ("media: i2c: add driver for the SK Hynix Hi-846 8M pixel camera")
Signed-off-by: Adine Vikash <hello@adinetech.com>
---
 drivers/media/i2c/hi846.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/media/i2c/hi846.c b/drivers/media/i2c/hi846.c
index 6a131c6..8a17ca9 100644
--- a/drivers/media/i2c/hi846.c
+++ b/drivers/media/i2c/hi846.c
@@ -1698,6 +1698,7 @@ static int hi846_set_format(struct v4l2_subdev *sd,
 	struct v4l2_mbus_framefmt *mf = &format->format;
 	struct i2c_client *client = v4l2_get_subdevdata(sd);
 	const struct hi846_datafmt *fmt = hi846_find_datafmt(mf->code);
+	const struct hi846_mode *mode;
 	u32 tgt_fps;
 	s32 vblank_def, h_blank;
 
@@ -1712,14 +1713,18 @@ static int hi846_set_format(struct v4l2_subdev *sd,
 		return 0;
 	}
 
+	mode = v4l2_find_nearest_size(supported_modes,
+				      ARRAY_SIZE(supported_modes),
+				      width, height, mf->width, mf->height);
+
 	if (hi846->nr_lanes == 2) {
-		if (!hi846->cur_mode->reg_list_2lane.num_of_regs) {
+		if (!mode->reg_list_2lane.num_of_regs) {
 			dev_err(&client->dev,
 				"this mode is not supported for 2 lanes\n");
 			return -EINVAL;
 		}
 	} else {
-		if (!hi846->cur_mode->reg_list_4lane.num_of_regs) {
+		if (!mode->reg_list_4lane.num_of_regs) {
 			dev_err(&client->dev,
 				"this mode is not supported for 4 lanes\n");
 			return -EINVAL;
@@ -1734,11 +1739,7 @@ static int hi846_set_format(struct v4l2_subdev *sd,
 	}
 
 	hi846->fmt = fmt;
-
-	hi846->cur_mode =
-		v4l2_find_nearest_size(supported_modes,
-				       ARRAY_SIZE(supported_modes),
-				       width, height, mf->width, mf->height);
+	hi846->cur_mode = mode;
 	dev_dbg(&client->dev, "%s: found mode: %dx%d\n", __func__,
 		hi846->cur_mode->width, hi846->cur_mode->height);
 
-- 
2.50.1 (Apple Git-155)


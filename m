Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796901819;
	b=IJjiqhBAcrCxbNMwF/hsWIdnQvQXo2ZtST2g5qUik3tLuXsQXRGWbC6YgY1p3hbrvrpa
	 NaJoS+ytuBulFs4xnWWbdKKzQppMhleUYag0eMYfEna0nnuA7LakKwR5tEZ7624CNJ4fi
	 6sQES8W3LRD+QO4prPIG8yw57PRoCmLMd1sX1HbnW/IbHVr99qFK8h3yjKueTGE/zNJXm
	 1LEEdcIy3nLwnWUWxDyYIgOSRCu9pRBdAuAJJDWrKyfqN5OS5ivO0BTfaM85cUuJiQ2vs
	 yIo2lq0kuVWXouTeqwaXfzpoJ3V0omuUDdmB525frkaNbH2ojKKm2jvhGuumEKhv1Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901819;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hkZYBlcdj1LpKfRr3RKGyT8/8vmPLalBVVT1Af2/mFY=;
	b=stJ8Lw/Z1OoIibgdil33cWnpDGteinxksUmEMqZlVC+1hzIbyo94ccd9r8UBWODb1SQs
	 Ri8ABnf50DgFypKjOTrOWhP2UXfK/o3/YeTyWowEfhPnNF7GkcTRRPf3tb1P6cqrVfdk8
	 FBUp08u94SWr3UsxZJhdvIQO8V7AtXQlS3T4B911d0Qx+p1w75SF88gr/d83lO/g84Shi
	 8/A5ES171zK58PkDBooIF9Xxg0DCqSOBUzwMoImQMRyzeGF0B1xpG1C8VSca0JXLMQWUP
	 oviX2KORxCvvZmkTULlmKbu6ex0sgrBqz0MaihEcnyl0AtFy+62tNc52P1OlEqsdq9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpuJVfnC;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1783606A684;
	Thu, 10 Dec 2026 11:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpuJVfnC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901818;
	b=YU5FmDT+KHVCfshielFKXGd/n2L4/ZtavIZ2Qo1KVFRbaRWyU018eRoZEZnlBvs7bDr4
	 JZN7LpRKzzyCPep5sROrU56oTOwFh0fddqCjVRAqWt1dFmvDCl5qPxOyYKVM6Yy4wcR7m
	 +MCAFECy+IqoQXXrcAqLip3bHOybhaRaEfLSIwgZNTbZVY6fJTpv8AV9ybcwL3GT6fN/X
	 PCB5pg5YdyNKJknLb4Ajm20AkPNcrJravTxco5XjII9lr4KQff/HjjcYjFYAjSaygCdln
	 Vj0r3jDD+iQ6i9Htk6HAV8egA7frxGF6wPFQQYQyK+tYhCSLlSXj6dTVXrK92h5R8Ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901818;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hkZYBlcdj1LpKfRr3RKGyT8/8vmPLalBVVT1Af2/mFY=;
	b=oRnQCXULyPa7NWn6Y0zuYNP4OkGYy3i9JZ3CP9cjwuJQvOCvL3UeHHyzYVn1Q5jYW/M7
	 uwMRWGNVv0kQbR4aIXtJGaYpaxXK9pATrh37S+7tatQ51ZayccT3Hp0gHy44GWncIY9Mh
	 +6DVvpzcExC+BbgLxvD4F07oxnyV8NXns0bEDhtUwIR6nNpNVHm+YUNl5uD5CpT7M4j4Z
	 wVOYviFR4wlM+AQphD4q4R9U6AVYqXiQUIuuQufh6O1mmRl0ChD35oiYHP4OoBMG7kVem
	 h695oZONKD36KNNZLx1cKI+Zg6S2hjGEqkqHcukoZZKUHZIWR2mn4iPXj0cNldH+YwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 12AE61F00936;
	Thu, 10 Dec 2026 11:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901818;
	bh=hkZYBlcdj1LpKfRr3RKGyT8/8vmPLalBVVT1Af2/mFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EpuJVfnCPjVJuaxKj9+ORdZqD6qGpZFGieNZCpBJ8dZHW14n9FV8/x0rO56PgIHZ1
	 LOhT4ROc+GWLSiky7KUjaA4UQucqbKIowvGK/W4CP4rMfMAbcWSQs0GasJDHATtpyk
	 Tf6MKEFCgcbR/sZj06dc4WuT7JSnR4FieK1K4ivnwp26VSks8qU3TxbKLm76s2F+Vf
	 Of7UwP9HXmrxtnOWoC+aGa9MYexZxHrtdkUYjQWeRym4Gw837ZiBzpqT/0kk76khec
	 V1TD3K38fay6/4Rp2Sz6WUjnlRw+ZdA243WAXhLWXg+6RR9ogTTljKs6y7VrLTf+w2
	 3r3P0wtrBRlRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BEDC51F6D;
	Thu, 10 Dec 2026 11:23:37 +0000 (UTC)
From: Daniel Scheller via B4 Relay <devnull+d.scheller.gmx.net@kernel.org>
Date: Thu, 10 Dec 2026 12:23:26 +0100
Subject: [PATCH 5/6] media: dvb-frontends: mxl5xx: Report FW state only on
 FW failure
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
Message-Id: <20261210-mxl5xx-improvements-v1-5-c4443f31b5ef@gmx.net>
References: <20261210-mxl5xx-improvements-v1-0-c4443f31b5ef@gmx.net>
In-Reply-To: <20261210-mxl5xx-improvements-v1-0-c4443f31b5ef@gmx.net>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Daniel Scheller <d.scheller@gmx.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901815; l=1260;
 i=d.scheller@gmx.net; s=20261129; h=from:subject:message-id;
 bh=VzE0uYVBDLmdcrIvIocQlks6BSZCVxGmcT35HT7w06E=;
 b=xNXR/vYKIB0XAaqdvZ1xPgP6/lP5AG/Q/lESaJ/Gjmz4NClPWfRpuMONO+oP2Tm/Yrv3Ij/P7
 qaKAt6e7/XMAMn+TTY7VjqeLLkWwoTXmZkFaR8m+HQBI6wtL3w414Yl
X-Developer-Key: i=d.scheller@gmx.net; a=ed25519;
 pk=2LcH+xQ4VWOYJQT3ZdSU/QHVsQ0fbgmqrzjNQvHryDw=
X-Endpoint-Received: by B4 Relay for d.scheller@gmx.net/20261129 with
 auth_id=1685
X-Original-From: Daniel Scheller <d.scheller@gmx.net>
Reply-To: d.scheller@gmx.net
Content-Transfer-Encoding: 7bit

From: Daniel Scheller <d.scheller@gmx.net>

Remove the informational message printed when the Hydra firmware is running
successfully. Instead, log a warning when the firmware check indicates that
the firmware is not running.

Fixes: 3c4e04153f9a ("media: dvb-frontends: MaxLinear MxL5xx DVB-S/S2 tuner-demodulator driver")
Signed-off-by: Daniel Scheller <d.scheller@gmx.net>
---
 drivers/media/dvb-frontends/mxl5xx.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/media/dvb-frontends/mxl5xx.c b/drivers/media/dvb-frontends/mxl5xx.c
index 6d7e611a56fa..95fac6f9b644 100644
--- a/drivers/media/dvb-frontends/mxl5xx.c
+++ b/drivers/media/dvb-frontends/mxl5xx.c
@@ -325,8 +325,11 @@ static int firmware_is_alive(struct mxl *state)
 	msleep(20);
 	if (read_register(state, HYDRA_HEAR_BEAT, &hb1))
 		return 0;
-	if (hb1 == hb0)
+	if (hb1 == hb0) {
+		dev_warn(state->i2cdev, "Hydra FW not running!\n");
 		return 0;
+	}
+
 	return 1;
 }
 
@@ -1012,8 +1015,6 @@ static int firmware_download(struct mxl *state, u8 *mbin, u32 mbin_len)
 	if (!firmware_is_alive(state))
 		return -1;
 
-	dev_info(state->i2cdev, "Hydra FW alive. Hail!\n");
-
 	/* sometimes register values are wrong shortly
 	 * after first heart beats
 	 */

-- 
2.56.1



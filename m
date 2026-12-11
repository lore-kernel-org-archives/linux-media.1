Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998417;
	b=ngMOzpuWnBCELjpNvVSzT/jcxd7gOXYgmL8Hl6gfzkUWSLaPPRw3pmfdsVXUVm93geFz
	 CW5zmxs9hJEr/Wyaw0eUC3UbS7j/OXjPK9P8XHdZv34uswSUXTHbrohvkd4mGU208q4e4
	 1abeFjhPPgKjx1Jq8ej8o6n1G+aN35nwqOVZ33e8NuwLlIJv5lssJBBFSXcdlMSJTokUz
	 mxSDA7QmRNmbJOCHgebc6kmK/MfIBsGpKGLXNGqHqOxmAJPylnFrCQXI/xmgHZ3UkEdD3
	 h+FaMonCLe19BP6YLv9YMClHeYu/ytCZ7HbVhfiLH3dt8G8WX/tV9DbuC7d2oP0lB3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998417;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QBjSq7MlpjmnCxzpSln8F2LpdaZvJ4vv+4GcoKlqqdM=;
	b=fkRtM+cOdc0EQ3ThLXb/xHg/NqKWo6Q3NkIEaJRtYXtatFjM3XYsioEUOuraKynR9b7e
	 e3Bgl1ik1wMv4Xc86BJyFywmxVspz8krjtKATecf70g1+LlH1+3E+tKRuttm2bD0W9d6g
	 28CkuKw1Rx+ap2ooljigkJNy1WWdHMeMKEhgac6GLxlbKkDd5prlQYwyttHizysG1naH2
	 oPaLW3VXVeUTQins/CvaaM68z8+M+PcAu2zSAaHL8zIWyIKujl9wHoizBM9/tQcnPmvQH
	 EP4A2FkWvCm1Np27YFwKaF3hi4ZBsMSVXQAKrv7I/0QmluLX4MQcktYc2PAbi/HwZfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGgZ98wd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51FA606A339;
	Fri, 11 Dec 2026 14:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGgZ98wd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796998417;
	b=dRhxShzqlEfaokKpdgui5fpfm2+OhWPXBNAdDiCnHo3Dxa3et2wDgBe+Yh9ra5lZg4Ni
	 b3o8/Del5cbaaqr+j69DZFcAHNOjYGxOdXHuGzzVA9SDdOxX9oVsPlHuADJYOn5JYVEeg
	 JQrz2RHdSQcmUbJ4KycnEOUM1Vg9b7sElO+A/ZpxE/ZDnTJR+F83Z4yVASa+/w+CUOj2O
	 yRw5U5dLfYbca/YW8j+3kCNvN3mq5lQ8m0aZfDN0LK5PvvorJuV5DiqmGEh1CyWe+QsKq
	 Jy6EL/9jbbXvSFAdCiLjE1u03LjAmHSYusr/xGTSyx/iKJ6dRoxo9E3qiEUjR5DtaQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796998417;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QBjSq7MlpjmnCxzpSln8F2LpdaZvJ4vv+4GcoKlqqdM=;
	b=2RbL75ywP00Os/8gZhT1W1Ehc5W8VsMqG6XNyLZgEQz0YN+XjD9KVrPjAAWaioowwGRf
	 3DelIWiwFUZfSbvLsaJ9JgFzZow60MHAQwrWuJEfRyIoXFIInAuFoFKL9k6txe0+FyPrQ
	 pfwpVhY0TSzzeZOV6cgUBZTK6i4Mq0PA0NrZbVb8mSrMvMgaNwEQKFKH3ZFgwIJO8VKqg
	 Zf5wMOwgt9W6zXdh94A4NKHXKsbhPE+ZKHCpUQIoKPT2Jc1VdcSWzERS2FK0/3Lefb40G
	 McpbXukdKj14vdsgnUQ7Hh2i4t7+oQxO+2jiVkrLYUWis2Bn+/gt2ksJdua2jbudmIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B98A21F00A04;
	Fri, 11 Dec 2026 14:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998417;
	bh=QBjSq7MlpjmnCxzpSln8F2LpdaZvJ4vv+4GcoKlqqdM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oGgZ98wdkxCR4/b18fiPfNI4mXSFAX9bLBGgb9dZtz+CthNeyNL3rO3l4Cf4yrID7
	 rie/RecQkKQW4cUF0T4caR0JUnVc1teno60jxveqJSiIEDbdybmPFxBf2Z7gzgIZy8
	 kG2sRHHcQSD2W5FRSsTdLil1Fq+1zwNNUT9tJWTvj7qxLayc09BoT0UP1uD9jKgELy
	 XFbgU/33UkrWslhy3kqEza6LOaSeNgwo48qnAiG+Uoc0ru0hhu+2hF5aMIjtWgjflh
	 b7sonhDNTcHPqVJxAZRTkFoCbij62V1Q21BFzuAdarSsDxqR7aUxFW+W6o0o3F1CwX
	 OjZAAYCnK31LA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A4735286C;
	Fri, 11 Dec 2026 14:13:36 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 14:13:35 +0000
Subject: [PATCH 2/5] media: m88ds3103: Unregister the I2C client if attach
 fails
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
Message-Id: <20261211-dvb-attach-v1-2-56d466a96351@gmail.com>
References: <20261211-dvb-attach-v1-0-56d466a96351@gmail.com>
In-Reply-To: <20261211-dvb-attach-v1-0-56d466a96351@gmail.com>
To: mchehab@kernel.org, hverkuil+cisco@kernel.org
Cc: crope@iki.fi, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998414; l=1741;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=nezN8eJdomJXnML406NXTvnOdiHMGpKmCHNJQLf+MVM=;
 b=p4PpJHr0Wp7/T5+TyLoalwpDSpsjA6TWgSwI0ylJnH4X6VM8Lg1q42/+Ryh3IfqIUIz1n9n3H
 eX9Ivb71qdaBcvAR/pVNuqeoxsJdT/xDJ7Q+3oknmzvm6wvg30zO7CH
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

m88ds3103_attach() creates an I2C client with i2c_new_client_device()
and expects m88ds3103_probe() to bind to it. If the probe fails, for
example because the chip ID read fails, i2c_client_has_driver() is false
and the function returns NULL. The client device remains registered
after attach fails, but the normal release path is not reached, because
m88ds3103_release() is only called through a frontend that was never
returned. The client stays until the I2C adapter is removed.

Unregister the client before returning NULL. i2c_unregister_device()
handles an error pointer, so this also covers a failed
i2c_new_client_device().

Found with a static analysis tool and checked by hand.

Fixes: f01919e8f54f ("[media] m88ds3103: add I2C client binding")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/media/dvb-frontends/m88ds3103.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/dvb-frontends/m88ds3103.c b/drivers/media/dvb-frontends/m88ds3103.c
index d79b88848a8c..db930c71ba0a 100644
--- a/drivers/media/dvb-frontends/m88ds3103.c
+++ b/drivers/media/dvb-frontends/m88ds3103.c
@@ -1967,8 +1967,10 @@ struct dvb_frontend *m88ds3103_attach(const struct m88ds3103_config *cfg,
 	board_info.addr = cfg->i2c_addr;
 	board_info.platform_data = &pdata;
 	client = i2c_new_client_device(i2c, &board_info);
-	if (!i2c_client_has_driver(client))
+	if (!i2c_client_has_driver(client)) {
+		i2c_unregister_device(client);
 		return NULL;
+	}
 
 	*tuner_i2c_adapter = pdata.get_i2c_adapter(client);
 	return pdata.get_dvb_frontend(client);

-- 
2.34.1



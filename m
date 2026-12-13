Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148065;
	b=HInRRHTPPenA8PVb+Aq2J6/i9lAgZHpWrF97WSU5EacJKe9Tlgl0/ArzORXLOQaCeMXQ
	 PwleHO9jHsciyQoIT0UPnokEuN2NqL6Su8+FbCUkv6C+Cx23iqh8B4BYzV3vU/l/gS9TO
	 zjgfCROPSe1Ek3lIwcMrQqF8XBu9061UFzTVpjyxSOnonHF3G2kM4zhYFOnlviO3BiQGT
	 bAS8J5eMxIrTeqPrGWkBh2S2m+hOx3A/wcxfeULy1++JCpBLELsCCaAI/q26HkBxqQVRR
	 6Bq1hLXHLADpD+WvrUP1pjzSYHCE9OJNjucUCmiVKuQ8pBOZutDGDIVC63hNAV8wulw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148065;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cwZOvdG25XgOTSKo1eK9TXyzwWnybVFlOdFsw+4lwPM=;
	b=tSSCE7FvvhH4/hw0iV96EV4o0jpH5U1zN4IVUPhrc+6VkVQlVux8K7sCJVk80SVyyG4O
	 8Q6oWFihJQ5qY/i7CR9beLrBogB8SVebfQuer1nWu9p1we4HAs5bkPqBnWYIxHVyoRa/T
	 lzNJLeICPNLbuFeOEWwL1vSEqXJ6m00QkxlCiYbogWLpoiGlt0jFqKjx4LL8SaoHJvkik
	 2AuretzWNzKpO6EayKhPxNETqMR1Lel81lZmQbwciXPy7cwYYJk+eePYE6caR8IWoiWwD
	 iEQc0DS+qV28yD9+czfp7YwBeFeMPuMPdXQxGl6+g7sN+DcNA4dIhIvB8Dh/mjCFXqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p8LNe4Y8;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65258606A31D;
	Sun, 13 Dec 2026 07:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65258606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p8LNe4Y8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=cw
	ZOvdG25XgOTSKo1eK9TXyzwWnybVFlOdFsw+4lwPM=; b=p8LNe4Y8u/xy+qs4dY
	kHUT9r99mb/YECcQw8r521A9knIjeLzFiGAf+U5x3nK6cDkMEl16kYejRAuSFOz0
	/a5hxBVB/sQKhQ9o7re3jgPopLFpebZ1L+OMSu+xnVITxKEwxnnevBlp2xDUv/bD
	ADjeQuBCytyJuokvuBy6accJs=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3Xyx9TR5rwOl7Kw--.3456S2;
	Sun, 13 Dec 2026 15:47:10 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: i2c: dw9719: Disable regulator when power-up fails
Date: Sun, 13 Dec 2026 15:47:10 +0800
Message-ID: <20261213074710.437-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PSgvCgD3Xyx9TR5rwOl7Kw--.3456S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw47Ar18ArWkWFyUCry5XFb_yoW8KFW8pF
	W2gF9xArW8t34xZFZrW342vF95AF48Z3y2kr97Gw13Zw15J3Z3ArW0y3WYqF10gryfCr12
	qrs8try8A3Wq9w7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jzlksUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC9B7UwmseTX7VEwAA38

From: Yi Lu <amatri@whu.edu.cn>

dw9719_power_up() enables the vdd regulator at entry and, when @detect
is set during dw9719_probe(), reads DW9719_INFO via cci_read() to
identify DW9719 and DW9761 devices.

Commit 2a1551665a85 ("media: dw9719: Add DW9761 support") folded
dw9719_detect() into dw9719_power_up() and removed the err_powerdown
cleanup label from dw9719_probe(), but left two direct early returns
inside the detection block (when cci_read() fails or reports an unknown
chip ID) that do not disable dw9719->regulator. Consequently, a failed
probe leaves the regulator enabled with an unbalanced enable count.

Route both detection failure paths through an err_disable_regulator
label that calls regulator_disable(dw9719->regulator) directly rather
than dw9719_power_down(), avoiding an unnecessary shutdown register
write to an unresponsive or unidentified I2C device.

Found by static analysis and compile-tested on x86_64 with
CONFIG_MEDIA_SUPPORT=m, CONFIG_VIDEO_DEV=m, and CONFIG_VIDEO_DW9719=m.

Fixes: 2a1551665a85 ("media: dw9719: Add DW9761 support")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 drivers/media/i2c/dw9719.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
index 5d5da04..dca4862 100644
--- a/drivers/media/i2c/dw9719.c
+++ b/drivers/media/i2c/dw9719.c
@@ -150,7 +150,7 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 
 		ret = cci_read(dw9719->regmap, DW9719_INFO, &val, NULL);
 		if (ret < 0)
-			return ret;
+			goto err_disable_regulator;
 
 		switch (val) {
 		case DW9719_ID:
@@ -168,7 +168,8 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 		default:
 			dev_err(dw9719->dev,
 				"Error unknown device id 0x%02llx\n", val);
-			return -ENXIO;
+			ret = -ENXIO;
+			goto err_disable_regulator;
 		}
 
 props:
@@ -222,6 +223,10 @@ props:
 		dw9719_power_down(dw9719);
 
 	return ret;
+
+err_disable_regulator:
+	regulator_disable(dw9719->regulator);
+	return ret;
 }
 
 static int dw9719_t_focus_abs(struct dw9719_device *dw9719, s32 value)
-- 
2.43.0


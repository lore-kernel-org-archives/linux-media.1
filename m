Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448089;
	b=bRZsOvXyZCelr3aV6VCjzTHq0JVTAnk3CBfluZRjCXAMinWxSptO9TDt45i7XHcbxEOw
	 BXBHQ0zxJozIbUeqNq6LG6dOCdo+quJC28GnUXzlylxACZxK+xMkFWpuETFE2eqMGJNCv
	 WMCyXeRYwBBt4Ciyr4dWv8wua9t9a1Mw/wY8oYResIv6gCpEiLuOBeaNBMBJh32n9X2EY
	 K8ssacRCqzL0vfMHW+Z+43Fw2T3VQtP31dgpO/IdRkUPipxMiy87TK6owvSuwUZ9w77Vk
	 uFfRCNIbBWFxAmDiuU8lvQLpQiJ9M2v/uj+LsNsD0jg+MAEpwOmuv4tyzOY4F9x/wtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A/qBQI2BUgRKTQYLky58hqLtwy7fDWFyGdTDAk4de/o=;
	b=Hrsvx7hM/QNQTmUkMXvKC8GyM5LFk/hZZfArI/hOLyyfiKEFONkije5muuCwsPqlHsIP
	 CdW2f4SYwM3xKqJbrS05ihfHkJsqvudbFrHmIAxrzDNorecJu+8pkvDz1fqO7pxgAChwB
	 PAf7aAgwYV6IzfkjQRSONXuYg+u0/iEWiqEnyYxIX71yewEdQC1YVIfeF7wERP+QRGiWE
	 m3kjA8sz3LNeXt5GLQMjiARe8hFAQTQY2izjyDwLnjXSd8ltUMqsxcmFD4940bDJ4Hw26
	 PNQFMS1z/qu4fVEPSOXmnkNYYBD6KIcuuSRiX2Ehw/r3DRCa/ApFsH42VvV4gwbozuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjSa9SB2;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1DB606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D1DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjSa9SB2
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1134920a12.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448088; x=1798052888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/qBQI2BUgRKTQYLky58hqLtwy7fDWFyGdTDAk4de/o=;
        b=IjSa9SB20dq7KG47j6PKdCE1ude/EqmKGfipkhmVHyP93UhFFZ9+uII6dYdJCwc9YV
         JjanpIVr1p3xtPton16QJEjcG4ChEU2GqMTnWOwPrLy6r+FVUgkTYZIpnXkIDJ7oxY2Y
         S5TbdPGyqrw7f0GQpNiLSoBNB4MjbC+xQS5gLAq4NRH8keCtVs8vuqmD8nAvOk0ul5yc
         sNhDmLnJuONVhDgJ8WyTcULenjfc/uMUXPXrQMgeFiXWVCioNY5o0c8LMthSUZowBnK5
         YVkppWlF+wUfhCpv80WBWHxr9SRmo6kYxC3nKYHRR29jxUqac9fdWQV0hgMt8DyP7cTG
         f2qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448088; x=1798052888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/qBQI2BUgRKTQYLky58hqLtwy7fDWFyGdTDAk4de/o=;
        b=zuuSnabr+hGyz2cC7cx4WD5bAQkBE0rDkm4hHYa2G+4P+DL+/XSMajyNwBcUnAC5AM
         tE2iHD2BPl5PCJA57Q5YW5JTXwJXvaIj+DgHejqlkfWrJuRJAT8VcCvwJ8pJajZs+vSR
         aEwnXEsKfHsZNoV9oYvV9UEATjB/8Ksvc3dlFRdXH7GEnWrjlXxDktMfjhvdF9bDIX+7
         0G1CQt/tI+e2LoxfpkY7ZBTnMRzhuxYtq6/Umeqnt2EoLHSbc1wU66h2b21biyIE4QZe
         GIUiWajdtfGmHFrp5j/9F/ctPZ5EhcHbleo4YLufATzYXKMmsqaUQ3F8UHg2ZBIgKXeP
         6rlA==
X-Forwarded-Encrypted: i=1; AL+hErF5GAXMPXmJO9Qm5HV8bbklPLfxQMBXaAecEvsrvqxX9/8iXzAf7g33HQG8BKr+ESJAbgNg9MokQszlBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcxDVacQunvLTQm0sX7A3nJEFYfN3opAFZbD7/T6QfPzHkfppE
	6yzX1K46lJcxeQxDI+bYgtT6ycmohYeJNhqzgjDtL/C/npa6D0NbJuY=
X-Gm-Gg: AZFdTZfwBhBW5VnRRcfFl2bVvJZvTxk3+Ns1gCgHYLswWp+wWEKza+dVwjyHExkl4wk
	yIMm54jSUCuWtEudOSOApSFZ8MhiBd942vi6f7oXH+wV8F3q/aIN765YQGd21bgeSuBuW/6sBzS
	n1qS3a5r68QnhXvtln/EHYO+17F1fpv4g0MSr57wGs3f7HdHAYStAUaPVa2b/LMWtPH5MTKvnjT
	tRPzIAwRV0WEjH1+bV7yufNbfsU+MfE4QBr2RMwoyz+NU8eU2T0SoAty6AuqRn0IGClSW+92KUn
	9uBMqjrdFfnLMloStxaE3fHDR/v079E4dg/Gk4M8CCd38mSGcQGe5saMX8mi+HATW+yHMgbWnuP
	7tnQnOewFi6mvKUUM1P9zv3XTnZJBM55FN6Hi6e3lKOXsc9QTY/xHOAupnWlRIxr99rNn/s7iCv
	LIJaUjtaXxL4YEVv8Pz1Wf+yDVxrqYQ6gb0FIWqMgQKd9K+5W/FJfYkc0+fZkr7Lb4Q14SFp8jp
	YNXb7w3DWwO0IesxS6WOx4yMhcedkZZXV3AXNAl/60rBNnWhuLcUEAaqcpXo1mFAUTK6pxDG/KL
	9em0yoCK2DSNwgRaOJ991+P/6iyO/FPE1ag/xs28WTNtQM+KCV7yXzNXPrETonR4ZWR4LOzMF+4
	SH79DWq2U3w2AHA==
X-Received: by 2002:a17:90b:4b0f:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b94c958bbamr2946611a91.41.1797448088458;
        Wed, 16 Dec 2026 11:08:08 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm11948525a91.1.2026.12.16.11.08.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:08:08 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: bttv: delete I2C adapter on control handler error in probe
Date: Thu, 17 Dec 2026 03:08:03 +0800
Message-ID: <rc-900-20261212-vc-444-858cf1e82718@gmail.com>
X-Mailer: git-send-email 2.50.1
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

bttv_probe() registers the I2C adapter embedded in struct bttv with
init_bttv_i2c(), but the two later exits taken when the control
handlers report an error go to fail2, which never calls
fini_bttv_i2c() and ends with kfree(btv). The adapter stays registered
on the I2C bus with its struct device in freed memory, so registering
any I2C driver, which walks the bus, or reading the adapter's sysfs
name uses freed memory. The RISC buffer allocated by
bttv_risc_init_main() is leaked on the same exits. Root takes this
path by loading bttv with an out-of-range control option such as
coring=4; an allocation failure while setting up the controls also
does.

Add a fail3 label for these exits that calls fini_bttv_i2c() while the
IRQ is still installed. These are also the only exits that reach
free_irq() after init_irqreg() has unmasked the chip's interrupts, so
an interrupt the card raises afterwards can leave a shared interrupt
line asserted with no handler. Mask and acknowledge the interrupts in
fail2 before free_irq(), as bttv_remove() does, but after
fini_bttv_i2c(), because transfers in hardware I2C mode wait for the
I2CDONE interrupt. Free the RISC buffer after free_irq(), so the
interrupt handler cannot touch it. On the earlier exit to fail2 the
mask is still clear and btcx_riscmem_free() ignores a buffer that was
never allocated. The RISC engine is never started and btv->timeout is
never armed before these exits.

Fixes: 01df530c2791 ("[media] bttv: convert to the control framework")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Yaohan Li's patch [1] addresses bttv_remove(). This patch fixes
the error exits in bttv_probe() and can be applied independently.

[1] https://lore.kernel.org/r/20261203085257.2392387-1-shunsheng1218@gmail.com

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_VIDEO_BT848=m (object only, no new warnings).
Not runtime-tested.
Trigger: root loads bttv with an out-of-range control option (e.g. coring=4) on a machine with a Bt848/Bt878 card; an allocation failure during control setup takes the same exits.
Found by our LLM-integrated static analysis tool under development.

 drivers/media/pci/bt8xx/bttv-driver.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/bt8xx/bttv-driver.c b/drivers/media/pci/bt8xx/bttv-driver.c
index 8b9ca59f9434..9004e49f95ed 100644
--- a/drivers/media/pci/bt8xx/bttv-driver.c
+++ b/drivers/media/pci/bt8xx/bttv-driver.c
@@ -3397,7 +3397,7 @@ static int bttv_probe(struct pci_dev *dev, const struct pci_device_id *pci_id)
 		v4l2_ctrl_handler_setup(hdl);
 	if (hdl->error) {
 		result = hdl->error;
-		goto fail2;
+		goto fail3;
 	}
 	/* mute device */
 	audio_mute(btv, 1);
@@ -3408,7 +3408,7 @@ static int bttv_probe(struct pci_dev *dev, const struct pci_device_id *pci_id)
 				v4l2_ctrl_radio_filter, false);
 		if (btv->radio_ctrl_handler.error) {
 			result = btv->radio_ctrl_handler.error;
-			goto fail2;
+			goto fail3;
 		}
 		set_input(btv, btv->input, btv->tvnorm);
 		bttv_crop_reset(&btv->crop[0], btv->tvnorm);
@@ -3433,8 +3433,14 @@ static int bttv_probe(struct pci_dev *dev, const struct pci_device_id *pci_id)
 	bttv_num++;
 	return 0;
 
+fail3:
+	fini_bttv_i2c(btv);
+
 fail2:
+	btwrite(0, BT848_INT_MASK);
+	btwrite(~0x0, BT848_INT_STAT);
 	free_irq(btv->c.pci->irq,btv);
+	btcx_riscmem_free(btv->c.pci, &btv->main);
 
 fail1:
 	v4l2_ctrl_handler_free(&btv->ctrl_handler);

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a

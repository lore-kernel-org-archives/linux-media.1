Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434906;
	b=VaZXQ/vDI5r43c3QJffqxPH/s54NCdSO/KPVmE0mdq+oBiDLn0V2OaKJaGq+l1rHwvLR
	 wPbiE0AoKx/FSvcYqgMGNt3FCvkb3BTHDxDbBEzPHEiPkyGGlZbcKGnT0kIc/YpNHaFI0
	 D+s1NTSxAmrsLtaoVJGIndZd4+ZaOic0jIuRB9YsgKT3dD8NZJm6eivNN5fWAqNfT6SeA
	 ZPhCZ/dJ6jPsP+obHEeiEkJpV1r8MqurdDOkFinztAN4uPgpI+j0S44rFchRkTBCi/dj+
	 kmyE3hq3R5YFK+uoAa/mNvNIVqmzU3hSf4iDMnfhu64PJ7DfyMh+WTWzDFg7cUwlzsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434906;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nUGnyCeD51btVQEeCt70LcqshVUMFhHmFUIaYA2GAAc=;
	b=chg6B65fYyt4kWLrlTADRRttHYJsmQnC38EuPgtUQZr/Lxk9E1sZybTsYn0hYV6tCSi7
	 bsb1KEkglxtE77i8NSmQ5azDTfRzSNQGek6WMUPw8DGY2qoP6c7U3S/+OTvgfFnYWNkHC
	 HfLHio7fLXyLHWS23WytuaYmS1R6f4EORzh9wCqhjoea1C4DHrN3rjbIUJ6FNdtjmoC/j
	 cJ9q1JozHvvpB2qEDmykU7kRAYM1kW64RZ4DFgbgqm2EDqkFsW4GfBv0hR2T4PcUXrPvs
	 5MDldVxK7s953Nuk1Dlf7d7Nt60eRGVp971cP+BQXB9IS3o4oyZoQqQlUKUNOpFWRNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=i02M3m1s;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80564606A31F
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80564606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=i02M3m1s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798434899; bh=nUGnyCeD51btVQEeCt70LcqshVUMFhHmFUIaYA2GAAc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i02M3m1sjbjdAGKG8t2BClb1hAblsZo/etgE/MwUVh2eXfuZN0KM1XWZAuCYSNFRL
	 GdWch76mqY2Dkl1cq5QgNVS7Bd66G8SQSF1P5adjO3cW+LQdFAO8EBqigrqFRqL/2Z
	 Opajq3fcJpEXm/+lakdtlYYusU0HClc/ICwnglrQ=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 3BA00E09; Mon, 28 Dec 2026 13:14:58 +0800
X-QQ-mid: xmsmtpt1798434898txiq81495
Message-ID: <tencent_0C8EE54ADEAE0918575B0C7CA2CD9D43FA05@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uO3M8424GkCjU/pGuOFGEn946iByFOPxBo+wSUMYXLhp6gJRAZz
	 qSvuurAdandg3MBtljxBFPNKYmQq+ZVpTICNtKQMojWi1p6O95GDKlil+OKlG/gYFHzk91Erfu+/
	 s5FJiMPV1nXgQ9+6KazloJxhZELaFp6uMkQUtHT469VBOfPpxSxdxw3d6qmSDAdlCxV+skePvAOI
	 ynxZnQAx5CW4TumMNz6s1h3oNsJdA3gpput8I60XbOSvZfPzi9BaTCkkUU6TLXCiHZZN80ND8tTZ
	 4Ta1wQ/xcJZGpm9iDPaj8qUdS8jTXnFNTaxfz/bw27Dcj7g9f2O3b5CoQXXd+N3vSsgebfqXvvJI
	 yMf1pOKIPJpxDpEt04gi1EIGSuBaA6Oz2wSnrCiiugN3VtMMA3HAHJsMxPzSSTIaHbGT337yOiqv
	 3UI+gAfQbkN0WhNLVx/kZWoST7MoDDcNiDETYIUggZm6E7jbFJf947IH/oTwMvKYbTvMcKx3fGDt
	 gIH9pf+0cnAZSKepRgjVDbKG50+Foxcq/+LL9Gf6kju8yQXU4SzIGiKCAp/gXNEqdGq4q/WV/C7v
	 p7nGgtcz39TZazhHBSFAogX2lnSDclWQvX++HNCAsxn7QOt6pu10Uh8XH8kWENW23p36HDVxZR7P
	 zaek9D3jjBj2Y26qU00mg0Q6BsjASFN62A/YlKczNClFzHaMd7cug0rDyQy+hOFPj6SL2KSPAENt
	 nlxZk4AY3zDjfZa/yqiouateiyE83u/1YLpnWDU1kBiymkiZhi/hLegXvbmW1otO9RhKdHng8IbC
	 52Gc5T0NRD+zGo15KAvYqpUgTVgtFtpHmGqSnVEW6k/VOnp4rd5ZS0BTABs3Tc6jJ6RCkLUsTGPk
	 VTchA3q3JuYe5lKWNFLgCSHf+gcuVzKitv3Y8Hkp7LwvxXPk05hfjdrPmvxV6ltfjsQ6svO8WY5z
	 1HPKp/mA2jCkPmthahqMSqpdJBthfQ31Jz2sdQp6auBp04QS0m9zS7iQESRFKpxi3aY32PKJdvv+
	 krI6g377Dnmy/0vhrdJZf8CDPWBuWkCwG2sv9JFcZD8UGN1ZrX
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Shuai Liu <847807867@qq.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	syzbot+38c91c605283b2f986a2@syzkaller.appspotmail.com
Subject: [PATCH] media: dvb-core: dvb_frontend: use sanitized len in GET debug print
Date: Mon, 28 Dec 2026 13:14:57 +0800
X-OQ-MSGID: <20261228051457.1303893-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b31b887.4c78ddbf.218105.0011.GAE@google.com>
References: <6b31b887.4c78ddbf.218105.0011.GAE@google.com>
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

dtv_property_process_get() prints the returned property with %*ph using
tvp->u.buffer.len as the length. For commands that do not return a
buffer (DTV_FREQUENCY, DTV_MODULATION, ...) the kernel never
initializes that union field, so it retains whatever the user wrote
into the property struct. The dev_dbg then formats up to that many
bytes starting at tvp->u.buffer.data, reading far beyond the end of
the kvmalloc()'ed dtv_property array.

Commit 60f0618d157b ("media: dvb-core: frontend: make GET/SET safer")
unified the GET debug print: before it, the %*ph dump was only emitted
for buffer commands and scalar commands printed tvp->u.data instead.
The unified print applies the buffer dump to every command, exposing
the uninitialized length.

syzbot hit this with an FE_GET_PROPERTY whose last property's stats
bytes, reinterpreted as u.buffer.len, form 0x30000 - a ~192K hex dump
against a ~380-byte allocation:

  i2c i2c-0: dtv_property_process_get: GET cmd 0x0000002f (DTV_ATSCMH_NOG) len 32: ...
  BUG: KASAN: slab-out-of-bounds in hex_string+0x419/0x520

Use the already-sanitized local len instead: clamped to
MAX_DTV_STATS * sizeof(u32) for stat commands, ncaps for
DTV_ENUM_DELSYS, 1 otherwise.

Reported-by: syzbot+38c91c605283b2f986a2@syzkaller.appspotmail.com
Fixes: 60f0618d157b ("media: dvb-core: frontend: make GET/SET safer")
Closes: https://syzkaller.appspot.com/bug?extid=38c91c605283b2f986a2
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 drivers/media/dvb-core/dvb_frontend.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-core/dvb_frontend.c
index 0286da57f382..1890a1f55f35 100644
--- a/drivers/media/dvb-core/dvb_frontend.c
+++ b/drivers/media/dvb-core/dvb_frontend.c
@@ -1595,7 +1595,7 @@ static int dtv_property_process_get(struct dvb_frontend *fe,
 	dev_dbg(fe->dvb->device,
 		"%s: GET cmd 0x%08x (%s) len %d: %*ph\n",
 		__func__, tvp->cmd, dtv_cmd_name(tvp->cmd),
-		tvp->u.buffer.len, tvp->u.buffer.len, tvp->u.buffer.data);
+		len, len, tvp->u.buffer.data);
 
 	return 0;
 }
-- 
2.43.0


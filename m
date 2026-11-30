Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077632;
	b=PjBx71+j/0GMBAAzzG20VQ+jHaulJWBTfcxrrs7pxo+aTPl+iq3wMMdi4n7s62OpRFZv
	 7k4dJiv9O6a+ZP+d3JPSwHUz8dqkKJFj/zk+KimWp2nvKSaG0XqlehYs+LxvAx6cAzin0
	 WqncOsBcJkLFDujXEtBawKanhujyUXmrJsHqcqXi2VcmDBUoBnbnxNYVGYGX/4f8FD46V
	 sg3Fb+qwu6TurdTP1AEgI3ZIipR1kCqqY15V/bwfVkOGYnRgFgNwaVnE/tZM42VZBHNBg
	 b+Knkk38FUZg5F8YT3nmcAbhuOpekzeoAEMIxVf0QzdhgrPWQjaV0T92MFNVKbBSgxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
	b=EKMSgiYqxL8Xprt3tACMHRb4tSvNA6pNq6pBvQJkzqvPhQ+1VMWe0ULO7CjLi9gvUMOV
	 V5VqaAwdIfe+nY/yc/N7JPP3z5VI0S481+H7nQQne+K5f6rr6ik3y68zPARF3x587uwLy
	 /2LfXn+kkm9vvihRJyMHPSWCHlHhlYqRTTQ2ULaucTFdxo5EB2zQIWKUCtYOEFoCTIlWo
	 CVnc9TPZXEGhg6GNbPNc2aKcv/g+Z9IwVvGSFWHk+L6bo/BgX/Z65C7i7t+RUQNcLSaqT
	 om7nrb01rp40vSgcyqdLLfQz9v3NTBbcqJECMS/rh5UW0TNbFt/UIySHONv52PKeygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQ59CedZ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D54D606A31A
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 22:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D54D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQ59CedZ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4aa5833c263so10684153f8f.2
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 14:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077630; x=1796682430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
        b=ZQ59CedZyeNtFgHnG7o5nvvQ9QtsBQ30v3VnKpJRklZNuepr9EmZkmsj23EshQ+SJ7
         2YItlaAcoetxCn6gonXzObFpUNRFwpxIqsnVnWozwFrqqhdjHIg3OXyWEl8Z/hHWGoWo
         t4z8UWIZG8sBmSqWkaMoRzdwD5cU2ARijkkdzL3h67M39j5aX/L4spPV0ivsbf7u7YcF
         RQuWmnCxz/2IoTCir7A8+67JiJv3nBpp1j9UiDhaZDV+MpTHtKe2CNSoubPhUYJ3fvdM
         jlZLz7r3QkLpBjTLzN50NthVJpt4YFZPm2LDuqd1traYUnJpqZZMBh8l9xomyixp8pcT
         wvYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077630; x=1796682430;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
        b=tQYtrT/xTtWKbxE0EHlahfh6Aa4Xu2TjocmmMoxduBmRU2PWjX07DCHycUYtH/HQwr
         a/i4+Ldk/fzIWfFkfqFROw20acJF4t2ihkpThtsqVO6PjuQSoQhuj/545WIEHHOaM9zu
         wGCyxwqFCGo6aMLOegumXvxP05ebVv4RQu6xO2k47aRLH4pWYXokOAAUiWgz8B2quXfg
         3gK8CjUW15ZbqpbGFnrwtpfACcjUFLMWy42s2DjEv2hjTfbzECkowWE6R7EH6jYz08bg
         3lV6tIPe/oIwfdVUD+fOikeNlmCq2bZrIDkgs4a2ki3ToP5BX5fzOBuDT7JH5v+YNQzw
         1COw==
X-Forwarded-Encrypted: i=1; AL+hErF4gfgjNJEtuF3B0cAEcWX/XnRCXEtM6a9oUE7n0h71asuhxeRBPu9zmweJ/2lVk+NGNGD3M6SVEYgJyw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+NPNWiIns3AfIdAPNQnPEjStWlf0WuvVFWBPucBwQ6IEoZ4p8N
	bjgdBeOzutr9mb6o2Byk+u4YMYvQow5/nVV+VDgNy/j3R33/gEYZZW4t
X-Gm-Gg: AZFdTZfl9sSJdL1oiGQwEa0RY3UT/aqUQISAWaGZt5kEkFsTHrnTXatgfD74x53YKXk
	DvjtexdkeC17fyBt+RNKb4nYpdBRD6LF8Y/p7BObaPCxSOBekOKOdfFaeUgVAGOMqZMBdpSC1SQ
	L+yPit/ROstTzr8C54VoiWCrpDXMFx72viqFSVjo4qbuf3WIQmZqlsYLHvQStwd+azO4H/J18eP
	SSDXBx5ncQJXHoJYq5+qqS+Vz8JbRAkD5etwAAVjRMfin14bzTXkffIDBa1NBGhNNwTATp8VUxp
	D6RyYdzq1+OJ+/GSGGtXHBkNX0DAazlXv8BUNvnV1xRD8X0SytMDCknwUVLbcXI3hLtOVg8bPfa
	OWI/IPuX9O/nnwvkNZn17R85Aa4Mcnzovp/L+am19ZEzvs0uEOMUtalqnjqZhlzdisI8c628XLz
	V1+6hbUCSUedQkDWW65LEyYDpXeSH3EQAf02z1xXxYj2ijfrmXdujQxAcL2fKOIXZeZ63Mes4bx
	Ql1x6IfS9IE6j6PtG/25bO67EgF+WQPZaOxlBfqr68BXRqpxPfpadjX56ZloFntkMq1diYni+Be
	hp+W9QvD48u+6EK7Tjw=
X-Received: by 2002:a05:6000:1847:b0:4ad:d65:ab13 with SMTP id ffacd0b85a97d-4ad0d65aed2mr66151066f8f.51.1796077630287;
        Mon, 30 Nov 2026 14:27:10 -0800 (PST)
Received: from x1 ([2a01:e0a:12fb:32a0:a63b:c9c2:dc71:80b7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm19541661f8f.53.2026.11.30.14.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:27:09 -0800 (PST)
From: Pierre MORVAN <ryarnyah@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Pierre MORVAN <ryarnyah@gmail.com>
Subject: [PATCH v3] media: gspca: sonixj: Add illuminator control to the webcam 06f8:3008
Date: Mon, 30 Nov 2026 23:26:47 +0100
Message-ID: <20261130222706.28783-1-ryarnyah@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Add hercules deluxe optical glass illuminator support.

Signed-off-by: Pierre MORVAN <ryarnyah@gmail.com>
---
 drivers/media/usb/gspca/sonixj.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/gspca/sonixj.c b/drivers/media/usb/gspca/sonixj.c
index 2e1bd2df8304..83dd99114ab8 100644
--- a/drivers/media/usb/gspca/sonixj.c
+++ b/drivers/media/usb/gspca/sonixj.c
@@ -2057,6 +2057,7 @@ static void setillum(struct gspca_dev *gspca_dev)
 		reg_w1(gspca_dev, 0x02,				/* gpio */
 			sd->illum->val ? 0x64 : 0x60);
 		break;
+	case SENSOR_OV7660:
 	case SENSOR_MT9V111:
 		reg_w1(gspca_dev, 0x02,
 			sd->illum->val ? 0x77 : 0x74);
@@ -2903,7 +2904,7 @@ static const struct usb_device_id device_table[] = {
 	{USB_DEVICE(0x0471, 0x0328), BS(SN9C105, MI0360)},
 	{USB_DEVICE(0x0471, 0x0330), BS(SN9C105, MI0360)},
 	{USB_DEVICE(0x06f8, 0x3004), BS(SN9C105, OV7660)},
-	{USB_DEVICE(0x06f8, 0x3008), BS(SN9C105, OV7660)},
+	{USB_DEVICE(0x06f8, 0x3008), BSF(SN9C105, OV7660, F_ILLUM)},
 /*	{USB_DEVICE(0x0c45, 0x603a), BS(SN9C102P, OV7648)}, */
 	{USB_DEVICE(0x0c45, 0x6040), BS(SN9C102P, HV7131R)},
 /*	{USB_DEVICE(0x0c45, 0x607a), BS(SN9C102P, OV7648)}, */
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007758;
	b=A36UJ3tN6wvkilFo3FLqlqDm99UQ4qsHFFzNKP+kFdgttBNCt2EnXSdC0sp8p5V5r37I
	 3dQ91TjGss1gxDDfjjb5EHqIyAaWEbfwbOj3sUz15j90qpcM2f0xoo2z163rmv/i+URx2
	 HAReWGiKEOrvPYh8czmGZ0NPWrVk+mRXXOswVEZDsM2nFRobe2ORiUy0ywpH20MFWH+eq
	 7SQ/+CpcqyZomz8lUR+Cso0M0IIqDaPBXgZVGLHrHTxpTO8gtbCyhD5tg+XpJyOvJN10h
	 VG7ALn2AWxVt8wl1qwAGRw9ri6vkqbytHmeBynWDEbpjjXQ0ryrQns8skFlqzLQC0Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jXlaYRW/1YZpnxqtHYxmCsf/Lk0eMloIvo0neJmELCk=;
	b=Po0KGa3A0hXcOLVzxpD8HD6i5NOGQqPTAYknI1A4+cD8Nf8gASuRJTCURdupAJm/md8F
	 RTfxJQG1o08qEj1h5yxirZZtDymfFXF/nHyHvP31D815dtGiMtNx5d7o/Ntw36xd6J6H3
	 z6G1TYEbWZ5ruRqJfr520viKMMKNtppf0uXCeie26P4x7Tw9Opjo+31Y4osvYZ/I5JdFt
	 GBSSRb311blVKomhngqA5g3YwPTjuPj/DQAOUJBBQ0/Ht0lQzQkSx3e4K0g3aOD3jx/Na
	 kGYjd+5HWwueC6ZQo4zKuk6cZ13SpHBgUF1lDKHfz/Pn9sYmp2vQeEA7ygyJfRfSnjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g7WqblN;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416B6606A684
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 16:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416B6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g7WqblN
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso8990175e9.2
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 08:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007756; x=1797612556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXlaYRW/1YZpnxqtHYxmCsf/Lk0eMloIvo0neJmELCk=;
        b=0g7WqblN9AUgq8SZNYqvoTNurrjSPBwXdyXTOiFMnePF8/m8oHqn9VcxnZyY9kvREN
         lIWdsqOxMkMMH78/cLSdQYiMPxRGrWhndjDtDoZZkHqzQaSw4pNUqDe0QrwruqqJW1q1
         Zu8zGSUZodoACvb1O2lAGeKjEg8HnkIXNWHz/FEt0oIokAYVbeLg5APufynWazEscOpa
         uosgnWcxUS4g9LjRH8TNwww2iMYHm/OXaErmhCRebvIRjumtUUz+DI0BInlbOnZI+iMf
         9m5hnlpb4xwMYt7mgmZYpSfja8MVeiw157jNCfjDP8OYZ5ptql4QbXl8W7VGXUFViQC+
         IGAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007756; x=1797612556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXlaYRW/1YZpnxqtHYxmCsf/Lk0eMloIvo0neJmELCk=;
        b=PFFefKAEGoRwgtnVZt5xUR2naAS/XzgMg84DKnm3lWwBxBHgkUw3xwldsOI6d8yNOh
         O0bGKdCNTVyPSUYf9O98cKwrZ8t6tYHCLua+1xRQyhvjw9prqUMT8pu7/9Sc6QYBa1ab
         6B+Gq4XA4ayQdo+J1iaLR6uRtc1CMaCFoMxVLl4YuDRR0zooXZKJLPFWpmPb1JEob+lW
         Fp1Vo/OHpNUbjc+o3ixp+AyhCs3JKYzWzqruymjRuw2IHBLftIidkwFZfF9GhyKnM7aj
         qdxoPvFxojWCl921ZPblg/XuahyHKcrxCfwFxpNKSCnpbtKucMo0rviPnJEM815W/IrX
         cDUQ==
X-Forwarded-Encrypted: i=1; AL+hErFQsFX624IdYHMXaSJpnA9eC8BEo+9INpM4pvyHDXfIxdN1+sBYR65DKG2K9Djkhpl717tu5K7b/2geEw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/PppAzRDNOA7Yzk2fwoSOQAKTuOIFpwN4ZB5CR68aXW0SdgmWL
	iRxUIXOMwKwGhjUkzIUl4rzlqCv4z1Y4wvpDh4T68cNMt4ezxlmZi/oz
X-Gm-Gg: AZFdTZdBqPUX+K/sf9RpUdyoq+3vAYhtTw+SEF72UcTSPbx2gF5YzBo9Vnz2frQA74g
	KPjwWCijNYrRY2DGsEB/HTL9mw2zM1unOxjr15dFvk0PZh3BzjxfdfrbpYnWuaJI7GXUzfibo3G
	LwOB7GcWsNFf7gv1WPLxB+S07xnhDR8/AUQf180/KhVErgdioBb6iSvDDkl3o8GAGXZVG3eSsit
	Pjw5h7h1gUAqt/L6v6VvtiKDcQIn1iSTfyytKyBWV62COQd4bJDn52N0Fe/97StXkggJo0RfGL1
	EZnDVmJCEd6muIYY+MvWPSv+gDAtkesqzmpTzT8iAG2b3/VRM5sCU3hG1gwwaDEBnbjMYElHVcY
	xJBC2h2TQh99B6QhkE+c3MZByR1p+1h1DO8Q1qNCVOg+MTgQDtR/vTbgEvGkzpaTho3og19Jdsu
	nO4izukR/UBAAVQvHhNiATKCZ4O6ZwoSvkiuTT+6Y43Gc/ywZuBRSiwFzomLHhx3uMtWDueOsFP
	RslzsIo0oe5ELC4vi8tVY4AXJVj+Fpvnta1bkIuWx0hFrta+fkLUG7nHoQa4GhU9roJ1qUCptvi
	JNJTgqS1AOKBgDllFtggFfns+/4zNZmEy0TMYtIEqsQnxtK82v7/cHsZ/i5xNckayNA6zgQjrJ3
	J/czVHJE2paqMCORgog1qPbtPubymGPKVuKkqI1XT3qu+8r3C8WAZ
X-Received: by 2002:a05:600c:1384:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bc27a40508mr63237895e9.29.1797007755599;
        Fri, 11 Dec 2026 08:49:15 -0800 (PST)
Received: from john-desktop.home (86-40-67-107-dynamic.agg2.mah.chf-qkr.eircom.net. [86.40.67.107])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm65544935e9.15.2026.12.11.08.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:15 -0800 (PST)
From: John O'Callaghan <johnocallaghan@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	John O'Callaghan <johnocallaghan@gmail.com>
Subject: [PATCH 2/2] media: rtl28xxu: attach R828S tuner on RTL-SDR Blog V4L
Date: Fri, 11 Dec 2026 16:48:47 +0000
Message-ID: <20261211164847.1091869-3-johnocallaghan@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211164847.1091869-1-johnocallaghan@gmail.com>
References: <20261211164847.1091869-1-johnocallaghan@gmail.com>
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

The RTL-SDR Blog V4L uses the generic 0bda:2838 USB IDs and, according
to the vendor, a Rafael Micro R828S tuner clocked from a 28.8 MHz TCXO.
The R828S answers the R820T probe, so the tuner is attached with
rafael_chip = CHIP_R820T and DVB-T reception never locks.

Identify the dongle by its USB manufacturer and product strings
("RTLSDRBlog", "Blog V4L"), as librtlsdr does, and attach the tuner as
an R828S.

Tested on an RTL-SDR Blog V4L with two Irish Saorview DVB-T multiplexes
(618 and 666 MHz, 8 MHz, 8K, 64-QAM, FEC 2/3, GI 1/32). Without this
series the demodulator never locks. With it, both multiplexes lock with
C/N of 32-34 dB and zero post-BER, dvbv5-scan lists all services, and
recorded streams play.

An AI coding assistant (Claude) helped to find the problem and draft
this patch.

Signed-off-by: John O'Callaghan <johnocallaghan@gmail.com>
---
 drivers/media/usb/dvb-usb-v2/rtl28xxu.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/media/usb/dvb-usb-v2/rtl28xxu.c b/drivers/media/usb/dvb-usb-v2/rtl28xxu.c
index d2957e4bf..cdf2fd830 100644
--- a/drivers/media/usb/dvb-usb-v2/rtl28xxu.c
+++ b/drivers/media/usb/dvb-usb-v2/rtl28xxu.c
@@ -1187,6 +1187,13 @@ static const struct r820t_config rtl2832u_r820t_config = {
 	.rafael_chip = CHIP_R820T,
 };
 
+static const struct r820t_config rtl2832u_r828s_config = {
+	.i2c_addr = 0x1a,
+	.xtal = 28800000,
+	.max_i2c_msg_len = 2,
+	.rafael_chip = CHIP_R828S,
+};
+
 static const struct r820t_config rtl2832u_r828d_config = {
 	.i2c_addr = 0x3a,
 	.xtal = 16000000,
@@ -1194,6 +1201,17 @@ static const struct r820t_config rtl2832u_r828d_config = {
 	.rafael_chip = CHIP_R828D,
 };
 
+/*
+ * The RTL-SDR Blog V4L uses the generic Realtek USB IDs, and its R828S tuner
+ * answers the R820T probe, so it can only be told apart by its USB strings.
+ */
+static bool rtl28xxu_is_rtlsdr_blog_v4l(struct usb_device *udev)
+{
+	return udev->manufacturer && udev->product &&
+	       !strcmp(udev->manufacturer, "RTLSDRBlog") &&
+	       !strcmp(udev->product, "Blog V4L");
+}
+
 static int rtl2832u_tuner_attach(struct dvb_usb_adapter *adap)
 {
 	int ret;
@@ -1309,6 +1327,8 @@ static int rtl2832u_tuner_attach(struct dvb_usb_adapter *adap)
 	case TUNER_RTL2832_R820T:
 		fe = dvb_attach(r820t_attach, adap->fe[0],
 				dev->demod_i2c_adapter,
+				rtl28xxu_is_rtlsdr_blog_v4l(d->udev) ?
+				&rtl2832u_r828s_config :
 				&rtl2832u_r820t_config);
 
 		/* Use tuner to get the signal strength */
-- 
2.50.1


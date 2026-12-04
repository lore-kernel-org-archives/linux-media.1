Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373804;
	b=GPbD6N4xq4xi5qsGg6Nqlu3RusFOYxfWd71q4dXGazLSchl4ZGCVYNkJcmF9M992WeWd
	 cLTQJN4tl15CppKilCcpX4/mKlHMZOEqq5Wq8GYVMQIyHD0Fjj5QcuOU2+FEiZIs+VaY8
	 hMW3PN9SquRcAEu7AoFRZBYl4o0t4eF+4l3ZwmUIomwobL+B4S8PilpUorF21Zd+iPVCL
	 d9ed1ZMP35EoCapSXX3jZw/pwvgVOTH/Zpo11aHNZiu4t/R/PU+U1fELNfmMtvbdJitUx
	 TD764OON1Xiyy4mjlhTCYUWn9PMozfwGgpiIpizJm+/znjRAjHWyM6znBF2+N9gpsqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BfcwO5+EasfxzPpFCel0lj7+/TyoAOJupAGNVpw4/U8=;
	b=aYrJIn0qi1Vn9OniISb/n3IXoj1Hbk+/gcmy3QyvdQawHuAQy96IvnJJrwJcLYadhEiG
	 onzM1sksBOjLvfH9apxQGZOKqNgSC+qxI+BI25MxledOkyJZQEwgTZi+hKY6S5CATZlCS
	 Lhb1BLbqvOk/Iye0Tt4glbugVpyRzz4ThoKEWfC05iZRQIgYDCpo0vgc61rWHppmYtZ0B
	 iGvR6Z6UA54rsuzM36xfF5JPIIwGQY3+mXGHdx7JZMVLP/q6Y6te+dYfabUM04FJtPsPo
	 drrhI+my2a1Ci36kKhmVSMyYed+TZRMgoUGP0zHHAJ9KVISctOBE7NeC6hZ/73cjm7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tAMI59xW;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9727C606A682
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 08:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9727C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tAMI59xW
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0481b35c9so5282335ad.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 00:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373803; x=1796978603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfcwO5+EasfxzPpFCel0lj7+/TyoAOJupAGNVpw4/U8=;
        b=tAMI59xWNrIoZu0vFcm7OY5++Umavmp8xMTm1sDxFehotUoOqtZijmgYTiHuLmAV4q
         8hrgdR/TKZ2NEDjVJpjFgCuaCNG6XwpeTuTaNpWCnDCr1PiVvCZYKbIUnc1pDedO/DNY
         psgenRviRR5RCXnuRjk6jJu+f03jE/d+ymMgyvKz0JZgWf+wjl1HH5ks1QZKR/W7Funq
         +I/jqU86khDQMOpbIoqQ9Qd9RFFirOO/kzxjoMQzbmSITagYs6OyNTpIJ8g4uzi1EoFz
         iGclZvGLy5zyVwyM/vFkXXpriZ1Iq9DKzDtHr1HAG4/BC+JarCRxEmz3avNE8Adr9+wi
         5OCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373803; x=1796978603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BfcwO5+EasfxzPpFCel0lj7+/TyoAOJupAGNVpw4/U8=;
        b=Hlp6WA/XaLtbL9llSBwVNI+2a3IWqBjAGi2sGYYFF+8OZJfIGteCl7sq5UqmDq9WAG
         YwTgJcQwGxgCTtPQ+AP81W5WidnE53iab6XCpu9pqlvg0vRj5hLAXZoruiFforXK1Moi
         UQD6gRIrqY6wG/EbyRfKsuZb/RExZiwf8jo+d9sArSsMOVlc92PjX5QnDXDc4jjC5yPZ
         55Se1CcimwYm8mgeVsryAi7C58XIrwiREZLfjqr9JTHZW213QBPtZThu+Lsu/+Zsck49
         xzvD5YD1twn4O2pwxzQz00MqHnowFHEQo1GsFwpmEiQK2ADNTXh16erLfTJwAR+2C/Gz
         BQTw==
X-Forwarded-Encrypted: i=1; AL+hErHwXcADUn6x4rpoVxDGJ24HdGDwsmgz4243JmprCLX3U3ckGqSIA7zBdujcPoVvyWpfLb1zsxbOJJSEmw==@vger.kernel.org
X-Gm-Message-State: APuU4Z98A5an4RGrOjMok0pR9VoKr51XjuLZKY3hN0BipRqTV7TdqbsI
	x/Na6xXals3hQmub+waQqOq7XIGizvf/H7GBc6CjURMavdHVv5CHQlPWXl8EUg==
X-Gm-Gg: AZFdTZcnXFDbmrc0mpOdxzj9BnC7g2a7k0J5usudEbju9Vy40Z5Z8AgyJz35AGeQWyD
	H4QFHjgTvhGQ6RILKIpmmujyTOs4ht6uXpM6RshRqv2luhX9JOhbTFQtUsQQbp4wb8z9mZgKdGi
	XlV+qObmtb1S89ybX/HSKQpTeYnR1fUuL7uJlnCs90R8mm7EgcHwnBBANsn5SSMiJ58gL5SWP2C
	H3Hva5kTsXn3z7tZqmvVYyH3ohDHzoOlNNtmBmI+iy2mtjk+8KJIk5CK0o4EW5w86QUNZz+PBPv
	KQ3m7RvNIduP96Pc/aAn3gMh0kn1ubcqu4hO1vDh2bx83Ps2deB6nQecJy1E+excif4C2n0JNuQ
	fePwgvHDGpiyHBuG7kwvURyLuVh7XHc7XCMqo0MmoM2ThUb2zcukqNgbUZxdUlFdZNuG0vBcoaB
	U7u8Xw7t9qJdRqiCerdVkSm8g7WRs03vK26tTlILNnaE2O9VeEDQoygaVLvvQZl+iXFZ6ryrnal
	hp5pJpHXiX0kZ0ecXzWdFhO7LLFfMQDpHeHCfTgr07+cIG0gjm9Y/XjZ9masd/RtdwVvz0kdbUV
	v0tv0EozzA6WOoNAB6NBO2Rh7iqJT8HeJP/eq3ezqEt1Ag2mWLDOGYtltgfy/WqLREmEJalpnJU
	=
X-Received: by 2002:a17:903:3788:b0:2ed:12af:13ab with SMTP id d9443c01a7336-2f1ba1953a3mr10322145ad.60.1796373802761;
        Fri, 04 Dec 2026 00:43:22 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967c19sm7834905ad.69.2026.12.04.00.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:43:22 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH 3/3] media: saa7164: check the video input in the firmware reply
Date: Fri,  4 Dec 2026 16:43:12 +0800
Message-Id: <20261204084312.3053621-4-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204084312.3053621-1-maoyixie.tju@gmail.com>
References: <20261204084312.3053621-1-maoyixie.tju@gmail.com>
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

saa7164_api_set_videomux() passes &port->mux_input as the buffer of the
video mux command. saa7164_cmd_send() copies the reply into that buffer,
so the reply replaces the input that saa7164_s_input() checked. The new
value then indexes inputs[], which has 7 entries. A reply of 0 or
above 7 reads and writes a stack byte outside the array.

Return an error when the value is not a valid input. This skips the
audio mux and the unmute.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 7615e434aefd ("[media] saa7164: add various encoder message functions")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/media/pci/saa7164/saa7164-api.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/pci/saa7164/saa7164-api.c b/drivers/media/pci/saa7164/saa7164-api.c
index 6eef1e98b4e6..05b6a4217349 100644
--- a/drivers/media/pci/saa7164/saa7164-api.c
+++ b/drivers/media/pci/saa7164/saa7164-api.c
@@ -439,6 +439,9 @@ int saa7164_api_set_videomux(struct saa7164_port *port)
 	if (ret != SAA_OK)
 		printk(KERN_ERR "%s() error, ret = 0x%x\n", __func__, ret);
 
+	if (port->mux_input < 1 || port->mux_input > ARRAY_SIZE(inputs))
+		return SAA_ERR_BAD_PARAMETER;
+
 	/* Audio Mux */
 	ret = saa7164_cmd_send(port->dev, port->audfeat.sourceid, SET_CUR,
 		SU_INPUT_SELECT_CONTROL, sizeof(u8),
-- 
2.34.1


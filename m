Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106050;
	b=sMaJNq6RvNJoiOstyGVxcR6Lyd8/WJDc+1dO7sKjmkqATnCHDk70G075Ft474RYrMMyZ
	 WVEWc6+Vt8ZUWnsrIbvCYU5FZNAOk9oQanpUMcvY0wvpWqOLZl5ntyDJH3eaNPE37Lon6
	 tnBfju6vzBkFsUmls44pqh8/7QLz47mpRpJsYpJL/fDTymzpxvK7F7H/dfHVhM75p1u/w
	 uQDAHoWMyNwuqdDp5ZX2IZq6FM39nkyqg3ZBqQpF/nWkSFDYdQFhJ9dsHosHKd9yP1lor
	 IU2PGMxca/rB7XQdBWbWCMMhnzY23uoRL5NazEgq/dqCAvq7VIJBWrlu8CfVu2wwjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=TxNRG+Euknlmw52vIvHOcIy+6K3hQ6FK44W0j9TGTrA=;
	b=Jvskl/A9fnOpH0i9MwNxauDgOY9+7Cmd8+KNJs2rw2bxWwIVdvJJe4zVJUaz9/IBsm3S
	 tWD4/MDZio+DfCnd5JTd4wfh/c6ri4CECwWs57y+xG9zh1DBYkLzyBvakQwCU1jskwXoD
	 /L8528AwgrHAQ0dzyvSmd38pXPw8gPUszlRBKE0wkzGCOVKiCYEi+zhDBz7id9AXsuLBt
	 iEqJZ5vrvRvr8/DVVXQo8bXCPJVEsl6ePuOCSsrWVk0WvUa8un0moUcQXdecJkfMP7g++
	 Oc5G9I/uDVminu6pCY90H9xOCXBQE0ehL7kjlz0RCdj+sOtqA5dqQMxJHDW40bGCwsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XL2raxCU;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C97606A337
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 06:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C97606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XL2raxCU
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso814229e87.3
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 22:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796106048; x=1796710848; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TxNRG+Euknlmw52vIvHOcIy+6K3hQ6FK44W0j9TGTrA=;
        b=XL2raxCU0pCLi7N85W6t8LJ51tbZuKEnBUhxLos2VZeX8/RjfVEPYJACI4dZZTrHph
         rQru8ItwVtVKkdbP87kddK6ckyR3dLRU45MhOr9ZzDWYRe1ffYSfhnFZIcOqlpbpq0r0
         5DjSyed2ApEYHMYA/mIcQWqRR49TKOYybwRyI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106048; x=1796710848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TxNRG+Euknlmw52vIvHOcIy+6K3hQ6FK44W0j9TGTrA=;
        b=W/PMwFXKktPPPGkVB06QmTbFLzEh4lQ4shCGxHlVVmclKJ5btEnGTMaSGR8HmIF5FC
         5aJ6D96bJenvB8FuhvK5kxsPypdwlnqKiarIGdcm4qhL9F84GJXWFgRvlhJdGi6m7Tn2
         oem6IdqSdE1JJT/hRzk1TDN7zM3Jce3yLVeTKboT7dvdOjQYsr3C4K3mbLW+8q/7Ytbm
         UheXii0stqu9B+tsSatFeXAf34hNRB5NqAmRO72wV84PdtpUwjUHry0KHG22s2e1VmEd
         t6p4hPg+DB9XAed7sNFTJrOYieFhoSk0pK2C8ZazCf3oql4nVx4cIQVM2j1cg1q+Ly6S
         o4dQ==
X-Gm-Message-State: APuU4Z8k/j62j/Y5o9yq58jFDLyOh5t5rrGxIgvzDpQFAccHpDJOcwty
	tFA2tbH7Zw2xKhnwcEtKl36l3XqDEF44JTxBvWcntWKDAS+CJxEJVnOLgiSQt3sPEQ==
X-Gm-Gg: AZFdTZdRf12eT0lHU3n0J5vazKmm0cJiu4SwmAn+MOsuJmr6ObKCeeOUCd6kMLzErbS
	l9FSpYT9UOr+5I+UC0jXmIIlolLUueD7uG2o7gj6uIRESQehDa4QhNwo/CP3Smya6JNQD0YvH9+
	NKblMHpC9o3gVxpZq1dNWsDSd+Kn+xUf2cnt96gCumOn7VB0nSJYe5S91e0Sis9G0lQVr01jxOT
	CIEZwDynG+qfe2r4kQBAv/ZtxyTkxKRNbPOR5tahAdU5PN7CyqaqTRWuwMXFVaH8KpycZ5RMWAa
	Pj3dgrA80octkIpmovZbgBMekEwqgJOcRzxUMzgC8igdHH0IXdWWmtJRiHviIcKd0AEfisHWhXT
	s/Tm9NvCx3G4uFGBqjpYd0aemNnvSisstzEh/+NBAWverkLE5ZOY6siiwiq5kR5pRRgAFM2OwLA
	585Ql7PojHtwU1EoXuXwMLOJdJj/S+A5HTBRUsHgRg5LT62H4HUpyoBevJhYl1ShIj48Q/roO7z
	wR/NVwbdu0buHCiQM8o1kwUJGu2piHqC9HSKOc0/xJsL8YPZq2F40c6fH4Udp7yAFovKtx6BYxv
	+K4+6q8GB1jey3oG/nlZNx18dw0YvRBdwhNVl4y9JPkhkfMzyjlIXhemyoh1QJVpAHfD1qOYMiY
	6a5DK5h4UtFIJmGp7T4ggZlqnJWzK1F0=
X-Received: by 2002:a05:6512:6811:b0:5bf:a209:f81f with SMTP id 2adb3069b0e04-5c1bc8227e0mr8193293e87.37.1796106048289;
        Mon, 30 Nov 2026 22:20:48 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0176fcsm8663364e87.34.2026.11.30.22.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:20:47 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Tue, 01 Dec 2026 06:20:45 +0000
Subject: [PATCH v3 3/3] media: uvcvideo: Enclose UVC_INFO_* macros in
 parentheses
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
Message-Id: <20261201-uvc-sorted-v3-3-a68b2f3afb08@chromium.org>
References: <20261201-uvc-sorted-v3-0-a68b2f3afb08@chromium.org>
In-Reply-To: <20261201-uvc-sorted-v3-0-a68b2f3afb08@chromium.org>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ricardo Ribalda <ribalda@chromium.org>
X-Mailer: b4 0.14.3

Wrap the values around UVC_INFO_QUIRK() and UVC_INFO_META() in
parentheses to fix checkpatch.pl errors:

  ERROR: Macros with complex values should be enclosed in parentheses

No functional change intended.

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 drivers/media/usb/uvc/uvc_driver.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
index 81373cafad2c..4ca3502df2a2 100644
--- a/drivers/media/usb/uvc/uvc_driver.c
+++ b/drivers/media/usb/uvc/uvc_driver.c
@@ -2536,9 +2536,10 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
 	.quirks = UVC_QUIRK_FORCE_Y8,
 };
 
-#define UVC_INFO_QUIRK(q) (kernel_ulong_t)&(struct uvc_device_info){.quirks = q}
-#define UVC_INFO_META(m) (kernel_ulong_t)&(struct uvc_device_info) \
-	{.meta_format = m}
+#define UVC_INFO_QUIRK(q) \
+	((kernel_ulong_t)&(struct uvc_device_info){ .quirks = (q) })
+#define UVC_INFO_META(m) \
+	((kernel_ulong_t)&(struct uvc_device_info){ .meta_format = (m) })
 #define UVC_INFO_VERSION(v) \
 	((kernel_ulong_t)&(const struct uvc_device_info){ .uvc_version = (v) })
 

-- 
2.56.1.839.g22a8290db9-goog


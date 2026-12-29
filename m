Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551907;
	b=DX7PJB/SuiE8gc2QDnQzNiS73AzKuNB9krULRyDvN92EbKTqhzdsIaBUAGJHxde4+ciB
	 RXeUb6PWFSZ/h4FtLadHyTAowebZaOlXpkSoUYAswiXi2qyXTHPustKf7wX4HufHTZRLp
	 K6PhhLQFcBbJtWGg3PPbF4UhiHtFHKBA7T+42+MIYenbJ6uyatQGasu4xZyVv7wI8Nl+Z
	 CFhpCeo6eZSspSbEuxmuIhq4BUaYq4lN99gt9mjMRZoYKuRkLiFR9LYpNtoccfk0Olipd
	 gr8LWzYCB7HOpfewL7HSFy1po380Sa78XSsQCuTOCm2AmO72cuQJ+qkjfMfZmXmj8Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iJWono4OL4sfdgwVkSdWyLBIJAEroUh7fA6p0nv2RCc=;
	b=4eko8pBOt6H4q0PZt2h0H4Hms23stvVpgcJeMzNm8Mi9w1jB+WWra+of7VfEJ8odjUL8
	 QDcxba1Qdm0Ax/7cm0p9VuSlwQAXh7N/9V402FM8xflqioNBSzJD1lMMVlfuQOJ+/iv8c
	 Jt6C5IrpGHv0qXpEdSfbktyOW1e+8tLPt/5Twh2wf8T3D2vb93RdK11rynccFXJURbEPw
	 CMM7ovh5sYeE/7sTCwy1Gv3Z574R+cWOI27VpzfWvW9VTfZSkSPKVUXVVwnF3LehAexHT
	 npSp5HbPPDYIjRKYnKKLV74O+HdViSWTJir8U4tGPSqjTd6B0lG1btL7IZoQ6zvm5aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KobTE1O9;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F3C606A687
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 13:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F3C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KobTE1O9
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so51598255e9.2
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 05:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551906; x=1799156706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJWono4OL4sfdgwVkSdWyLBIJAEroUh7fA6p0nv2RCc=;
        b=KobTE1O9QYDTfHCtE/mddxkZfsW0TB8BmNpJq0e3yOLXNVOPueTXph+Sk69SDuvhiW
         6DSkAu2tbJXIzMLD+MybicuEkMHdwMaUIK5FvVHESDLPGgU21BnWVaZhPOooChgj6aYz
         i6QZrwLwt7XW0rrW7RIynQrfyyZdryG4uop/JqkInetDRklloZ1yqsRemkz/KGVpVKMS
         wIYPp+/JA2qzbPOYR2fvRNL/yp4jY2UxgoYyp1glLtyI7AFaZVmQhM/NoV+8H0wepyOC
         Wce3XCS9t+bA3w3Dc72Jo+qUFRLlC+lgdxsGiODHoSUgx7txryVjaTmXvYCu6ulKyEuW
         l7Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551906; x=1799156706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iJWono4OL4sfdgwVkSdWyLBIJAEroUh7fA6p0nv2RCc=;
        b=VDsuCbtB2s8gwl5/+PDHEhmTjYGfnwXaWqpVZWNv7OMjQZncqq4dtZ7zA/PXP8EjHd
         KUUvC9+AJERNoKuIHbUB47GrkrG5lI2ZDDvgfNr7j/c0cubjfmM+KMI90wGdqhj3iPe/
         LYkfKZz461pYodiTvCrTQUPZ1i7wydpxSUPrw/XxW3vRdhPXXV90Qke1wSj4rgFhH8bE
         gTM59pQyHjXWq5Vq7Zj86V5IRkeeEA8AcFsiNUdvJwL2C9kxtmm3Qp3uR8bxbMRVXXdL
         Z8puQGTRNtcG34blAbCiBARuJvJeCKr65+2hgTD//a8EcsEBE9A4Wr+6UCebc9gyTJpE
         72UQ==
X-Gm-Message-State: AB4q+uFFE7ECQc5ei/l7XqCYkkAaiSdT2VmBsQ0HYv3OYT6yL3s0rLvD
	SFCtHk+VQo1c3O8+779SglhqnzfIHUGG+tId/eojY3yM2LzCE8UUkkHIivLlhUfn
X-Gm-Gg: AZFdTZcX0mPj2bdD6lbqqhSu0FF69GpXWtbgM6OuOXeZYwFMQmCbkN7Aye2b+edHhQF
	zunvi/LL8vB7Wt8bz/ieei3TcMVbiJmsaQqPWUwlD/LGyDXefbVptIik5xXDwlIrpM6k7TLrrmz
	eGFfDkbgxOUDCNMsdkQP+Kbv4tN62i+cZmU7hW+leX5f2uQrKbPtg64cWW4TCsg9ObRGY06tP0f
	IoYV8vqV2oGWAVscsh3bGdBs9/F5a4yuD11ZtRbXHOxY9LOJmbqN7qT4A+ExyFpWk6BeJo9Ks4W
	twnHXGiN/UTmDQwTNiGVGXnSLZvIRZmN85pHChhND57El4d+k95LXlrVtaz4BiyeIH8+fDYk2Av
	QYgDwiu1uYStCE7ptN5cEVYTpi8betxrZ1Q+b7Sepq7kdkBTiBc7QGY+ziVNyluKvt4ZUXpcwNh
	YkEmNt3yu7C7l3rZogZfwK9LoZyNucOyggiPZ5qF5Wm5hs08QAiE1xBKbYsqC2yzBZXK+g7Rzwp
	dMIDU0aatiypWyj/G474GczDkuezzreNIfC+DSYLO7hKObMioy6b1KksmF7wYzULz+TEo7fGNge
	jiWq9BJbTMykXpiydRMnz109UEjDtlc3aBucxpWiKAVVbBdIFDLQbbLYzlAPSXbaoMYvLOevFgt
	YhzBAfi3k616g9NTafh285XOSabJMId2Lr7QltADT4P8pmjGgUyMtBS9p3tVaQ0Gv9lRy7PZdqX
	e1ih76VEfHcrmm6p0FQnu1/kMNI9nWPWZ+mX/0yD13qB14ZJH+9Q8qLkS5eObGEXmRH+qtLfKUK
	63sHKyvaWbYEWzeQYaSbsU=
X-Received: by 2002:a05:600c:4692:b0:4bc:316f:8cac with SMTP id 5b1f17b1804b1-4bdcf8bd5e4mr389642085e9.5.1798551905416;
        Tue, 29 Dec 2026 05:45:05 -0800 (PST)
Received: from localhost.localdomain (120.106.67.37.rev.sfr.net. [37.67.106.120])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm764485935e9.3.2026.12.29.05.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:45:05 -0800 (PST)
From: Jose Luu <jose.luu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Sean Young <sean@mess.org>,
	jose.luu@gmail.com
Subject: [PATCH v4l-utils 3/3] keytable: add keymap for Samsung AH59-02710A soundbar remote
Date: Tue, 29 Dec 2026 14:44:21 +0100
Message-ID: <20261229134421.15170-4-jose.luu@gmail.com>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <20261229134421.15170-1-jose.luu@gmail.com>
References: <20261229134421.15170-1-jose.luu@gmail.com>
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

It uses the samsung36 protocol. All 17 buttons were tested with
gpio-ir-recv.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Jose Luu <jose.luu@gmail.com>
---
 utils/keytable/rc_keymaps/meson.build         |  1 +
 .../rc_keymaps/samsung_ah59_02710a.toml       | 22 +++++++++++++++++++
 .../samsung_ah59_02710a.toml                  | 22 +++++++++++++++++++
 3 files changed, 45 insertions(+)
 create mode 100644 utils/keytable/rc_keymaps/samsung_ah59_02710a.toml
 create mode 100644 utils/keytable/rc_keymaps_userspace/samsung_ah59_02710a.toml

diff --git a/utils/keytable/rc_keymaps/meson.build b/utils/keytable/rc_keymaps/meson.build
index 51ad2df..eda5722 100644
--- a/utils/keytable/rc_keymaps/meson.build
+++ b/utils/keytable/rc_keymaps/meson.build
@@ -119,6 +119,7 @@ ir_keytable_rc_keymaps = files(
     'rc6_mce.toml',
     'real_audio_220_32_keys.toml',
     'reddo.toml',
+    'samsung_ah59_02710a.toml',
     'samsung_ak59_00125a.toml',
     'samsung_bn59_01385b.toml',
     'siemens_gigaset_rc20.toml',
diff --git a/utils/keytable/rc_keymaps/samsung_ah59_02710a.toml b/utils/keytable/rc_keymaps/samsung_ah59_02710a.toml
new file mode 100644
index 0000000..e044824
--- /dev/null
+++ b/utils/keytable/rc_keymaps/samsung_ah59_02710a.toml
@@ -0,0 +1,22 @@
+# Samsung AH59-02710A soundbar remote
+[[protocols]]
+name = "samsung_ah59_02710a"
+protocol = "samsung36"
+[protocols.scancodes]
+0xcf000ef1 = "KEY_POWER"
+0xcf008e71 = "KEY_MUTE"
+0xcf00ee11 = "KEY_VOLUMEUP"
+0xcf00c936 = "KEY_PROG1"  # D.IN
+0xcf0041be = "KEY_UP"  # woofer up
+0xcf001ee1 = "KEY_VOLUMEDOWN"
+0xcf0029d6 = "KEY_AUX"
+0xcf00c13e = "KEY_DOWN"  # woofer down
+0xcf006996 = "KEY_BLUETOOTH"
+0xcf00a956 = "KEY_MEDIA"  # USB
+0xcf008976 = "KEY_TV"  # TV SOUND CONNECT
+0xcf00d12e = "KEY_PREVIOUSSONG"
+0xcf0051ae = "KEY_PLAYPAUSE"
+0xcf0031ce = "KEY_NEXTSONG"
+0xcf00b946 = "KEY_PROG2"  # Bluetooth POWER
+0xcf00de21 = "KEY_SOUND"
+0xcf009e61 = "KEY_PROG3"  # AUTO POWER
diff --git a/utils/keytable/rc_keymaps_userspace/samsung_ah59_02710a.toml b/utils/keytable/rc_keymaps_userspace/samsung_ah59_02710a.toml
new file mode 100644
index 0000000..e044824
--- /dev/null
+++ b/utils/keytable/rc_keymaps_userspace/samsung_ah59_02710a.toml
@@ -0,0 +1,22 @@
+# Samsung AH59-02710A soundbar remote
+[[protocols]]
+name = "samsung_ah59_02710a"
+protocol = "samsung36"
+[protocols.scancodes]
+0xcf000ef1 = "KEY_POWER"
+0xcf008e71 = "KEY_MUTE"
+0xcf00ee11 = "KEY_VOLUMEUP"
+0xcf00c936 = "KEY_PROG1"  # D.IN
+0xcf0041be = "KEY_UP"  # woofer up
+0xcf001ee1 = "KEY_VOLUMEDOWN"
+0xcf0029d6 = "KEY_AUX"
+0xcf00c13e = "KEY_DOWN"  # woofer down
+0xcf006996 = "KEY_BLUETOOTH"
+0xcf00a956 = "KEY_MEDIA"  # USB
+0xcf008976 = "KEY_TV"  # TV SOUND CONNECT
+0xcf00d12e = "KEY_PREVIOUSSONG"
+0xcf0051ae = "KEY_PLAYPAUSE"
+0xcf0031ce = "KEY_NEXTSONG"
+0xcf00b946 = "KEY_PROG2"  # Bluetooth POWER
+0xcf00de21 = "KEY_SOUND"
+0xcf009e61 = "KEY_PROG3"  # AUTO POWER
-- 
2.43.0


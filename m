Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551905;
	b=W94ya4s6blffql/Vsn8lJeY+1s8ES3IJxXv03MoxdwX4jdoDppxWzOvvqaxZ8hEI6t7D
	 OI76a++5AzNujQNiqAJEnRUlicXXmhR4agxYg38kNZpcbal4KKKSEjFVme514+Fgsyjsp
	 W37g5S30WebYkzFqK8FNsdS7gjSAdSOq4cFDNjoQwtCqzOLRCvHlUeCgU4486FSpckvDy
	 XQP8TSE4BjfqtrzbSFg+E38cXIYFzlfb7K0r92LmWknbDPP//O5TxapQ6siaxTMVKuHX2
	 ld5aYBDPkJ9eakEjsUKheOunpBmlLeWECMA77hnL5FtRmMr84r3xy39mGgnJYIE3YPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tIPe8PUYXULn2UTJFwIrvT+KczKl4tkx2kA8uC+yFI8=;
	b=p2GvtfxjtpFS0fKxPgiOGLhTeiFLQ96HH48JRD53ekjzRcUAF964X7OfLUFm6N6ZHnA5
	 oJGHR5tzVyY3fVHqs/qSu9GDYFKwkMAQRbQMVPzi8U009i1p4L4o8BAAsi+NBaTTTVxJ2
	 ChvNDxdpRgp2QcFlF+nDi82HV+ulEVrGQLep1J5X0w7LxPmMf5eF4BnBSEcoJe5WAb+lX
	 kquXRpymcSrzVMDdneMVQrZaW8KUxTDBiVyX5wjK0PNyonr2PZ5fS2HOmOdPWkyLDaS49
	 ZBWRwKbb4zN+KNXvQyu1kUDpV3eEEy0iDc6nuZ30UNpd9uoSuwMZlxYSr3yI8vbaFrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcaBcInU;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DB7606A682
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 13:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67DB7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcaBcInU
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so38680515e9.2
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 05:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551904; x=1799156704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tIPe8PUYXULn2UTJFwIrvT+KczKl4tkx2kA8uC+yFI8=;
        b=gcaBcInUnkmiunpwV5IEFfsNvlW/9Y2iLWeSMjS4VQy3GgUnBp/GBBG95hKZXSHNhM
         CvrBRrxnTzUicaKwDizHdd/JefOl7uQx08B8T1TewaMJhSH1UnSWS7irx6/lyhA6TUWX
         macAZHxHMREWnWGrmUEhESwkvRctbY6lML2qyZIJ2Bfp2UAAqQ0cO1ElBfD2XfaoGixv
         lPaf943fB7T66xnhxYCcv+92BRQO66eIAPSlBebcRRmJwDHef9c154YY6nv/o5bPxKyO
         eoCdCNxR2xDyZiDLfVZLMgNUn+iyZ+YRK8Ca4f91B2IymwjHYvsW0l+AIbTGDD8Q7Oxd
         0+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551904; x=1799156704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tIPe8PUYXULn2UTJFwIrvT+KczKl4tkx2kA8uC+yFI8=;
        b=SEW/JGNUx/PnjxXlVbaeq3pNymMsSfwSAUiE/5HCvdRItx/lZQX6MB+HVB4QsOF3Mu
         layLqVwjGzkMC+uGTXSsq0O9vV33VHWIXLH3ZGhp0ZqXLYGXlJQ8vC7U2mtqL66upPLl
         122BmtSwY7VT/ic/1H2M9nENE8VbQetaWjNQctsIdFnYCcHJrKWXdAK6gAtZbdkR7CFI
         F3TB0h3GO1FBS3SvfnAZOCxlsT7mulfalk4CVQ7i4ImMdBNG2u24SkOWjjo2txnCCNTG
         fE9VEu0taL0CvKvqapy9HDlZY42k03KzloGIFM+F9el3eBljEg2dAmdqva4rdO7yDkCD
         IK0g==
X-Gm-Message-State: AB4q+uEabH38eW+eZMp+rirrp6ay4ob6vsZBHhX5KZ7Mzfw8NBu3K769
	0Fd0ObJwH8mmV4+clx0Ycva1e34LdwwGXQa/E4qJ9QQrRqCAH/BKc0FZ3qX4c7hb
X-Gm-Gg: AZFdTZeqRVyI6x+pVyzhIxI4aeMWkjBhlasK2KAtP+CRNBaUG38WiKb7gjVHfInuLsx
	/d5vkSd/6Y7HH309HsdlnDLbLXL7GsBOmoQxLJ0H+j1Qwh7bKmAzrN933sW+9r7y0o/K5Tjhgp8
	SI01AS734x2yoaMDrB63a1RgOYBf+Q+HVNDGVjO0Nusp+8K52jshVTHHvfV+qPPcVWyUvhsKeio
	YoFC/7gXoI0xaMHLWkmI1QDMdi0phHlPH/A3n6JSgu4Q1aM9PwvVkgK00Q/XFmQ8dd4TT8j73wg
	oopkme7ECC9vEvFFyAlJjJsTs/6ja/PemNo4KaD9WwC6xLCGhJtwBPQS6Fak5nWMIjLArt4Qk1w
	Pr6tM2NEcJ1JtvEUjj+OwC+hjQBfKq0qgkCwX8yT4wIiwjyxplWjJj/BxmQse4j4D+y2e8Dqh6M
	7nwS29Yvhbh4E5614LWlSqPRneXT8p415SpEK5nBglGgKKqt+VyGgvXtpCjSBhedwBQPxnpzU8D
	PD0kYQKYE2T/Jl3+sUDzsNk17i+FeYDXl2ChQGlH08X9zkoLIBfKj9jBXwTn8l6y5poaTZkLk4Z
	w7JKYDZw6MjGMOprbwpPJBxZcn5eY9k2bH5iKNDDen6Gj//ngZMhyh2kR82uBTIjbHiRHwYNTHR
	7brjWT+I0sMSK4ANfPkWyylx0WIFCuOr1pfIcFcbK/eVMCgsGK/mGeY8q9BvGJ8d8DpfuF2aM3g
	S9uw19T/zxWVCGL8qdhYyu5rloBPAmzQvgMznG3KR9YOTMkeFji09Ld+qE7EX3gfs5EpTdqk98P
	w==
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id 5b1f17b1804b1-4bdcf85bcfamr292400955e9.3.1798551903757;
        Tue, 29 Dec 2026 05:45:03 -0800 (PST)
Received: from localhost.localdomain (120.106.67.37.rev.sfr.net. [37.67.106.120])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm764485935e9.3.2026.12.29.05.45.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:45:02 -0800 (PST)
From: Jose Luu <jose.luu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Sean Young <sean@mess.org>,
	jose.luu@gmail.com
Subject: [PATCH v4l-utils 2/3] keytable: add keymap for Samsung BN59-01385B remote
Date: Tue, 29 Dec 2026 14:44:20 +0100
Message-ID: <20261229134421.15170-3-jose.luu@gmail.com>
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

This is the Samsung Smart Control remote for televisions. Volume, mute,
power and voice use necx, the other buttons use samsung33.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Jose Luu <jose.luu@gmail.com>
---
 utils/keytable/rc_keymaps/meson.build         |  1 +
 .../rc_keymaps/samsung_bn59_01385b.toml       | 36 +++++++++++++++++++
 .../samsung_bn59_01385b.toml                  | 36 +++++++++++++++++++
 3 files changed, 73 insertions(+)
 create mode 100644 utils/keytable/rc_keymaps/samsung_bn59_01385b.toml
 create mode 100644 utils/keytable/rc_keymaps_userspace/samsung_bn59_01385b.toml

diff --git a/utils/keytable/rc_keymaps/meson.build b/utils/keytable/rc_keymaps/meson.build
index ce8edc4..51ad2df 100644
--- a/utils/keytable/rc_keymaps/meson.build
+++ b/utils/keytable/rc_keymaps/meson.build
@@ -120,6 +120,7 @@ ir_keytable_rc_keymaps = files(
     'real_audio_220_32_keys.toml',
     'reddo.toml',
     'samsung_ak59_00125a.toml',
+    'samsung_bn59_01385b.toml',
     'siemens_gigaset_rc20.toml',
     'snapstream_firefly.toml',
     'streamzap.toml',
diff --git a/utils/keytable/rc_keymaps/samsung_bn59_01385b.toml b/utils/keytable/rc_keymaps/samsung_bn59_01385b.toml
new file mode 100644
index 0000000..77f640d
--- /dev/null
+++ b/utils/keytable/rc_keymaps/samsung_bn59_01385b.toml
@@ -0,0 +1,36 @@
+# Samsung Smart Control BN59-01385B (RMCSPB1EP1)
+#
+# Power, voice, mute and volume are sent as necx, all other buttons use
+# samsung33.
+[[protocols]]
+name = "samsung_bn59_01385b"
+protocol = "nec"
+variant = "necx"
+[protocols.scancodes]
+0x0707e6 = "KEY_POWER"
+0x0707fd = "KEY_VOICECOMMAND"
+0x07070f = "KEY_MUTE"
+0x070707 = "KEY_VOLUMEUP"
+0x07070b = "KEY_VOLUMEDOWN"
+
+[[protocols]]
+name = "samsung_bn59_01385b"
+protocol = "samsung33"
+[protocols.scancodes]
+0x0707d2 = "KEY_ONSCREEN_KEYBOARD"  # 123
+0x0707ef = "KEY_CYCLEWINDOWS"  # multi view
+0x070768 = "KEY_OK"
+0x070760 = "KEY_UP"
+0x070765 = "KEY_LEFT"
+0x070761 = "KEY_DOWN"
+0x070762 = "KEY_RIGHT"
+0x070758 = "KEY_BACK"
+0x070779 = "KEY_HOMEPAGE"
+0x0707b9 = "KEY_PLAYPAUSE"
+0x07074f = "KEY_EPG"
+0x070712 = "KEY_CHANNELUP"
+0x070710 = "KEY_CHANNELDOWN"
+0x0707f3 = "KEY_PROG1"  # Netflix
+0x0707b4 = "KEY_PROG4"  # Samsung TV Plus
+0x0707f4 = "KEY_PROG2"  # Prime Video
+0x0707df = "KEY_PROG3"  # Disney+
diff --git a/utils/keytable/rc_keymaps_userspace/samsung_bn59_01385b.toml b/utils/keytable/rc_keymaps_userspace/samsung_bn59_01385b.toml
new file mode 100644
index 0000000..77f640d
--- /dev/null
+++ b/utils/keytable/rc_keymaps_userspace/samsung_bn59_01385b.toml
@@ -0,0 +1,36 @@
+# Samsung Smart Control BN59-01385B (RMCSPB1EP1)
+#
+# Power, voice, mute and volume are sent as necx, all other buttons use
+# samsung33.
+[[protocols]]
+name = "samsung_bn59_01385b"
+protocol = "nec"
+variant = "necx"
+[protocols.scancodes]
+0x0707e6 = "KEY_POWER"
+0x0707fd = "KEY_VOICECOMMAND"
+0x07070f = "KEY_MUTE"
+0x070707 = "KEY_VOLUMEUP"
+0x07070b = "KEY_VOLUMEDOWN"
+
+[[protocols]]
+name = "samsung_bn59_01385b"
+protocol = "samsung33"
+[protocols.scancodes]
+0x0707d2 = "KEY_ONSCREEN_KEYBOARD"  # 123
+0x0707ef = "KEY_CYCLEWINDOWS"  # multi view
+0x070768 = "KEY_OK"
+0x070760 = "KEY_UP"
+0x070765 = "KEY_LEFT"
+0x070761 = "KEY_DOWN"
+0x070762 = "KEY_RIGHT"
+0x070758 = "KEY_BACK"
+0x070779 = "KEY_HOMEPAGE"
+0x0707b9 = "KEY_PLAYPAUSE"
+0x07074f = "KEY_EPG"
+0x070712 = "KEY_CHANNELUP"
+0x070710 = "KEY_CHANNELDOWN"
+0x0707f3 = "KEY_PROG1"  # Netflix
+0x0707b4 = "KEY_PROG4"  # Samsung TV Plus
+0x0707f4 = "KEY_PROG2"  # Prime Video
+0x0707df = "KEY_PROG3"  # Disney+
-- 
2.43.0


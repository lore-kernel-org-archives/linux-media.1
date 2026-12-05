Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796506083;
	b=A3Q0dLnGwMKkWbFfi8659La9/Pyx+RXJy5gRQWrheZklZ0lWB1phvnU3OBqEnZ1TlnkJ
	 J5ls1nO9SfFpn4SEGThhbl/5zy0y9WQKFzBJkapMx9lgbFL6Yta8AAuBdZ5V9D2IUxGRf
	 znfbaJXM3erOvctlBXKbSdUsbjc+3apIpJnR4D34U8h3PrqjL3Tqb2HiB16SSPH4bIAv1
	 cKLd8NgKhY2Pu62EQ/x1d0Hdb8wdbBplV/v4f1+eE2tWJ6YCoTcPWFW8GekJ3x5pPKwEl
	 MaSOqy+MXq6/z0OSVDS6i7i+R6S7S6YeOwAT/xD6XUA6jYM/kCx6XmTBdFHHbJ6lIDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pJp7U71iUldKU5NelZcyaNxlMfpm0XzUqyHrVwyqmmo=;
	b=hsNHt/RONwgmUfrgVNqGv1KX8RX22waI9AliTzP8YsWa5tagpLQ1VAUkDUcLcFBwxkkJ
	 Io2OLlr6BrDiGj7wNmluHqftOjhE1Or3Ed6zGW8v485nNo8lMqv7VhJLPx3zQs2bnvUul
	 yvxOVyThELvrnzexewISwE9vMyyjiqcMnThfpveOE1E7yRhWndBVDo09ETqzvi4DYuZ7j
	 H2VthMKXobn3H/8kBlcL6yb6s2Lhq1gneag+z9F3w4l9K38vFg56kv+mHso1xzpkVbXTP
	 Hb5tukQYrIUW+zYBDSlf2dFlCLWX4ZpWBP9ooftWLyYMOfVgQltE9FnWRiT0DMjfuSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJryYBBD;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1C4606A33A
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 21:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1C4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJryYBBD
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so12375365e9.1
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 13:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506081; x=1797110881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJp7U71iUldKU5NelZcyaNxlMfpm0XzUqyHrVwyqmmo=;
        b=AJryYBBD9lZOLHCNsLwDfEl/5wVuM4B63oJ0ztk3cZgv+dq1t/FEpW+UxFx7wR8PXG
         N4wXlv6HO7MxZfYmKd/Cihk1DyjAm2ODtucrNLGSdGefnTwBew1E5gIs0jgPJRHK9M0H
         uOVaQ1ctF8TFaTcP7CRjQn0lo2Pc4KbIJYTU5n7YXIZbNoQ3M0W2TfarlggkrmCY9WuQ
         ubdAfodOSO3nm2ktuvquwG+nHlafLqHjysA+OrNjAufYGjt4EadmvrzOd8pD8g+Phu+r
         YW+xxPJjs/HJ929neLEjQHVhTCkw+M8vpbA5yH8j+VY8x8OVyDzJUZV3PWeLQtT7Z80e
         hElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506081; x=1797110881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJp7U71iUldKU5NelZcyaNxlMfpm0XzUqyHrVwyqmmo=;
        b=huSBlW27CRwqWD12rYOwHkgAlpckd4UMZDeWpGLwh4rOicWcsRy4fv5hjolL9Po2Tv
         hFlMiIuLw6oJgvwTVgElJiXle3S2WEdRT++g5b+btz/7o83820exjoCrvHfLbestcpM6
         YLQGwSmyiQASjeKMaKUm+TWjFULNlgfCQd+lIxoz3z9aGxO7b1D896hDTWHHVxa6N0ce
         m4nst2Uox38L60+J7Z9+XZ8O08oOJFuZCCMRRPIsbwE3coEbtnacEuWtwhLOe4A8R1YK
         RNdqsYXhbzUfvybwr230VEiDNi/x1xb4/wvW5NKIfnfS4irkr1/4D6tWfe4T0UpxlIhE
         MSAQ==
X-Gm-Message-State: APuU4Z+FVoiqvpCjunYTECiRe6Xs0c3U0K3h6jD1XTaNOD0tfPdh2g4v
	LcJ5UeOYyZntjlBIWGZXtfIMooe/M00Qvvbao/8Fb3SvK8oZTlMeIAaFNF60jw==
X-Gm-Gg: AZFdTZcQtBX5U8XG/QqtG+fs5c52tHd6LG5z4SDCVlQAZHNems69pC9vrPS5mRrPdNx
	QFmhwbIW+x7Y3ng8Y67nI6tcyKfvrPQWr4W7jW7OqOCisXwEW1/oWL/HsJm/ZpieX99mMwNKSPW
	KqJ169y3JmrhgR2YMjnZY5HaIwtPNKF6aZKV02u6L+qFsa4gXMXUK1p8ukQhvoa6tSFYxuaHS7v
	uQ7aotEAF/p8G5je+cdqrTMZsHU+zZcKliDJkmYNc91jNgBVp+YP+Lqj0NDLOQngdrUtd7s7sm6
	JZ9rkc6VFlEnY/wx3QCSn6JQ5OoCquRc1aJkspxZDseT3HJcibKreE1YAFalDnEPW6GH/RSVAB5
	c1l1Wqf8wwXncESJXmpU0c7RAOuFm0xw5blI2BDfw4VQDmqHICiIqwtgGSsp70I7aXBjlC26tTA
	gpRnUo31oaR4oTFFvYWavssFTUXGHRlB8frS0tqvFQWNE96nAaizyndEsYgfaFp252f7dZw8nwi
	eZy8SptyhaXKf3/LDSrYfk3GGKaucxlDxu8T8TYVbdMFxIE2x7j5cQhhJclWGnmx0kESqAZbpwW
	VIWjJm03zLhlfecPJxrMDBUsy/B+pKU76+wY6PIeZ7P/zTDZ+7t0ZXnXwN9aj4dj14YtF8nnoEd
	zyhufe18AZKDi5w==
X-Received: by 2002:a05:600c:6287:b0:4bb:ac7a:23f7 with SMTP id 5b1f17b1804b1-4bbeb8f8a20mr114998235e9.26.1796506080760;
        Sat, 05 Dec 2026 13:28:00 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2d6aa8sm127255985e9.15.2026.12.05.13.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:28:00 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: linux-media@vger.kernel.org
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: mali-c55: Never match an unset media bus code
Date: Sat,  5 Dec 2026 21:27:56 +0000
Message-ID: <20261205212756.16953-2-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205212756.16953-1-devnexen@gmail.com>
References: <20261205212756.16953-1-devnexen@gmail.com>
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

Formats with a single media bus code leave the second mbus_codes[] slot
at zero, so a code of 0 matches all of them. Nothing sets a zero code
anymore, but link validation should not accept one. Reject it up front.

Signed-off-by: David Carlier <devnexen@gmail.com>
---
 drivers/media/platform/arm/mali-c55/mali-c55-capture.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-capture.c b/drivers/media/platform/arm/mali-c55/mali-c55-capture.c
index d6f155dd5255..0bb85f6bda3e 100644
--- a/drivers/media/platform/arm/mali-c55/mali-c55-capture.c
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-capture.c
@@ -233,6 +233,10 @@ mali_c55_mbus_code_can_produce_fmt(const struct mali_c55_format_info *fmt,
 {
 	unsigned int i;
 
+	/* Unused mbus_codes[] slots are zero, never match them. */
+	if (!code)
+		return false;
+
 	for (i = 0; i < ARRAY_SIZE(fmt->mbus_codes); i++) {
 		if (fmt->mbus_codes[i] == code)
 			return true;
-- 
2.55.0


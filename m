Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106047;
	b=Leim9w/mYAtGJ0hTVBzPn0fyXw7nDXKRMBTCQvYyNgsNuYFx3rOXm8rm3VSXxVeJaUnu
	 EXxnenh/iTUwYlaDsUsS3XzQ6R5NWHkjpKhxjfNvsmZNR0JitIVbTyOEqm9oEckp7aRWf
	 4rCMHln48BmfJCERejyelJ/boxM/0fYtdFs9M/ysEKPx70esIfAxdc3vZ9MKPf44PqSFy
	 dEvlq7EqCd8unY85r/3ScbE5uPHFu8KHpPvqcTmFOeIdIT6X/slpd4sy67Du5OIHhBZOE
	 JdDXsIDoMLawA0cKURmcBWeKZ3cH7J8SmyUDW4sfalWRaC9932bVXL+aIGctGI7yygg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=xJ7A/21znGH2ISLpq0eRtDVXL5/ItUKepmsA6Jf6bxM=;
	b=LqfKj6XgheqxqvIzk5qTO/aw/Zm1zQMpTub7KsdpTkLUaPkaCE09WehlWXBZo0QFTuV3
	 BecEKk9dB5JW80pSv/JSh9TTGMM6gQ1sFJVMMbpaZljW74hwuBXON7jalTmr80Y1yJeII
	 p9K0TtbobRjBsT903YCzV8CwfncRvG0G3dQq/4Pk8aKeOwwVVeRPo//+zIsEK/2B7Quff
	 BGr08jxCjFRC3PixzLjnGc3BhnEsY5yHxBdhQn0PKZxBn09/mZ8ydYBnbmIKja7YjdY1c
	 QcwvfB+K8+pYu590cSQybRo12ndAC+HXex/9gbQUSJIh5EZ/kTgoT5TVruWVtBO+l3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=EBMTsYrW;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FAD606A325
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 06:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FAD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=EBMTsYrW
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3683680edso10501e87.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 22:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796106046; x=1796710846; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xJ7A/21znGH2ISLpq0eRtDVXL5/ItUKepmsA6Jf6bxM=;
        b=EBMTsYrWtmzcqy/7BdaXnjdp20Aw1/+x/oAX6/MX0VunhruA1rPRqoaqEgOZQd8KB7
         UIH0T6cU2YXxcVohYzLGKPQ4dZfJa4OpTmq1n+Qq/Zaq52T+rLbuyj55YKzEii5AzK2E
         5puPPSqDKo4Zpbw7o03RaiZVJNSf3Wm9kxfMM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106046; x=1796710846;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xJ7A/21znGH2ISLpq0eRtDVXL5/ItUKepmsA6Jf6bxM=;
        b=WsjcseV6YCZYbPfcK3Jc0acz07M0V6dIjHptcNG909atn9M8q/QZ9PQsjZA6E58qb5
         wKJFmiCXxaf9asgIyTO4IfuETLcpTTyxLbkhXUzyfCyr5UtkXQeoeuY9WQJl3J5SlgPr
         v7nlX6DgerFdp6kxsDXOBpN1t3nOFA9jhmWjR7sVz+SdyFhn+WmwDHgBSSQumsT2MeyO
         IT1JTuU274zwYvgFLqzVIAFuy6ta2fUP3MBgiSYEglTxjjHY81HT41iWaNh5L00KeTZV
         EogyH4LpLkR/bsiNT2WdAiFA1Q3XgG6v8NjTrEFzf66BjYplBlas4o0FOIqv3jRhjlbS
         EHKA==
X-Gm-Message-State: APuU4Z/gieOepbtu6cWR3CzZqurgu2FKiya0Pyxe6xAKv1yjylwX4n/U
	GFaTCHkI8VEW79eZ4mXjoRrq7e/5Vt6Q2loHDaEFSqqljKR625JMYCpidEtNDHEjBA==
X-Gm-Gg: AZFdTZcyAxoBlmOYxvkXV1WAgebCgi8d2oNuql4o1KvOvAuh5LHl5UOksZT9XTdwReM
	bG05cfYf9FDN5KXkE7+xc8Njhi/tZXd/+6DrwRbRnyrYZnwfWmO5LEauWIQ3uOZDQiJ5Iq98ok8
	P/enmFi5nbIzyeCYfmEZircKqIT/ta/vLDGoVVne/jEX5Qu/coKRoVZ204/jirMHtPJC0pA9LQ6
	DOjmPx9PpaaPpRN06IBJp4dA1ZsTq1QVaC0QLUX/Q0urVfjwv/17YFWE2mTKoY/pQaYjOvYgb+0
	4ahHwp2rAQu+/Uf+CSK9Gkz8jEXaf8VNRWThp8AQNWpeb54aMGAI1vOWJfLfck0heQo7a3EWqEh
	O1xFtNlmwS2QBKtOe0EMQTscmWEVC5hdrl6WQcjV8xOrPN5LYk2tb+8jQcP8g3sC+wuYUipsjVT
	ncleIEqqhwtr81JMfW4BDA7wT9KVzXi4uuo+GtVBqRrrrxAvLZBH0bUX1Wky//lddJ7V8Dw6q1G
	3SYlz5XqmjSO6NRDAA/GRH1CZwrW+jT60j5Fg6GZ6h3IUDUgfooScvu1AC3E2Co8TzbWNhlw49R
	8cCGTg4Oo1mEf3uVhUepCHsjSpStmDjdcC/qcabvRScoW6yFi9VSqTBm+K+mPwbbFgO45FGTpTb
	yhcr/LSskiQ==
X-Received: by 2002:a05:6512:3e03:b0:5c1:5938:cbfd with SMTP id 2adb3069b0e04-5c1bc871f19mr10780439e87.56.1796106045696;
        Mon, 30 Nov 2026 22:20:45 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0176fcsm8663364e87.34.2026.11.30.22.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:20:45 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Subject: [PATCH v3 0/3] media: uvcvideo: Automate quirk sorting
Date: Tue, 01 Dec 2026 06:20:42 +0000
Message-Id: <20261201-uvc-sorted-v3-0-a68b2f3afb08@chromium.org>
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
X-B4-Tracking: v=1; b=H4sIADpnDmsC/22Oyw6CMBBFf4XM2po+aBtc8R/GhcAUZgE1LTQaw
 r9b2BiNy3OTc3JXiBgII1yKFQImiuSnDOpUQDvcpx4ZdZlBcmkE55ItqWXRhxk7VjWoUaHh2pW
 QhUdAR88jdr1lHijOPryOdhL7+jeTBOPMaKcllp1FYep2CH6kZTz70MNeSvJjC8W/bJltW+UL1
 jWN5erH3rbtDXPohjLlAAAA
X-Change-ID: 20261002-uvc-sorted-9be5e3e605f4
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ricardo Ribalda <ribalda@chromium.org>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>
X-Mailer: b4 0.14.3

As the number of quirks grows it becomes more complicated to keep them
sorted.

Let's rely on automation to check that all the quirks are where they are
supposed to be, so we can focus on reviewing the more fun code.

We use this opportunity to modernize a bit the quirks.

An LLM has figured out the regex for the second group of devices (it is
more clever than me writing regex). I have tested it.

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
Changes in v3:
- Squash "media: uvcvideo: Relax the 80 columns rules for the quirk db"
  into "media: uvcvideo: Use USB_DEVICE_AND_INTERFACE_INFO macro".
- Align multi-line UVC_INFO_QUIRK() entries per Laurent's review.
- Collect Reviewed-by tags from Laurent Pinchart.
- Add a new patch to fix a checkpatch warning.
- Link to v2: https://lore.kernel.org/r/20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org

Changes in v2:
- Drop the patch converting Bodelin ProScopeHR to a per-device check in
  uvc_status.c; keep it in uvc_ids[] under a separate open-coded
  matching keep-sorted block and update the uvc_ids[] comments to
  document the grouping.
- Remove --- from the commit message of "media: uvcvideo: Use
  USB_DEVICE_AND_INTERFACE_INFO macro".
- Allow longer lines for quirks.
- Link to v1: https://lore.kernel.org/r/20261002-uvc-sorted-v1-0-65f52e4d7e16@chromium.org

---
Ricardo Ribalda (3):
      media: uvcvideo: Use USB_DEVICE_AND_INTERFACE_INFO macro
      media: uvcvideo: Sort all the uvc_ids quirks
      media: uvcvideo: Enclose UVC_INFO_* macros in parentheses

 drivers/media/usb/uvc/uvc_driver.c | 754 +++++++------------------------------
 1 file changed, 131 insertions(+), 623 deletions(-)
---
base-commit: 79dd149ff9244884f7c62356a9e499a934ed6071
change-id: 20261002-uvc-sorted-9be5e3e605f4

Best regards,
-- 
Ricardo Ribalda <ribalda@chromium.org>


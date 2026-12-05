Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481989;
	b=QuEScq0OuivHOwy3W1IMEWGtcE0MXGOFxfgrqf5j03uezGaVBvZWixvw2gVBuc0mv3kU
	 cdto7CqcNwdnsda0AjPXbAP2stAzAdXtQeHB4FYaM+ICBqJXC1Kzsa1VVhf19eYEzPt7h
	 5+8AStWxrC04/Wwl40MJw126mK+WwElSo5z3oGoslGqVrBMSm77wMXw3mOrplfuhKPEAv
	 7/r4D0FbKZSpFuUN5k5ikp5Zv7ga2hwZsuXiZM/CnBg3ksCQqxkNeVDlx9TJJOjG5ZUMn
	 ys53RyJYBjFRvNBL8kDx/8/ll3V1Ll3nYAKOdpWZI5Ks+1bdGUENJ149QthVJlDDLRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481989;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=zB7rzolG7T+giW92hUuckeFU1oV9dOnMjBfWlO/OGK4=;
	b=24s61d+Vc1k9dfy4Q5hYbJLq+wkU5YQibmjg72iHaq/wz9SPjZS/pwhDSAiRTviZVytQ
	 0fUVhhXAEzEkfjck1Zs51tZ5b7/zCXpXCdYotDTzAvBV+DWNFwoL0SIW0AMfIcspEo9ge
	 6tAeIeZxYfItc5Wm0YIlRIANes9EpfcAui3OvqcXghx0uFvqebr2JO8xEqfX8BdzT5Su6
	 VFlXtkdNjgkx9xAYe9TufuHBiKaQ968SB/XdCLabqHLXIDpMtcUhJxwY2C65dQ0da26BV
	 3T03Z/zs/2sdrG6wDZaZuGnzpsHf0zdxJcD8wqL89DYelFc0YF/guR3BtqrlRF+8/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=tDLHtDoE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=crnAtRPe;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BBD606A682
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 14:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BBD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=tDLHtDoE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=crnAtRPe
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C09B4140017D
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 09:46:27 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Sat, 05 Dec 2026 09:46:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1796481987; x=1796568387; bh=zB
	7rzolG7T+giW92hUuckeFU1oV9dOnMjBfWlO/OGK4=; b=tDLHtDoEwCVdOlawAa
	4/63EnQMKcufvKF4mDtMpc4QnCV/HNejs7zdTrBF4YqBGNwfbm9pHgY5zIk6zLXU
	T9yV6AHUV+nv2AJ0tB6wrQXjlhKrn0JfiVoBYfUZjzsdL4oWztdNHYhyKOdtcQ+x
	YOygnoNba6Ge3OZXZRw5DX+JxSort5/jGSvy4tP7KDqhIlE9Xn//oN1sPKxeK2vO
	2zmh2gAWaq3ZtDupThjeW3wHLXVH5FmOml8OR81RkXUR2HLgXnofiAU9MfgB0DAh
	gzMSrFEkbbXaZLoHqUnMRl8LIxk2qZkiIe0INzHvbnrGJp9iNi6EwAg/i1vpWwKy
	q30A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796481987; x=1796568387; bh=zB7rzolG7T+giW92hUuckeFU1oV9
	dOnMjBfWlO/OGK4=; b=crnAtRPeMDG5vWmpmaunZygve9kaMjX7ur23smdrhurR
	DpHb1+PIU9hwvq5JYdauvx8/5L+fHvkBR/cSSYYknESczAtyRVCAXnT5Fl8REh0f
	TaHrMlICqQTv+l14czOA5JF/hp+1CS4tb8laglh4QyTzYuVobBBeW5/KpdGCt5Dp
	0scQVQd8PjgLMae6jjTviBhz66DCFMF6IPp3JvVq5URQQglL0VpvOnCb+4xdLXBH
	nzVPV25bD/HTM2m5ArjoplQdTAfEH/qbdSyQZm6taPq1/boMqHvgNaXglVZ5j2eq
	wKIT0/sAKqMbyoeI7CSiyvhqPTMrSZDTBrWmE9F+VA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796481987; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:C9w4RpOoRGUPQ44ZB67xUx/HUlTrv3TFu+5iL4SECkRNB6r
	uc01NrHNGfMmkebCrzvmv1/kWfB7/Fr2ZA9f80Gr1v03qZZoE94a+gUjpW74EkF8
	zSQhPpbGLJ0Z01nbdpquJH0dwnwBWvHEGBZ8cKWrIaVNo8xtLrWSDJwZJDqlW6V6
	uNp+NW0re3zY8VzMk1IrmY7OFlqAbSSw+O7LOnA2vmC47VLp+pmSTDko3gWuEQx+
	rS17vOuhHXHzyvjJEdFdxV6u7nDz1sF3VYk8CxjIDmgzJxgjQkNC+qOqVZcD6Rq/
	z4EIwe8ag6Uaty0K+KwcfbKg0AsvNFVURCQ6SIA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:MMIj/18bsggU4OQnBAWUMseJpvkllsiyumM553DIpJU=:su34SbN/c2bLJYWSHTAycOif32eODUb7yNGIv1aWAPU=;
X-ME-Sender: <xms:wyMUa2ITAEVzIXVX_np5rqiRN4ljE-RymB7U-uFHxc2cbf-U4x68rQ>
    <xme:wyMUa5Fr-tuA3nf4S995WtBM74evsMDaaOQZPnsoMJKeCjxdjM0CD9G9yAwwjNcgz
    UqqotVc-xklVQ4TssbGlphK_9eQDjWxz9U0xL2epMM8mMyrTAdRWwc>
X-ME-Received: <xmr:wyMUa1uJ-JvtQdc0DM8G73SJMF5WfpBVJDDlBtqj5jIf8h6UVPBtGDSo7RAjIP-fDQA7Xvh81QAilfui2w2qoLQSPzG6DLc>
X-ME-Proxy-Cause: dmFkZTEDiRZfjkigTt3iyLIrg5xID4Ekfrz5TVIYKxex79kPmJLYVgQJ39cnHmUEzo/dCo
    YKnF2lQ+lWVoYUd0ll2Owk2SeyYXbd40O6XQBp8JeBfpYZcBShFiGED+UI+NYlG+dwb7Ad
    yXPeqEv3Sa8Z+YG8487PYJ4GmbySQRoY63xP7dk+sUnQp2d60KTWPP/E5KD8DBCTQ9afmw
    u9ZPNTiolRr/GRzNd5GcdkVpQfo/XyP7vZ9D93ny3fwHG2Nem+L2OiAmHlVL0W9jAgHMDE
    rwf+bnFTsfwG4906fJ5XiE8PMLqmPA0THm/ivD4qjMmj2qQGpIye3p7SuCyHJmTfI+uFX2
    w7MUFk6+0hfaqd1i5h40ajsQvhgHkANOhXqfGvqE/eUuLbfnMmguovXklIV0yOu8wtvEfj
    ziKrxsRgxfFPFPKe2i/F6qmWvUmsmUXNApn71gUgK2s8VDeqwM2FNH2j/AL4sqjd+ksIP9
    1EAy2ZAVTueuXclovSKBTVZmuKSIzOx0UuXuzBq4PAW383/oUKObd4Iw5pad7KOxJaWDFe
    +urzJNO2c1RrL17aC8zHzPa3FKLcJfumnpiiFDqBtt09/0aEaSQYEVy/nxq2Fde91HFHK0
    t1ZJkGEPChkfxI+Amf97A2CJsaEckUXsEitQx0wGrhR8ulp8WBbtSA+Kilcw
X-ME-Proxy: <xmx:wyMUawtC7DwXhy8wgGLU5xkUC2SRb_s4PIvcUfyXCpOlbxcT8Ep8Cg>
    <xmx:wyMUa7DcVYumPKXRVBl9_sHdzkCh9lGBZJ3Y9Dn0YNtqgg5UdZMI_w>
    <xmx:wyMUayOFxBiHEM-F59RgG0_q_YZzQEKQZtg30Dz8V9c_bFQq19PI1w>
    <xmx:wyMUa0z2QnkAFwksi1lKC3cl-d32DF-S2FciCFQiPXg_73O3qm7eWg>
    <xmx:wyMUa4OuQw7zxqzc3Iirtv9rTCHshUmOhT59Yk7DjpDllJcxokm7vhQh>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 09:46:26 -0500 (EST)
From: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Subject: [PATCH v3 0/3] media: uapi: videodev2: Add 20-, 24- and 28-bit
 bayer pixel formats
Date: Sat, 05 Dec 2026 15:46:07 +0100
Message-Id: <20261205-v4l2-add-raw-pix-v3-0-675e105dda32@ragnatech.se>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NQQ6CMBQE0KuQrv2mv1BSXXkP46K0H6kxQFqsG
 MLdLWhcqMtJZt5MLJB3FNg+m5in6ILr2hTyTcZMo9szgbMpM8FFyXdcQSyuArS14PUdejeC5EY
 jKmGMFSzNek+1G1fyeHrlcKsuZIbFWRqNC0PnH+tnxKX35pH/8hGBg+JakZKyKrA6eH1u9UCm2
 QZiy0MUHwMR5R9DJKMuS2tVTrJW8suY5/kJK/povQkBAAA=
X-Change-ID: 20260908-v4l2-add-raw-pix-50ca1182ccd2
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1731;
 i=niklas.soderlund+renesas@ragnatech.se; h=from:subject:message-id;
 bh=su34SbN/c2bLJYWSHTAycOif32eODUb7yNGIv1aWAPU=;
 b=owEBbQKS/ZANAwAKAQm0/3kE+U0kAcsmYgBrFCO6wl6/4aESLkB1x4nE9tyJ1hw7tSz53vRoM
 h0W6dQFSfuJAjMEAAEKAB0WIQRwy9J0OLNPX3a0+3gJtP95BPlNJAUCaxQjugAKCRAJtP95BPlN
 JFyeD/9ucWgWuhu+jagXRHkTc7BJ1Iz7fsC0qrlgHs0l0CSaWQ6HbeFWLLzuDj1DAYvyowvhlLr
 Uu22Uoj278y+NSvVxuL/fGQmzSxjONKVDrbOr7CzV3eHmjETBp/etAJmNFBP70eZPIA+++nN1s2
 trSWhhqQhLI7qG8FA1vGIpNEfbrHqsTUz2OVjuH0G3cHU0Y7qBwo6BaZp/9VaaauffL94C+uB8u
 ZlPeK/j8Zf7/uy+J3jAoaOjcjMWFuA+R53Thl8OUGg7XlWGs7hA/gZ9sFWlEt97TCHM8+eIZgZH
 dESsD0c8fUQcc+dN+uZjBFvamAie/MiTCap1zAUB86XA40UXFNTxWfZoaf1sj0n5jH19KXr6Xuh
 slgjHDOtbtz3nrcg3WDRtCNwCjpFasDTuDkDxfh/rtdseYJfJJjuEob8JtxKK2s2MuU/Wgvf0o0
 IEydpQAAr5IxVqn4zqfObmu+EpMgX26IcQBG5KmT5XslIolYESTfXivrqhTrL67WG8Mxk4fm3XN
 4+sJXYrxfa+GvrDOIHTt12LpV4iTbg7IVcnnIgpBNGz2qt5OBpq6+pnm+KqEIgR0DwCdsWmA0Or
 KwKq+GCdtK0LwQk4JlFM3fRo/+YXyflNld92ZsRWKILsPtkFwomMdhlN/KfsUz4icBbUsX2Gjy0
 ctObHQbmxfC4v/w==
X-Developer-Key: i=niklas.soderlund+renesas@ragnatech.se; a=openpgp;
 fpr=9976695FE98693307BF360A2F1591ABD9588DA5F

Hello,

This series adds the pixel formats and documentation for the 20-, 24- 
and 28-bit Bayer formats. This is done in preparation of work on the 
Renesas R-Car video capture pipeline which will support these pixel
formats in multiple drivers. For this reason it is posted as a separate
series before the driver work.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
Changes in v3:
- See individual patches.
- Link to v2: https://patch.msgid.link/20261115-v4l2-add-raw-pix-v2-0-f66dd83e5f85@ragnatech.se

Changes in v2:
- See individual patches.
- Link to v1: https://patch.msgid.link/20260910-v4l2-add-raw-pix-v1-0-80a8e855b41b@ragnatech.se

To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Niklas Söderlund (3):
      media: uapi: videodev2: Add 20-bit Bayer formats
      media: uapi: videodev2: Add 24-bit Bayer formats
      media: uapi: videodev2: Add 28-bit Bayer formats

 .../userspace-api/media/v4l/pixfmt-bayer.rst       |   3 +
 .../userspace-api/media/v4l/pixfmt-srggb20.rst     | 103 +++++++++++++++++++++
 .../userspace-api/media/v4l/pixfmt-srggb24.rst     | 103 +++++++++++++++++++++
 .../userspace-api/media/v4l/pixfmt-srggb28.rst     | 103 +++++++++++++++++++++
 drivers/media/v4l2-core/v4l2-common.c              |  12 +++
 drivers/media/v4l2-core/v4l2-ioctl.c               |  12 +++
 include/uapi/linux/videodev2.h                     |  12 +++
 7 files changed, 348 insertions(+)
---
base-commit: 52fec895d81d2b587f1b2c43e661509c1276096d
change-id: 20260908-v4l2-add-raw-pix-50ca1182ccd2

Best regards,
--  
Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>


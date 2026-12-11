Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975981;
	b=isBHmDTyQr1CImoceZvOxVHFbrqIiUmefDimNj6zyLRXMNpKQs++Zw9I1cn73CP2eG6B
	 2+ajchD0EWvDjc5TdJbgYsxZVxwgYylT57VqCon+SMiIE96w6xAxyfD/4YefC69ZyB8w3
	 +pI7I6TWiXORutjP/pgXRSJFmSKw4lToScXCYTyx+RuIRBgpz92YEVTs8INi3aaNLfitj
	 2fjjDFD/tFtkpWL3UEQ07ypig/MrG7rCtEckTh2ylygjUMQAOsTXtb8RvK6sWRAtn8irO
	 m7ErEe8tIRUXb/jw6IfzkUEQ9l5ijsRtb2IPYMNvamkLPuLY1QbAQBHsI95Pzp6Safg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975981;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sIPKdhos+Or+30dWTUlKkuT1D4+7H+KI/9ZuC4Gz73Q=;
	b=qmf6nsmEShEKR99y4jElu1CcB0MjXJsnq95qRR6T/uixTmT3wF9HBzTjPrpLeQo6M6x7
	 CI6bjHhHfMhvPuFrcr328XGCjx+/RPkgDhy2qUfD63J1hs2g5mzEgnDlS5Y8/HpWpPXml
	 S+dJk7rkvzqRwcWDKhDz+GhT10auOcMfXTKWwUoZb+h5zM6+S9eweYjwJoJxU2UiqDs1a
	 r4MrkpXzLI2NwfbSzDhjULRqJ/C7ava/3AorsukUqxQFCKh/GDaW9nQEVdZ0uyseKpFGc
	 3DKgGt2qr9OD7QLxwhuzsddmVLn0it3K6j31bbXPbZR96fcYTjoC8gecJxi9lYcilaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=Z1bZ8JeA;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C548A606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 07:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C548A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=Z1bZ8JeA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796975978; x=1797235178;
	bh=sIPKdhos+Or+30dWTUlKkuT1D4+7H+KI/9ZuC4Gz73Q=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Z1bZ8JeAMQ6jUSC/B5yC4KHncQQNk56anS54iHRbXeHMOq2V3SIl29Qk5pqJmuyox
	 GtafCMFj0nSkArz50AywTFFMtGMObKopduYH/SuGLQunDbFN3H6gNqA14uokWY7PC+
	 el4SDozPP+qSHiTn0LUmYdaTCfTbxC2v1tZ6OHeVjdCmvbVF2TTZOYYhtTVDxQ2V4S
	 dYpZZT0x+c3W8TzOhgzAKv+6qlUYol594LSzZ3O1p96YTkgZzd5YJwgWOvFraWA/Zb
	 CZT99UX3SoMlUmbBG4HpoxpckIT4VEfe2JxpO/LjL5DtF/MdHjyIPK4TMxZULtfiHo
	 aUNMSdXDT3dyQ==
Date: Fri, 11 Dec 2026 07:59:33 +0000
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, =?utf-8?Q?C=C3=A9dric_Bellegarde?= <cedric.bellegarde@adishatz.org>, Kieran Bingham <kieran.bingham@ideasonboard.com>, Naushir Patuck <naush@raspberrypi.com>, linux-media@vger.kernel.org
Subject: Re: [PATCH 5/5] media: dw9719: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management
Message-ID: <20261211075926.87656-1-lsa.uz@pm.me>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: 59f66f79977386ab7c3eebba88630711b33b9d17
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Hans,

Tested on a Surface Pro 11 (Intel, IPU7): ov13858, not converted, with
a DW9800K VCM through dw9719, on v7.4-rc1 with KASAN and lockdep. Here
ipu-bridge also needs SSDB VCM type 17 mapped to "dw9800k", a one-line
change I'll post once this series is in.

With pipewire holding the lens subdev open, the sensor and the VCM now
stay runtime-suspended until a stream starts and suspend again after
it; before this series both stayed powered for the whole session.
focus_absolute moves the lens while streaming, and a value set while
suspended is applied at the next stream start, see below. No new
lockdep or KASAN reports.

One thing this makes more visible: dw9719_resume() ramps up while
val < current_focus and never writes current_focus itself, so the lens
stops one step short (1007 for 1023, 496 for 512, traced at
cci_write). With the node held open that only hit the value restored at
open(); now every value set between streams lands short. A write of
current_focus after the loop would fix it.

Tested-by: Sergey Lebedev <lsa.uz@pm.me>

Sergey


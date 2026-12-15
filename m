Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354691;
	b=QhmaU2dDOJ36KajccJpTkyRDEn2CAp+xlYTjATocspYyIjuYgAlHldGiryeDRWoXuAz7
	 thvnnBmUN8qy4DjfRtV92J1m5mQz7CWFEEBj3RGNKVuBJIC/A+VxPj3o3+6sHekY7SOBM
	 05TkammKWIB8Ztr8Q6QvJyurnFM1AgxTwkrfpgQwkrhSjowIV1IrIGejkCywcbykgQQ8o
	 hZ4AkM3AqDic4RSi5vvZVgmPgyEN2MmXtrtSV5auKXOJWE8EBuUm8ZbFtdh7w3L0DMFDz
	 AXDk0hBPrYkasz1Ob5aXEXsbnPUE0c8JbH7ZISD6cRLYRw8bQlkXWBVtbb7XsP3BJkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354691;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=IG6QgPE8I4DRHsrMEdRPZUCgEvvhZ1+S+2ufnVTSySQ=;
	b=uoe59nk8Cfy+5gxWrhoiTWOTZsutA7IHi30KIeMy3uyXQZao3c2uksI4ANAB2p4vodP3
	 ByEIJZi3oHxglVEx/Ym9l/p3e1yPtspknuND5Y9uTYJy/hCXO262yjUl55RHIIXeYtFbc
	 AaJ7N7fjQZ1lUhxX9XUO/7lUTOiBpt73Md9gB+U9AEZIJAraha+XHAkzE6ey/LLf5E0Y/
	 YUX7VClCtEZI4s41PeE/t7oI/7FAhDwkSSDKVs2IuYO2ZkFPt5zX6uOwg5rMnkwPs5hXX
	 BsFPiFAmjubZpei2+U5V3MeVxnd/gx6T4S9NkrjII9qG7bAQgrFDm9eA3hjQC2TiUsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=ZyHJM3VC;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4038E606A31D;
	Tue, 15 Dec 2026 17:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4038E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=ZyHJM3VC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=IG6QgPE8I4DRHsrMEdRPZUCgEvvhZ1+S+2ufnVTSySQ=; b=ZyHJM3VC5qHFAJP0KvE5zP8vKF
	6hLKIwuvYeVCLpVT1X4ZJOoR/LoLndV3WmBQWVN6pYEP8wUmwqWB/nf1m8vLN/RMzjfMpuEiDbpgw
	BuoFIhd5VMt5LeaFrrtntnG11YDJkec1Ojx9MTpAvfRVbkNJl6nbaVIyGZEHSIX487vWtA126bkG+
	axEbZwUc5J2z5g+YJApN9uaZlfCbD0/LjIKlwKfyhrpY0Qvj5H2rdF5GzhsO8qCyKDhzG6DvE0Rbi
	VisaS8wXxYtJJMvqm9pjYIX2RfF5XDyUTigzdfjj3J/jdJQmG3yHIlEOICZRAIMChORYBsrpE2V75
	L/HfHFTw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Ricardo Pardini <ricardo@pardini.net>,
 Igor Paunovic <royalnet026@gmail.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
Date: Tue, 15 Dec 2026 18:11:17 +0100
Message-ID: <CS85QZpsSnSzhI_U2uHIiQ@sntech.de>
In-Reply-To: <798cef54-e6c0-4e79-bfb4-9101fde716af@collabora.com>
References:
 <20260721064115.64809-1-royalnet026@gmail.com>
 <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
 <798cef54-e6c0-4e79-bfb4-9101fde716af@collabora.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Dienstag, 15. Dezember 2026, 15:03:50 Mitteleurop=C3=A4ische Normalzeit =
schrieb Dmitry Osipenko:
> On 12/15/26 15:36, Ricardo Pardini wrote:
> > On 21/07/2026 08:41, Igor Paunovic wrote:
> >> Add a shared simple-audio-card routing the receiver I2S DAI to
> >> i2s7_8ch, the receive-only I2S interface dedicated to HDMI RX, with
> >> the receiver as bitclock and frame master.
> >=20
> > Tested on a Mekotronics R58X-Pro (RK3588), on 7.4-rc6 with this patch
> > and a board DT that enables &hdmi_receiver_sound and &i2s7_8ch. The
> > board's HDMI0 output is looped back into its HDMI input (3840x2160@30,
> > default EDID). A 440 Hz / 1 kHz L/R tone played on HDMI0 comes back
> > on the "RK3588 HDMI-IN" card with the right frequencies and level, at
> > 48 kHz and 44.1 kHz; 60s at 48 kHz without xruns or dropouts.
> >=20
> > Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro=
 (RK3588)
> >=20
> > About the cold-start issue from your v3 testing note (EIO until a
> > video stream has been started once): the driver sets AUDIO_ENABLE but
> > never resets the audio domain, while the vendor driver writes
> > AUDIO_SWRESETREQ right after it. Doing the same in
> > hdmirx_audio_setup() fixes it here: capture works right after boot
> > and after each replug, without any video stream. I'm sending that as
> > a separate fix to linux-media eventually.
> >=20
> > Heiko: the binding (ee6a964dca65) and the driver (d667a3c4d003) are
> > in mainline since v7.4-rc1, so 3/4 and 4/4 left behind, do you need
> > anything else for those? Sorry for pestering, let me know.
>=20
> Thanks for the testing. Feel free to send fixes.
>=20
> Heiko, could you please apply the device-tree patches?

I assume the media parts got merged, right?
Because there (as always) was no public mention of that.

Anyway, we're past -rc7 now, so I haven't yet made up my mind if I'll
wait till after the merge-window or do a temporary branch meanwhile.


Heiko



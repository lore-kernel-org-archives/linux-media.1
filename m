Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.19.78.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416113;
	b=4pW9We7pkpCoC7iW49nySH68H1kQlYpVqptO8zEerldBunVKQOnHV1T2db9tfi5sLEIe
	 udOEUPMia2ojf2UTrqQM/1/EHd1fDfgJ5JeHZOYJgwMf5SBRnxWLzqZiRouaUzBTZHXb+
	 Buw9e8aAER+LXtywF2wmRWDHlbwRLTAkcc9jj9p1P46LgJwRTJH1G87PXvil5J5zXMFHV
	 v2oInnaAHC8c24sTMoHP/8WCp84uG9+w+2J7hN6DZPBQ5Wmvh/wkkTz+KkHGIAoQpnRKx
	 ecOwMUl9ScopOzIe1esw4PA5TsdLHBYIB9V38IBz3at7s6X06JNGrWIPN//QxxN5eVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416113;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=lMyaBeJmB6mxBs5Cp0LrRp6WC1CeDqXqt1Dhe9jgKXo=;
	b=jxwPpAqO1fKSUZfGuhRhsTv3Wz2mVaB5qq6pvnLOOQVQiS/3XiJfri9r3lCEl7vN7FVl
	 hrUyjviv688BkkLkfZs5rrxMZOHx+S7BaHDmtBV4CBlGtSupRUjNKkRFR4uMMhEj+q0D6
	 8nrTLoVueyVvfHKKQroit7utpNb3O+hSyPbevsrP8/hDZ31KE4uL0pYfxJ5FS4d/bSs3x
	 e1QrDpiy1/g/oCAloFmqMxx+yQMfa0xr2o+aG5gLzkO92/h0C7x52EIxxKpNctHBP4xCg
	 uKctZa0XZLpekh4IlWhSVr4zGTvmVRka3puMoIdlMxtTG8kRYVZKMT4iA0LdmJm3K5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rambler.ru;
	spf=pass smtp.mailfrom=rambler.ru;
	dkim=pass header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b="AOZea/jz";
	arc=none smtp.remote-ip=81.19.78.5
Received: from carlos102.mail.rambler.ru (carlos102.mail.rambler.ru [81.19.78.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D0F606A695;
	Wed, 16 Dec 2026 10:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D0F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rambler.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rambler.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=AOZea/jz
Received: from localhost (localhost [127.0.0.1])
	(Authenticated sender: minimumlaw@rambler.ru)
	by carlos102.mail.rambler.ru (Postfix) with ESMTPA id D05A633059A0;
	Wed, 16 Dec 2026 13:15:03 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
	t=1797416104; bh=lMyaBeJmB6mxBs5Cp0LrRp6WC1CeDqXqt1Dhe9jgKXo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AOZea/jzC0ceOijiHvaXfplnSWEBckDWQiPXfU5Sk9HXwugRNU5G/otTpQY/pQh5c
	 DV7lkj5kJCX4e4Gu9YXcpSTyZVbHdZE3nO+BA3qaD8c965xBxMPpvZ9/pSxdRErbOO
	 iV+z0NYxL91ScYy1U2H/Urf4+amwisX77mr8Z7Ds=
Message-ID: <26f99fad-d71c-4389-bb1d-a46a860d8072@rambler.ru>
Date: Wed, 16 Dec 2026 13:15:02 +0300
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: rockchip: rkcif: fix yuv422 packed capture support
 for rk3588
To: Michael Riesch <michael.riesch@collabora.com>,
 Gerald Loacker <gerald.loacker@wolfvision.net>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Collabora Kernel Team <kernel@collabora.com>,
 linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@kernel.org
References: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
Content-Language: en-US
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
In-Reply-To: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Michael, Gerald,

Thank you for the patch! I tested it on an RK3568-based board with an
ADV7280-M (MIPI CSI-2 YUV422 8-bit) source.

Unfortunately, this patch introduces a regression on RK3568: while frames
are still being captured, only the left half of each frame is filled by DMA
and the right half remains empty (green in YUV).

The reason is in rkcif_mipi_start_streaming():

     if (active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RAW8)
         ctrl1 = RKCIF_XY_COORD(width * (active_out_fmt->depth / 8), 
height);
     else
         ctrl1 = RKCIF_XY_COORD(width, height);

On RK3588, setting PARSE(0x4) and WRDDR(0x2) in MIPI_CTRL0 makes hardware
treat CTRL1 width in pixels. However, on RK3568, rkcif_rk3568_mipi_ctrl0()
has no special handling for RKCIF_MIPI_TYPE_YUV422_PACKET (it falls back
to WRDDR(0x0), i.e. raw byte mode), so RK3568 MIPI_CTRL1 still expects the
line width in bytes (width * 2 for YUV422 8-bit). With .type changed from
RKCIF_MIPI_TYPE_RAW8 to RKCIF_MIPI_TYPE_YUV422_PACKET, CTRL1 gets programmed
with `width` instead of `width * 2`, truncating every line in half.

Also, on RK3568, MIPI_CTRL0 has RK3568_MIPI_CTRL0_UV_SWAP_EN (BIT(7)) which
can swap U/V bytes (e.g. UYVY <-> VYUY or YUYV <-> YVYU), though it cannot
do full Y/C byte-swapping like RK3588.

Could you please keep the byte-width calculation in CTRL1 for RK3568 (or
handle RKCIF_MIPI_TYPE_YUV422_PACKET appropriately for RK3568)? I will be
happy to test v2 on RK3568.

Best regards,
Alex A. Mihaylov

15.12.2026 17:36, Michael Riesch пишет:
> From: Gerald Loacker <gerald.loacker@wolfvision.net>
>
> All the YUV422 packed formats (YUYV/UYVY/YVYU/VYUY) are incorrectly mapped
> to RKCIF_MIPI_TYPE_RAW8, resulting in corrupted data.
>
> Introduce a YUV422 packet type and an enum that represents the order of the
> components, and fix the definition of the MIPI capture formats. The YUV
> input order is known to be UYVY as per MIPI CSI-2 standard (data type
> 0x1E). Then, implement the correct CTRL0 register content generation for
> the RK3588.
>
> Fixes: 2175323fdf82 ("media: rockchip: rkcif: add support for rk3588 vicap mipi capture")
> Cc: stable@kernel.org
> Signed-off-by: Gerald Loacker <gerald.loacker@wolfvision.net>
> [cleaned up for submission]
> Signed-off-by: Michael Riesch <michael.riesch@collabora.com>
> ---
> Tested on a custom RK3588 board with a Lontium LT6911GXD DP-to-CSI2 bridge
> as companion chip.
> ---
>   .../platform/rockchip/rkcif/rkcif-capture-mipi.c     | 20 ++++++++++++++++----
>   drivers/media/platform/rockchip/rkcif/rkcif-common.h |  9 +++++++++
>   2 files changed, 25 insertions(+), 4 deletions(-)
>
> ...
>
> ---
> base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
> base-tree: https://gitlab.freedesktop.org/linux-media/media-committers.git next
> change-id: 20261215-rkcif-yuv422-fc0ff4fd4b5a
>
> Best regards,
> --
> Michael Riesch <michael.riesch@collabora.com>

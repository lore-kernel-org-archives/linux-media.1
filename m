Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846157;
	b=lXVGQKgykDx2+zRg3I0tRmkbiRsOyWQT0q3fbfAKbrCX1/JfC73CdmxU/4ahA+hQGcgV
	 z7pnrqzBIN8IFC5s65DcJ+CTs2n54Iq+oMAgQH7FEzc9j/6s5FoqmJOsGZibLDOR0D9s6
	 +AduzxS19+MyyII4LJljVoDZXocJG2w/vTdXPmetDxUVamExa0uRgIqJQ3OXzLHSDTvF5
	 uUV5Gxmjy+MutoXsDUmdb7fcSWGXO9CMaK16kG2l/rzgJkZhtPxaT9ZFfr7lXQ9sQikoC
	 luZbHSyIWW7LDKibPaQ63wJZEmuL0mp3JoykFc4oAPo3khc3GojSOMcGYkheq0Lu8KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kb1LakyCRBy6YN2aVzzjW1Hc0F9L3Kl5E+ky8X2oIIY=;
	b=RRYSljzZ5EsS41dg50yBWYOrqslV4xIvAKVHM3/qSVaefEsoblD6KCjrwlG2VgsknGA3
	 26/zSBrzzx8O5FPhI96QPcd0U+COw++0qTBtiSys7WPojt5FDyASS8vrxe+Amrfntjn79
	 v+p9pdSBhyCkOTEc3CxRqrh4GcK+GjybN5yT7TmAGVJ7MRrh64NdbsgVSAsRV9Hjr3qCq
	 vdf1I+JouepPOhh1VAok2rFZ/oco8ckFs4u75TrCPAmp99T2wE9TYJ0lrUVxs3AcJTeJb
	 E0NIEfREuwZCwwUo3tPHo2HKLGDZZT2bpdmoYUbGo8QmAd/5bzf1lHP4+aITXFr/mGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9R8ePO5;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A34D606A323
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 19:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A34D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9R8ePO5
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1144624f8f.1
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 11:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796846155; x=1797450955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kb1LakyCRBy6YN2aVzzjW1Hc0F9L3Kl5E+ky8X2oIIY=;
        b=G9R8ePO5YVZUgGAhpOdAgm8rthmnUJINEKrjA4JvukUMZn76PyXHS0qpGzakfRgqX9
         Ua4wD5fXZjAnNrfMRAxk1p/kWekt+zf4EJfQ8ll5YhSjmT+kEtBtJe+291RM+jeuFj+L
         YaTSphYJWAVNAwuiISoifWpXffYKvFa19YH/wpaZpTxg8z9XBTSvcQPhQQBB/ALwb3xK
         xfxUB9bkkiqL4LMosENBWM8+T697XWstvcAtaQpDnIVdzOmRRGt5ydv7wgR1lu1FP0J8
         G8Cw9v2T9ZljFRxoSnAZJbfgxopGlI3p0bQMTZeL4uAgGpLbV+pnXcQuSNGaQLolafim
         rhyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846155; x=1797450955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kb1LakyCRBy6YN2aVzzjW1Hc0F9L3Kl5E+ky8X2oIIY=;
        b=xLxyw36jEZ1M5v6dICKfvsX/7qWOKjtmxxLGnI/icIZgSiWni+Ld0VGRb4Gj1q8/q/
         FEeJuNBLOykwMARDMTERge4+XymWmAdq7s1dL0ShLpqzQZZTSVAXNdSz8yzGYGPO7BCH
         AWFX4dBn+Z99L30XitBApDetv1WoIcIOU2DSM8ZfA8vWicgPbK2M5i7ZEfyAGPbj+JN1
         JMqfIddP7iiocneuEbo1RQrJ/1zI0SBvRR884XiEWC8i/XtnSZ79+ejj4OJtv+a5I4/q
         sldJbQn9U+m7HyPnMYd/lzhWQW96TPNsTooj0iJDKpnELjbqmL/laxHFbM3ixPtn/hMz
         Cq7g==
X-Forwarded-Encrypted: i=1; AL+hErHYQScACocoLi5OBda69gsMVhIPHoDdm6P6zDtAdRnCTE1YkEtJqTkoQPj26ldvFYIlF3+lzQvEq0ax0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdRs7EWPM9njiBl1/KmrVhZEKaG/fAnKXzR7fwGssYwg7oGc/n
	8UWMQWD1ZsEnsCRJctxX6HSqQBdYrQ9WXyyvHRs8RkjAkRJHPcFhODC/
X-Gm-Gg: AZFdTZfU1IOdTq+FRMNqHkl8fzAllxPM7DoLnsI02IL5pKb1GoAoJYQo6mhPRu+M2A4
	oEuSzcZv6nPaWFbWNFw4o8Mc2qjoH3rzC5shN6y3FL92gyRXoRknybfJRf1LN0FzJZRoIJFXj+c
	tFgB7WcMPj9A9XpvADeJyK9I6xp1fjPMBYiZIvjaPsqw+3LT/0xMI+syglbCmu+0wi4bNmYwxCt
	UXbntPvJuhyUjFcfVlrYqMOleVxisA68Dmq314hM4l+N4QVOTKIe/XXWPRYLqpjZuWJRZlWtq+f
	qTO1NSZR0MKeW0A011fsJPLlRp4iLpMLyrdEQg5R9cGAZyDDo6U/LgdUoW7oOnxdffjNPIBYkzu
	x2A0ztzmsWCaYxNjdmBms/T6mWxAjrFW/ez7wMaCxvlayitr/mViZC5UDhi6eEDXcdj+vlwXMdB
	G3FZ/0i9UvqBbzWfsXKpVT63mtIc0vy/7RpQjPbbMZ85Ha9HHGqBPhHRSFgFDwI9rcYpawDRFps
	HpfdkpiQyVHsKHAjUrvZS8YVqx7sPfBqpifr+0ExUcMG/Q+QVLcpCVnW2DiG9Yjm4gtW7jQuMR8
	AP/FoU6fB/5AvamHH+T3rNi66/eR2GXwboKV+BJ7JrN/
X-Received: by 2002:a05:6000:4205:b0:4de:e73b:d356 with SMTP id ffacd0b85a97d-4e04b781e39mr6707913f8f.26.1796846155291;
        Wed, 09 Dec 2026 11:55:55 -0800 (PST)
Received: from Kyiv.home.arpa ([2a0e:1d47:4093:b600:7683:1bc:68d0:66e8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0290061b6sm7913847f8f.34.2026.12.09.11.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:55:54 -0800 (PST)
From: Volodymyr Chapman <volodymyrchapman@gmail.com>
To: andriy.shevchenko@intel.com
Cc: hansg@kernel.org,
	mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dave.stevenson@raspberrypi.com,
	andy@kernel.org,
	gregkh@linuxfoundation.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] media: atomisp: Don't enumerate frame sizes the preview pipe can't output
Date: Wed,  9 Dec 2026 19:55:44 +0000
Message-ID: <20261209195544.11574-1-volodymyrchapman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <av11D183z21CosFd@ashevche-desk.local>
References: <20261116175750.21905-1-volodymyrchapman@gmail.com> <20261116175750.21905-2-volodymyrchapman@gmail.com> <avwtA3b3XMkGXPfZ@ashevche-desk.local> <20261117175635.11790-1-volodymyrchapman@gmail.com> <av11D183z21CosFd@ashevche-desk.local>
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

Hi Andy,

On Wed, Nov 18, 2026 at 11:51:11AM +0200, Andy Shevchenko wrote:
> On Tue, Nov 17, 2026 at 05:56:35PM +0000, Volodymyr Chapman wrote:
> > atomisp only uses its crop path for sensors whose driver supports the
> > NATIVE_SIZE, CROP_DEFAULT and CROP selection targets
> > (atomisp_init_sensor()). The IMX175 driver does not yet: in his review of
> > it, Dave Stevenson suggested that binning, and possibly cropping, should
> > wait for the Common Raw Sensor Model. Once the sensor supports cropping,
> > atomisp takes the atomisp_enum_framesizes_crop() path and this code
> > is not used for it.
>
> Personally to me the above sounds like "we don't accept more raw sensors until
> CRSM will be implemented". Because I don't see the point in implementing this
> hack just because something is pending. Perhaps we need to push people to tell
> what the estimations are for that to appear?

That's fair. Sakari, I see v14 of the Common Raw Sensor Model series
went out on 7 December, including cropping and binning for the imx219.
Is there an estimate for when it will be merged? And would you accept
selection based cropping and binning in the IMX175 driver before then,
the way ov2680 does it, or should the IMX175 driver wait for and use the
new model?

If the ov2680 approach is acceptable, I would rather add NATIVE_SIZE,
CROP_DEFAULT and CROP selection support to the IMX175 driver in v2 of
that series and drop this patch: atomisp then uses its crop path for the
IMX175, and this patch isn't needed.

> > Even with crop support, preview mode would list nothing larger than
> > 1920x1440: that is the largest entry in the frame_sizes table of
> > atomisp_enum_framesizes_crop_inner(). This patch applies the same limit
> > to the non-crop path.
>
> This confuses me. Would this code be still in use after CRSM be implemented?

Sorry, I put that badly. Not for the IMX175: once the IMX175 supports
cropping, atomisp uses atomisp_enum_framesizes_crop() for it, and this
code is not used. Of the other in-tree sensors on the non-crop path, the
staging ov2722 and gc2235 drivers have no mode wider than 1920 pixels,
so this patch changes nothing for them. Today it only makes a difference
for the IMX175, which is another reason to fix it in the sensor driver
if that is acceptable.

Thanks,
Volodymyr

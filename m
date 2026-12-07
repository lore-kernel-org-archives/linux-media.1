Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639640;
	b=l6uMCvbKfI8CdR8hTEn1bHzhacXYiwA5I+xAQInMNQrbz1j8ZrS7OkxwePEzJkJFbIRK
	 DI0VIXr6LKimroYrEnKmYglZeHr6pVfFuLFnrsZSw4g8l42kdTF7EH0j2yBvRUP7zOtmy
	 QEBrd/PpRIJ3bQvE97OqubhP42K5mECEl3iUySqL+oXVesbbwoyDjZV/LcXWZcrczO/Y/
	 1g7BAXPhApJuYup8jKlftILz1k7ogzdkQ6PTvjCOnois0VmwCso1xHeDvKSccYVMs05EL
	 yvE/4kQm5IU948DjtedNDBJOSw0EQI+gWGDCXhnXFcCrfjJkQVevscSTnRsj4whRwFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pdMosxKYKm88QfDfLLAlComMveRxUiYilkuAKtab6aw=;
	b=Rfiks45km/Azl5V5xLCe0zDSFaUthe6Bp/wXfVByWO7CWtHVdg8xPpO1n1rc6IpXkwKC
	 dh+Cexr0AhGzgq1Ztuap1zPRsouvV3i3ScXt+VVXS4Glbj/Kf5tU5asD3GGTKFGPKI6ef
	 Lgysgae00X7lE8Ue/hHbQF1F2JRgdysCznJzR/hl4DXsKyD5m5KcZ3AyIma75O2HCtQxD
	 ZECi+woSWYE7lUVshWCI9CCpc040WVU5uHC5kTpLzPn/2LJhujQzdwRK9eBTvxXlujT2v
	 zZ5G5plG+ka0utJkdzt1WrOeZagqkre8nxcyG9p6lAQBIh8qWkuJNFkmRypBgVvVvZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rJ3B1RM0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC40A606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 10:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC40A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rJ3B1RM0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso30066925e9.1
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 02:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796639638; x=1797244438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pdMosxKYKm88QfDfLLAlComMveRxUiYilkuAKtab6aw=;
        b=rJ3B1RM0V5QQsccql81caLKrg0zNFb/OQWif5tmnSJRdRtNH87qW7H84zlKDwgSfCK
         qWvTqFx7i63FKX78lMTnnSgnEbSJRmkyDuZP1w8dtqRsWjv5lr3Ef/kYOYnkX7FPBlFv
         30pYBnISJPNt/QYpcT3OTAK8sgnxgVfV9Lzurxv3iRhtEo3z/LL9rdJMgMBjuaapho4p
         rGc7Sx1O1lniIEfEBarAwmtBuewAZcMoCatmQuRPh4OgCS4kLuwqAZvanPkkHpY0H8TO
         62yBzX9ShZxEABpZg0tmbQd+Bpp3fuZk+SUqll34u+Ug6q7iRi+KXeswqEnaS7CVDvi1
         oHJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639638; x=1797244438;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pdMosxKYKm88QfDfLLAlComMveRxUiYilkuAKtab6aw=;
        b=gLi5HqJv21Q8ukIbj+Ykp+jsm6PuSWdsZUsogWgc2I3mn5p0cGIBuvVX2ro1dvdK5H
         KRoruwePcTEBo85segmf9Pkk21dTh3z2q22NhUhQrHnO3oAxA3M9/C6EuaBpbGDHWHgp
         bBuHFTP8eFSULoBiNqbTm3UcbATTx4g4ph3sZLRfixrF3rqycxyDMII2PmM2AtAsO2uU
         6QdY6SfGNEcejRd6b+BKGN8QvvjzIyVwJjyo5KfOLSbtyNwVdiPm/Wc49O2DBNUAiass
         oObG6EKAkpNs0eFyL025sKLh4lZvOlV0Q5TNt5GjI6Dkz+ytTgTKsckOSjeMRZaprzwV
         qdoA==
X-Forwarded-Encrypted: i=1; AL+hErFDtze/VBthAjRY2lQmgVTvfTWRH9oRM5UueRW9prWqjpKkiCJDcMRMKG1s8/IKyW4vLQVmtbwTnU7kCA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+SgdUeHAziwj+te3yZ36znlW+a3YoKaJzA4wTanipAD4MCy/C0
	P6nPykRnIAHb2g7uemi4oLOfyflRmtslwljioiI0hM1EWopnC/24Xc0Bj4M1aA/oeTE=
X-Gm-Gg: AZFdTZe4+8tr0pqJWUWmWf6cc3vur2pQfHjGYcv9lV8PbsPHgz3ZzEHZ/g9U2uTeMDm
	R9jDP3CZjKVUPZiRQn+mAfzWoIHSNDKoBm7Fdnc/HwxocBxinMiDxZz+u0eFsPFn5ysDjDQNVqR
	748Stfcy+os7hpin4Trl41VilAty327/3oe9S+4wv7IcvY3PAHgGib3VdI7LCjKsISbACgnKHD1
	RE/TPS0TzJP/ymhCn2aYyRIY7axABBvKZkTxZSZyAhmOy8ci16NnDYXp4zs4xA6wxR6VpikVE4Y
	TdX9bI6c1kBsiVwIa6QtE43WNrGUiFJPLwt00BEpeDsEXRZ+KHFqm0MVt8y2JtoVU0SskTsi9cy
	aOiupkM15MzG22V6d40yJqt5SeKx+brnwYP0LLNmQ65DB4J2fKx2ltzlhDBu2VxL/8wJFSe3lkm
	bmwf4tov7gUj3uoQeLON/SC0CZqNYtSQAkyMqXQRQLGjk6W0eizEOoC4Vrdlhjkw26587HuHLE/
	gELwTuk3R/4R2I3dq/8zLY57XmnsPAdAUbKbbhrr9+7diB8bZj75Vsfy3v1WkR3egeF0EMYpdWD
	c6iDvr3lnO7zYb8wUGMpE1l2/HlDkX/9LoIAavwrkmPCNHb4rXZ8F3ABeaR04w==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bbeb8eb2abmr194512875e9.27.1796639638194;
        Mon, 07 Dec 2026 02:33:58 -0800 (PST)
Received: from [192.168.0.167] ([109.76.87.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17cd773sm131776775e9.3.2026.12.07.02.33.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:33:57 -0800 (PST)
Message-ID: <48345c31-45c4-43c1-b80e-de355a4dae7c@linaro.org>
Date: Mon, 7 Dec 2026 10:33:56 +0000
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
Subject: Re: [PATCH] media: qcom: camss: depend on COMMON_CLK
To: Sasha Levin <sashal@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207002900.2387449-1-sashal@kernel.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261207002900.2387449-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 00:29, Sasha Levin wrote:
> Commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the
> highest rate") made the VFE code call clk_set_rate_range() and
> clk_drop_range(). Only the common clock framework implements
> clk_set_rate_range(), but with COMPILE_TEST the driver can also be
> enabled on platforms that have their own clk implementation, such as sh,
> m68k ColdFire and MIPS BCM63xx. There <linux/clk.h> declares the
> function and nothing defines it, so the kernel fails to link:
> 
>    ld.lld: error: undefined symbol: clk_set_rate_range
> 
> Depend on COMMON_CLK, as commit 8771b7f31b7f ("media: bcm2835-unicam:
> Depend on COMMON_CLK") did for clk_set_min_rate(). ARCH_QCOM always has
> COMMON_CLK, so this only limits compile testing.
> 
> Fixes: b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the highest rate")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261129024745.kWnbfDxS-lkp@intel.com/
> Closes: https://lore.kernel.org/r/20261204094159.dLbRDDa4-lkp@intel.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Reproduced with clang on MIPS bcm63xx_defconfig plus COMPILE_TEST and
> VIDEO_QCOM_CAMSS=y. With the patch the option is no longer offered
> there; arm64 defconfig and x86_64 allmodconfig still enable the driver.
> 
>   drivers/media/platform/qcom/camss/Kconfig | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/platform/qcom/camss/Kconfig
> index 0ba39ec7fac76..c79a08f5db1c7 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -3,6 +3,7 @@ config VIDEO_QCOM_CAMSS
>   	depends on V4L_PLATFORM_DRIVERS
>   	depends on VIDEO_DEV
>   	depends on (ARCH_QCOM && IOMMU_DMA) || COMPILE_TEST
> +	depends on COMMON_CLK
>   	select MEDIA_CONTROLLER
>   	select VIDEO_V4L2_SUBDEV_API
>   	select VIDEOBUF2_DMA_CONTIG
> 
> base-commit: c0aa6ecff92a8ec912bcc57c13982f8339def315
Acked-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

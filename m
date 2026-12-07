Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630713;
	b=I6YRks/5rXDX4sUpSCy2AUP5MImUuJbwO3mn3RIei8lOmUPG4ffx+1Irwsrt+G4eXF0k
	 cKufkPNU+xrTa9nH80jdU1Sv3+CU3jnl8SGJy4D92pI3umTq8iF5MrIj6h3419ikYZPeb
	 M+lACkA3DqJkTW15cnZU0qSvq4SrKnZtsRFDXUN9cXClmjsMo5dUkRgWDsEhi81fQb/uh
	 JlH5XM9h9o7pyydvWMvHg9Eoc7aBLpctodMPDkHuNG4V1pUt0s+36nJDdwDnYt7wvrM9f
	 4duIxep4LrppFAZNJ+Zh83A4DG8aZcrUu6BFVAcJhgPyeZ+QVspcLvC9AJFfxl0TK8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JS+bzXCqPfLefkTgrh5FHZzG3bXiBKx61D9ODu0AeCM=;
	b=Cn3wb8COECMm9QtpWACemiZYlp+bJTF/zJT/Fe+CAUD79khYxPbeHzT6fy9TZMq1oleM
	 qbtTxsCe38pVwNA9SD12VaKIlDwb17O6ggcPgYH4fwrOLEqQ+x+6oUb3j1XYRMKUL4vAd
	 DJ1ZFdN4LYQ/sPokLvfEs+pSSOjK+YCIFmYNnckWU2eeR4Uf8b0kE0I0B+WZgDLmzYq3s
	 G33WiKjSELOCf8TXg+isRDXd1vbEq/Agf0tfOiEvf66LfxSNqDPVSdKAsM4aIulriaAwf
	 vnOoMH61abtMioi92Cztt27l4+QQ5+PYx9atMJn+CCp3Ae4KwKymAbeU/zQonN4abjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dHEX1RfY;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5AC606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 08:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dHEX1RfY
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39ccceacfso56226e87.1
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 00:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796630712; x=1797235512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JS+bzXCqPfLefkTgrh5FHZzG3bXiBKx61D9ODu0AeCM=;
        b=dHEX1RfY9Bgh7ZP2pkIzfMDDPVfLeocft8fUY360rKuTeI7/tAQE7eaqeEbA3dD1V3
         einrM9Xdw73Em1I9Y4/L94JX87cW6mp9e5vJUMa0i7yhvnhABX733mhyPwPmJUickdFi
         P0eGoFi7ryj6DZYpz+xCPSPytdnbQ+hPM5T8MCbM/p4g2nr/G3gUWicoDlWSmkH4ar/g
         Qt9lW6JrBvMlh1fFX0X1HpMXdKDMrf7izdrlep/2EaeRxmS9ze/Gc521NiBzfaxnu8GW
         uIwmCNk3pIF9ta+FxDFvrCmpyPHBgk1YQzjSSozWnZHDNfKi7xuRnab+BZHbx8Qd/NGB
         rLAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630712; x=1797235512;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JS+bzXCqPfLefkTgrh5FHZzG3bXiBKx61D9ODu0AeCM=;
        b=JEyU1tmIDdES+zhT61rZZuHNUj4+xcb1N043KogC0JpNYP3dSGLVjzxQ7KR38pXl3r
         Cm8kzUCmrzHMZR6+liViaJfeMrAR6ZnD5dfOzk7hUD37YsVJGpNhemZr8eA4XAyHQz6t
         Z8IAuSU0sO8sg8cHfDBOarwHtHBKcGCXzd8qVyjccM3Qke7NvZ22OBfswqJg60CTeB3T
         QXv8BNmlUgmkTQs0QJJFMhxHXjzpjAh9LY4KzTCjuQJHQqTPLf5EkhHa+TWQR56wqCzw
         7bPQ1LpjdaTJFdE3O57ufOtS6YW6BLi8BsX9AtphTaUlsCZuq+mepoW8SgAHPmg2eY+3
         HlCg==
X-Forwarded-Encrypted: i=1; AL+hErHPbcphbNjzzJYlKweiUSd5j+t1JIj0PdX2vynV5tcQ/YfJo31rCCM017ywa51c6xEsYTRnpnfPWup2jQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ4JKTGahUNv3SdJI70GsiZAP7YaiW3ICRVxTBVbz7prfmi2ch
	9Vef8tTZ7pXjhwmTCpx13RMBsiqkBcRktJFS8DmphGw5ql5QfwFUhnffPJdqaad1yec=
X-Gm-Gg: AZFdTZcBy050v7amxna++e67FhAK5mvs5YEeE9am93YJwdeC4VhaIsDnG4wpXaaRxnl
	R3l3Dn4LuzS9ysSYG7U9bcCtpF7dr8Maaf4RdWIwng5xsbZRZXBoDBBvQdA5kRj/f7mB9iAnZhD
	WzyM2+2JgJd/sCZnf4v1s9hmO+2M+OIr5fg3vFcZRgzjpL1NGAbmbg2kegI3Hm1iwsEA4wOZNIf
	V8yr5QA2gttqyp7uAZFunK2s/E73PnY7urzcyNoQqTP9K/75vtCDgJT7QWz7F0nrrVaH/MfW/vw
	sQvwMIHlVG07uUY6vsQg8hSbsM0574xATcGXdgJSE8pAJBFf97Lr/yS4xErCXoHIKUHBE8hUBQr
	wte65lNvjKHFBW8JH3ayRgwTfRgnuRp/YLWLiKCJXWC2Jt7zZsSYWC6iJDJ2oyC2X4fXCXJ644P
	T8Q9o40XearVTmT2Uk6KlFG8bDwoG1YKAMEbyOzzARGIaL/XhCVL83LZEP4Y7LBgXOZZsoQ7cxb
	zNA4e2s3VhikDwVAhRmsb0XFkBG4j2+VO5PWzK6ESRi08zAVeMkzAA2nRbLRaRslT6v6iICiY5U
	ToZzCJaH1Wq4YXCPyIphlF6zpeB7bA2P3K73OQ9/uKS6ovDJPUYBTLUXi0xfiGGWkTDTrnYdmgJ
	MFnC4pw==
X-Received: by 2002:a05:6512:3159:b0:5c3:8f67:419d with SMTP id 2adb3069b0e04-5c38f674372mr973630e87.3.1796630711693;
        Mon, 07 Dec 2026 00:05:11 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b01f9bb0c9sm14325501fa.24.2026.12.07.00.05.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:05:11 -0800 (PST)
Message-ID: <73159022-cc6e-4603-952e-f1cce41acc36@linaro.org>
Date: Mon, 7 Dec 2026 10:05:05 +0200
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
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207002900.2387449-1-sashal@kernel.org>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261207002900.2387449-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 02:29, Sasha Levin wrote:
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

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir

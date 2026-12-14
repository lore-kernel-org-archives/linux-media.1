Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246034;
	b=n4lZ/RJwj5SGoozrGODWRKvGmBjAHksHhuQ6zn7od8NSv0isQpFwXV7Tyyx717+weI2O
	 EaFT6nkclK5sY1PZJslhc5/pipLGqvi5vPYEkVNuvkDvthLnbmtorpGhg0mLIiKY8XLdS
	 TTkJfOLVooA0Xt1PRKXdMB4wGK03HSbxzMZoOsHffe4DrppljVtNBsV90qoZfD79slSXD
	 /p4kPJkiNHBRNnxxUU2BfQMEPEwk5PsaelozkJNlnFZOQUjh3PAUsqlK3CLKsUCxtkm6X
	 qSNmDn3RCJHlU3xVim0/1nzjEdRGCNQ2JiVwTVH01tQ5MjoCxtDBr8hqY2UHZJ0i7DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
	b=LYHUHqHND9gDk7Ik8Y+zQHSXkqARl0O/SP8CBdi8RPlJWdMSmEoWdvRwdvvq4bj/Q3g2
	 d+rFbPgfmn/yGF0nqmTI/ZbFhk8U6oGyMMTposSPbc29+DTLLa3JSHDOm8U240ktKGluV
	 frUh0DTkeTITew1hEbm4DJzKZtp6J20LsFFZaXV/wDpFH0mk0X5FindJn/aG2qaUgWht+
	 TkJVaYxP0YMuevQT4EmzU/o9iT/DCzwvR3jrZufSl/mWNCXeVfaSrEVQ1hBSlvevrsau1
	 Zr4Qd8U2PfZB6KggIUhfYQMoBzbBuNdf/8V7MTezwfm40bqgiXQutPW53JkM/Jnk+tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=foaj0CJB;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9B3606A32F
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 11:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F9B3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=foaj0CJB
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55ca0025c1so580856166b.0
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 03:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797246033; x=1797850833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
        b=foaj0CJB75DXjZuB0iplv0UTU9dRmZpgptMxPcGdTphjh5SpYBMkZ8SWwd5VJnZh2o
         BgSn0lHjrj/vfY9xc2DUB9B1NXe+y9W27xKfAa4smP86VB8DcP9moVM82B64pqVmg0RW
         l2fKIST4KJlUmDu3SjVlmR7B2vC3RWjZg2621AVHzY1SkSKDYFUdggEn4vDR9tefTNWw
         ga4hSfZPCTjJs7MKAi/5bsPEtpGDizxyj3reUm/1O2ulgLTYLPJfVg/T9Eabt3dwOtlm
         JorCLRIOVjDgmofeYKtBNr11D88umhJ2oIKz5IySKVE9MlT6f0moGdzOa66lLUPTa/Vt
         D0Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246033; x=1797850833;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
        b=gdJ0zoljMmhPoq/0X036BsbJpbv8kMjupzhaAn5cx0GLBfwMFf290qSfhxJJh0wOMY
         f/15QlbnYyt+KI5vUU1RvvvpS4tL2VC1oITCeXp90wgEWJeuy3ubGnXA8B71ET1ArnZa
         h5MZENeChxXcvSTcuigyEd/Mw2kgyYsF14GNJoSfMx5+0SHuHjWrEl8smcgBGmpRDZtb
         LWC25HGbd49Pw5d2cQOk8+bWHDQ+mRfTKwntsgLRmyUyNmmji+hhXxRn21Gvx70Un1Rp
         Q9GqvAVFK7J3ri3+0MjcfPlRX5QpqDyMV/0LV+nFjF2CXPqvDl/48RGrBHLzY61GnxYI
         up1A==
X-Forwarded-Encrypted: i=1; AL+hErGUd1n2oELheRyCB9Rzn5krlpk7ZLLrMfc/LFH84FprRKuPeEN1RWM72oxvp4EBacDBCYzpRjyrj8eabA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGn3fGWKuAuAr2HxVL+qAh5YNDzaRYrZ232g+nfnIpWZNIfG+3x
	TxR2BHnwWBPjICxZX1PL59G4uVv9bmT4dTFfErYZxzMPTkDNHG9E+pxbVbsYI4zfMIg5sePNLer
	7lRxS
X-Gm-Gg: AZFdTZcQOPzP2drw8BEiqa0w3w9ay5+ipNJxsgnfofW2Sf+HG09pc4nCDYVzPUdwuJ2
	n6PaTRwqb6dSexcl7L8UN40E0A9iLhqnRNBHn7egtHBrEmvZo98c0BCgym2DF+4QfkL3P+rKbLZ
	bOoAmtr9M9qx2jCfxPZPNd0Ctmx1hJ75JSmCsoEoEeHRV6BQe7E9UYHEyQdRdqv6xgIiUdOA0Oe
	c+82PlQMzfWpEMzkj7sKCYlvCB7VI0MXI046ugXQ/6UA1AUbrWomAgAKFLvhvlvkqvUwMoq/tfx
	3f4n6WQigcYBGkVrQS4nkZ0VrACU+N08KFQ3ZMz0FEDxaG2qM+KFzLjCAysla4Hx9dhDyfDFtwZ
	S0/ZvnNspMK6h3a73IdYfGC6dm4DyyKugWEp4r5RN7TX01ltQE/E11C8BFx/iz90X5U31ebeA9N
	aJu3GTEOyDiwACcUYcO3hucqcpvl+b55k8IPCe8dagy68Qx/g51/gh5BPCBjvsHTJiaoGKyEuOD
	KlfiVU131G+CHm56TdU5axw2dF5SZe16LM1Rh9jt8zlVE/R3xK7uM4IyK+cd+ElU1COBR+Jcr/7
	T+i11Ezvs1xrwXRGo6yIKAMEIb2tQuYJWRAHC30RODACp/aN2Ffy2HSVQAdg4Qk=
X-Received: by 2002:a17:907:7b86:b0:c51:268c:a129 with SMTP id a640c23a62f3a-c55f3981842mr367042366b.25.1797246032482;
        Mon, 14 Dec 2026 03:00:32 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016814absm162881866b.7.2026.12.14.03.00.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:00:31 -0800 (PST)
Message-ID: <fc9f15e3-8167-41c7-aba9-1ebc4aa7e9bf@linaro.org>
Date: Mon, 14 Dec 2026 11:00:28 +0000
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
Subject: Re: [PATCH 4/4] media: qcom: iris: Fix DCI-P3 color primaries mapping
To: gollusciolorenzo@gmail.com,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <v9_cNFWcijA9fOdmCQdSkYWFoERxYdDDhW6efuYEe5AkZ2wBtBZEOPTBEKOIo7w6sp36to1uL7Y_Few8T2x5Qg==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-4-f056af12509f@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-4-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> iris_hfi_get_v4l2_color_primaries() maps HFI primary values to V4L2
> colorspace constants, but the DCI-P3 branch swapped the case and return
> values, matching V4L2_COLORSPACE_DCI_P3 and returning
> HFI_PRIMARIES_SMPTE_RP431_2.
> 
> Match HFI_PRIMARIES_SMPTE_RP431_2 and return V4L2_COLORSPACE_DCI_P3.
> 
> Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
>   drivers/media/platform/qcom/iris/iris_hfi_common.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> index 8c8f5c34a..36a66335c 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> @@ -27,8 +27,8 @@ u32 iris_hfi_get_v4l2_color_primaries(u32 hfi_primaries)
>   		return V4L2_COLORSPACE_SMPTE240M;
>   	case HFI_PRIMARIES_BT2020:
>   		return V4L2_COLORSPACE_BT2020;
> -	case V4L2_COLORSPACE_DCI_P3:
> -		return HFI_PRIMARIES_SMPTE_RP431_2;
> +	case HFI_PRIMARIES_SMPTE_RP431_2:
> +		return V4L2_COLORSPACE_DCI_P3;Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>


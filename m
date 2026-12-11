Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947996;
	b=BbGttLnJFDYQMSz9GptHt+SJhaQ1+fGwrpy1oQYHBl+m6/ryi/QwjJBerXTvT4XkJoCW
	 UOW4nJvW/rEGZ7SrmAidX6b6uTVrtNRVV+7vS8rgqcwzZ+7oOM+WjZbTvP1LtGppm93LY
	 h70hjLCT18LjGL/03sTtaiX9PtcGyd7U5TTIkfyyuxth7BFBKVIYJUm7Ey6nKxys23j/0
	 tJsiboU0Y5wunhHvnW5hSodSpQtgiTEwOtpDipFTeAVfbxV3Jv0vSiP400Umhl7tR6cGL
	 H1OLVBhDyNgROyAuGY3Wj3q16kmjDNhXR0j63+aRRbmIpKu65On1hc0BCtbPHeQzvnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
	b=Cxmx5+ck5RJE6oxDQsBX8AlQeiWNZRhjOJHtG46+0HWiDPY6Box3yIEzyqIMkf54Hh/J
	 kLZz4YrUoa8xh08Q7ECtMX1khKDlTksDizqZd4WE4ExLX/qDAqKmTNYCsXICpWCUXM1Lv
	 aLtnVqN+kFu/zNS3e3jnoSQqpuuM3XtpcIksxGwomOq+UjNGF2aLjfe3coFoHU3alNQO5
	 4gEF8Hj9HNPBnXhswpksrRcLSIwwYm1LecD0N3VMmegfGMcac1nYtKwhFd6HseWlreevk
	 6pYBrvPQIVnGEQC0y0FIcpIdmmRVLaOQk+f5UG6EZR8DWjHUi3mjMPoArPvoZZHbX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rDEk2NxO;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D96D606A327
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D96D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rDEk2NxO
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so4217065e9.1
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 16:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796947994; x=1797552794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
        b=rDEk2NxOvPqVtfUYhrWG3QmXtEkUtSVupaNjA7kMk6kTta8cfyCYzT6uN9awXo4R2x
         G1Q37Qo+3G//DriCrXUTUjoIzIohY8S9dZtJgXKjU5R/AYCm8ETfgIYQZCUyaDPKqPCC
         Cxlx+o9kG7FKNb2lk7ZJkW2WVj/jW8cMij0FDwYBXU+0F53hNx565DXCgs+mXiWJb4w5
         ZiclbMTzdfpYseDai784Uw9BgXOaMZIvwt+o46bKHBN14ny1gZUaRzkKR0rDKc9b+lMU
         /FqGo7qkTT4O943CJBIiFW+iZKn//hMXTVAEQ9e+BjoVXS5iTJ2hC/K9oBTT5CXCCtmo
         YQvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947994; x=1797552794;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
        b=E87uXvMUuMGh/0MP6zA3H+ukk7n+3i+82tcVlWxpqRl8nfzey1htliiBmv8QeRQQfC
         5Eqhy0KEHO23u4UqQ+jqlea7QwrTd+yGENSe+iICUC9P8z22UAK/hLzm9dQAG8nnh8wG
         2WL3iTxK0kmgx0zBvcHrdlMNmrGjoamec6hlIhQstrTu5Z0juJI6D280lI+tXy8XXBH2
         uDl0ZTRONspz/a6WhNYSr65wKMM5zKAV2qPHD65wYVAGWY6xLMnxLFmIWRr7Jp+9wYI2
         PUxqqvQPuP2G1Qad2R4JrBWPSh4m/7+z5InW4g+urdtNPIihz2F4ECb141nuEJEl5wvv
         CxOA==
X-Gm-Message-State: APuU4Z9EDHKBJ+EdUynJPUq+/BVFf3Kpj9dT3wng7W1QVWxmPo6LmmPX
	/Qfqw6HD1a8GWtBdmw4oWshIiDmzi8pUKKeYrnQ8EzaXQJ0YgNYrpXmZwXhZ02nbe08=
X-Gm-Gg: AZFdTZcp62zYztkw6wl++h8vBy/Ll4NrZT4A5yfDW++4PpHzHKrCjrQjJMrea6PsFEt
	yE40F8G1slqYYU7DVwGgaAIZ9gq4Zrtqv/xivQlVPHRgHbEECIMlN/NlYdGvDM5hKsniU+g9QiL
	1m4dtLSB9ocaMoRnaRBT3QqZ3F1bGDB7ZK8c1ONkp4YGX6HwBdKXNUfsFNqfkcOrN+sw6B6snno
	3Fq67xK1n+i3jdCWRus4lv7+JkHQNm/ofFKxsl+PZIuMaNiejVvMmkztmeX9+6fSN57ju6aFZC6
	CUYk5Kjb3SzPhdTRdtnJcxv1UDCq2er2+lB55/l/GmkT1eVCcdds+pZ/n8u3oxXURa1Qm/wvH2/
	iuyiNmvtuz3jWrFD4K3Zm00k5H1odVaOixze3Q1S0f4VthLPuNmtiHEx1vZ2MVXM4ktKLXnw/Ag
	vFeOEkEDzb8t2x5sHcQEMkTgdbW5699v1wGALJ8lXhkVwn0dL2lLr5NxRcJEWmBoEnoAj5z3u3Q
	uia7EjVyivZz7xnmtsgTHt2/i8sFR93H8xIJV7SbAnolDvIyZHiNLjyKgecKt+sCLM3obIqJl1g
	f+9oMjHFF9xEpnOpRuS+SE0wkADckT8irY6y9f/v
X-Received: by 2002:a05:600c:4f15:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bc279f9bf9mr16466205e9.8.1796947994170;
        Thu, 10 Dec 2026 16:13:14 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm5585895e9.14.2026.12.10.16.13.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:13:13 -0800 (PST)
Message-ID: <496fadab-9751-4134-bfcc-d5ca1fcff655@linaro.org>
Date: Fri, 11 Dec 2026 00:13:12 +0000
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
Subject: Re: [PATCH 1/4] media: iris: Tear the core down when the firmware
 does not become ready
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> If the firmware does not report ready in time, core init returns an
> error but leaves the core powered, with the firmware loaded and the
> queues allocated, and the state set to error. The next open only resets
> the state, and the one after that repeats the whole initialisation on
> top of the old one. The queue DMA buffers are leaked, clocks and power
> domains are enabled twice, and the firmware is loaded again while it is
> still running.
> 
> Deinitialise the core when the wait fails, so that the next open starts
> from a clean state.
> 
> Cc: stable@vger.kernel.org
> Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_core.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
> index d558475986ff0..e9b2c11f255ff 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c
> @@ -98,7 +98,11 @@ int iris_core_init(struct iris_core *core)
>   
>   	mutex_unlock(&core->lock);
>   
> -	return iris_wait_for_system_response(core);
> +	ret = iris_wait_for_system_response(core);
> +	if (ret)
> +		iris_core_deinit(core);
> +
> +	return ret;
>   
>   error_unload_fw:
>   	iris_fw_unload(core);
> 

The git log doesn't scan for me, in particular looking at the deinit() 
function, this will unload the firmware no ?

void iris_core_deinit(struct iris_core *core)
{
         int ret;

         ret = pm_runtime_resume_and_get(core->dev);

         mutex_lock(&core->lock);
         if (core->state != IRIS_CORE_DEINIT) {
                 iris_fw_unload(core);

                 if (!ret)
                         iris_vpu_power_off(core);

                 iris_hfi_queues_deinit(core);
                 core->state = IRIS_CORE_DEINIT;
         }
         mutex_unlock(&core->lock);

         if (!ret)
                 pm_runtime_put_sync(core->dev);
}

BTW it looks extremely dodgy to unlock the mutex resume and get lock the 
mutex and then deinit.

---
bod

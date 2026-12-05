Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468318;
	b=Ip9MloJ3+Jes1FEvLY3U5G4PJK2ElZWsS43vu7+as3IvCoG+d61DYRNIZxEj8r/L78yA
	 Syl25l898HygqILnsI4UF6rLuHgfjv+K4lJtVzFt9ojjvNn4d+EaC9zBBMV7TEGpQt91T
	 ofxK54sl8yq+grn+dYm7lGhMiZqxGv6NsPwSn9jq9TByzD85BkXmryvPO44DrQXCuaohY
	 fkjxasP4x4Pg5s9TArqhRh+6SXBidT2buPxu/RvwFSpNMXEg54M5wxbF05IqQAp5jIatP
	 UqyKryu8MPGxVo4SwolmhqaFIMKcZ+TUtXFAQk5yh7ZGJF/MfiGE93MAlVoiL0yAB7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xcgf7Yb6foMXxQUDQdfKoUxzRVbvUpYdAOzWZj0INvk=;
	b=Ioeg0PqJwZhFXRB7O04iXStN+bPsQ5Ka1j3OHk9SLD6UgOXbR5v6ToOLvFEHtQkeT+Jy
	 2ZVO9/rqDFL5jv8QvQ4wCWcu6US+meuHjKEjPPyWbH1wMiZOs+1K998FBo+H03EW4pfHt
	 SXWjPrVrv2IEuOAGdXKvmn2FUXeE2EL77qnelG9MsvN05oiOs4NSaqxy9b7yOxELQ/2vD
	 dDouWJdpqXGWxlz/XLJo9W85fpD4U2Y7hezdOCuzX5EeBrshn5epv49lM8VJOWUEh2M7a
	 32qNLUNuSUrz+rwHUiSHlTYHbBKqVj7tsbG18SfEfyK8CBxwH4jt2iA7TNAyMzuWYbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TKiv5Shv;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF404606A322
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 10:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF404606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TKiv5Shv
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a9be758734so1424280f8f.1
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 02:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796468316; x=1797073116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xcgf7Yb6foMXxQUDQdfKoUxzRVbvUpYdAOzWZj0INvk=;
        b=TKiv5ShvNGy4zCPa8g9t/lonD1RGoMpHoydStdA6MaW5mNTHPyWehRuXlY+43mpUlC
         iHyJDxmxu5xb4rWkcCYlptJ7pLoKbtr1/pOGebLnIEGZVjVZ0jU3czi0Inw1vR8+2Gvx
         70yh+pJ0b1k+R40hfhtBl/ULMzoNalS2Xzy9cq4DqqV8rMKoYZMc6foxcG1Yzzu5SMa6
         X/kgAE1Qu0mwzwetNsVKy4rIMrkEFYv0e4aifl4jyEhLpeOsjhcdxpVGJyylQANdTcD5
         O34nUsJaAL8ZmBdKiNWRzpmdbwdhKqMvseTnRVy0cFAKofmoavBkcZduWbEMpGDDqPO9
         mJXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468316; x=1797073116;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xcgf7Yb6foMXxQUDQdfKoUxzRVbvUpYdAOzWZj0INvk=;
        b=YcDnVAanoFoyuwUpCdMW0Z1Xx5A4d4S64WsduDV/6cmkBhOg9C7SeNBy3HVT5z0vqH
         IbJrDjeXVDnAnoBnrHzBGe1ZVaLsP6j+GVkFBXWKQdVQLEiYhvr9ksSWU1cOah4wZtWb
         4vTiFSKnNEtgKEwDuMggmh11bf0aMMa8qtvsAnqDQEuS/ZzNmsBgMPixzUyp29kc3zGN
         4apsAr+eIVTE3ydCpr9hZWUpIAcQ8sezHZxBUXzNuisQ05MXGBS/jwfetqP+co+1zsiJ
         Pg1xqMsmJ0Vl8Kii5xhX0RPe5YaS8kPaHkywhSgfJgGHHbGMwkslOsvl6gB5TNQ0gjAR
         RlMA==
X-Gm-Message-State: AB4q+uFsrHkvEHQH13tfYYGOHzd5NDigVorCGbSLbJffQk89ffsNcwLX
	UOXs6OCNYvWjsudAFNnt58t4hTM5yUtwW4HBjsFr1DO3O7BcsUyq2U3Cx0tD2+HerYw=
X-Gm-Gg: AZFdTZeeJRIEt6Z/4gDg3CuB9UdFG/3Pp4PDYbIzQTe+BWlOyAE5+wed8vKVp6pjQYL
	+HaKyu3WMZXoVydpKsP9snnbcYPt2EbQ0kJJ79i31tYq5MlEV7Ue8tnzy3tcy21NyEr3/CzKnRH
	7Q9ISPdEXwiRrhI0vmJq5KPNiRUpvD8cjcolbYDFbI0ezX63YqfreY1gEmAxjvU6lLkTSmVnxHB
	HHisQ4bBwWZqmC/9KRZLFyGjn2hneNWq6UpqrdE1Br6n0BzGdYYDhuFFZlO1woVCDbivd1dyC2e
	m1PCPus4YylSAIXRF9vmYSbArPs/QQBUryRXtxjg4LdoG63QfD1cl2xdxH6HydOSNjMzOmK2A1w
	O1B4VoovZEYw17ei9i0pUzNHwu1S/lroMB7HhYbnDmpTl5zQdMvFy4aW7DyM/N3D+JbJPW1Ny9b
	5sPob7NTWPSHZMCHNAfz3Fc8+aMthDwKbYjwyL6XokNVr4tO9LvLcyZv5XPSoXaD4vGWVBBW9dX
	5MSEzZhjasYfvU0ETQQfOVXfMIykYFwHGXv/DdLyobDPBgASKcMyo0OGZOqvoTDtOyyoufKLd6Y
	6km8S7w4cJiYxsFViC70vp/+jLofsJVGXxfw5dSV
X-Received: by 2002:a05:6000:2907:b0:491:fd47:5df3 with SMTP id ffacd0b85a97d-4d1e291c0ebmr8966889f8f.7.1796468315990;
        Sat, 05 Dec 2026 02:58:35 -0800 (PST)
Received: from [192.168.0.167] ([51.37.159.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm10939931f8f.51.2026.12.05.02.58.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 02:58:35 -0800 (PST)
Message-ID: <bb1afd91-5cb0-4d7a-8f71-ffd6b41bc7e9@linaro.org>
Date: Sat, 5 Dec 2026 10:58:33 +0000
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
Subject: Re: [PATCH] media: venus: prevent OF node refcount underflow after
 unload
To: Val Packett <val@packett.cool>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>,
 Stanimir Varbanov <stanimir.k.varbanov@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261205075529.450472-1-val@packett.cool>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261205075529.450472-1-val@packett.cool>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 05/12/2026 07:55, Val Packett wrote:
> of_find_node_by_name calls of_node_put on the parent node, which results
> in a refcount underflow warning after the 2nd load-unload cycle:
> 
>      OF: ERROR: next of_node_put() on this node will result in a kobject warning 'refcount_t: underflow; use-after-free.'
> 
> Use of_get_child_by_name instead to prevent the underflow.
> 
> Fixes: 687bfbba5a1c ("media: venus: Add support for static video encoder/decoder declarations")
> Signed-off-by: Val Packett <val@packett.cool>
> ---
>   drivers/media/platform/qcom/venus/core.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
> index ad10d9746d1d..710dded3bef4 100644
> --- a/drivers/media/platform/qcom/venus/core.c
> +++ b/drivers/media/platform/qcom/venus/core.c
> @@ -306,7 +306,7 @@ static int venus_add_video_core(struct venus_core *core, const char *node_name,
>   	if (!node_name)
>   		return 0;
>   
> -	enp = of_find_node_by_name(dev->of_node, node_name);
> +	enp = of_get_child_by_name(dev->of_node, node_name);
>   	if (enp) {
>   		of_node_put(enp);
>   		return 0;

https://lore.kernel.org/linux-media/20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz/



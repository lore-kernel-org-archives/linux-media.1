Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246624;
	b=WtS6nmk6YXrsNcUmYWCMzxGGaK1ax0Pq4DjkDL8ngdQyzktPlEhagWytKnpedAF+oCdC
	 afc2TgR0e2EgmpC7iEzsXeRQ7SgZoCTeqeb5EQecJmc+cBjHZHveAPsfXQ+gtoiEeRpqy
	 dCW+XHcIpIVj7ZIHkAR3jjVZHDDUKVc4Vt7YTXZDOlpkL0YKn4j3+0nXhavVdrGkTXNk0
	 k90mKbFfnthe3KYvQpbi4HfKuaMxkJZuNYTRp2G/TRAhOKbq+gRn5rl2DbuXHrMpHGHPZ
	 JvjlW0RyYMuqQVwLhKJg7so8+2rnfgz53ZMq4IoQo7E3f0U1ohlVxV5hamH58KEUwog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
	b=GpTiiBo4MMZ63CzvyfjnRVdGrIO4CQZkCJJjBBjTcaYLq22l9cb6vr9rZjCjJFRHOgI+
	 Dk/FATxYet/Wc5qfe7Ayz1XF+g/vw0wp2nYvjyChO/ulqaosXROenI7K05WGD3KGFaGkc
	 w9kzI6M+qYCD5Cn0OEs7KV1gPIknrF9u1cCSGKi43AW1L01TjdoK+R12T32dh3pr1Oliq
	 3AMxA6HhkqcpxHWja5qWk23ofdZh7xPCr1zfdSf9E+Po7+rOJL1V0iFPyOMedmviidwph
	 ZCS/4TDheee2+NQOFZrORjANFAGiEDOGqpqdrgf3QJClsv542CwtWR0cVY7r1qGC5lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YWx6lvAP;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1462C606A6B1
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 11:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1462C606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YWx6lvAP
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so3284728a12.3
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 03:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797246621; x=1797851421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
        b=YWx6lvAPPwauTv9A8CNfuvSMVyHLYkcFlKSYmwg26cWOOTkomBQd7CrsIT7G2xo+gN
         8cqdWjKqa/BzZpMt6JBOq/BI7OdQc8q+WtyJjMDhzbhmSW5acJkTs0FQdQ2slz8Onv8e
         XJ99bgWLeekozru4YGpxJWEGALPCW+SWOl9oZKLYrEENgWHnrBzzfaCT1yv4QKEvtU/7
         vVBI2cWj/PIM2ejqKWr5xkpugEJBewJAi7f1ER3jt6u4IeZcftnITZX7iRNxoisG69aF
         NKu8uTAUmsjFMWQZ0B0/lwRZJSbWdicLl9hL9Pf/gL/xWlxGMdgbyhm90esDikvZRpml
         v2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246621; x=1797851421;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
        b=IYNrdcV7DcCgJrNpRyVh6TMeva5Aqi2V17i4TYy/4TfaUmmvgeFsdAueDUIxMJC9Ph
         aIf4PMUt69qTSBUW5uGEBIwPmVol8Jr4ZoJj2UwqTtiR0xxoTVXaFQVEdVSBCQ+1vDKT
         JAoO/qDbQxPWnx0tcOLN4nNax1eHqSNduucacmfzu8MXUzusdwIBR6HTwATGRL26n/Q6
         W7M8QcmdyvxIYooWRO5imMC2AzOqw/YLaO8d7W7bx+Fqm1vNw+7yeaiqU8NSZvvnk47S
         gR18uD4k8nQce35JDK8q6VHxmYRlzNmVMbfyYEX55cqs1v37aWEuFjlBjMRhs9TSlYyX
         RVIg==
X-Forwarded-Encrypted: i=1; AL+hErE1wiAUwQll29aQiyYKRzk/+uVl/tXh5qFFd+m86bAXPtavpoNxYcCZ9HVMRc623roQrb+nSeI09AC9uA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGuhqG59FxrQQZONwqYd4ROnm3nhv4EHIHJYXiljkOrDT1ifPp6
	i4TQKW9tDEhsOvlIpfWpVhQu+AJDKy0zg4+xHKcWSS1MnUThBS0wuXKmhD9PyyWysnc=
X-Gm-Gg: AZFdTZc7MhhicDLvXZttHTcwlECSmvpnO1DxZdFl4ImBoQaViyqgvghlbeYxXPw1GLE
	KZpKh9tWCjSi0isaVPd7m4BWMQPoTmQkNYW7aL81YtTfYT7/PhOxDRWEaSZ5v/5leSsNOBsu8tK
	hBVLWAI1fDc9VfxYqcBlXcuidnLpGoIf+ONrKEh32pmHkVSI5z+VR7CO/uNEB/Pj6zkFf0h46Ww
	vti/Diq9/7Dfh39pq4O8D94rvVHB2jKP7336yHAKtz4zpriMNuuJRvfoP+7fqPEtFA4asyUnFAJ
	ETPuJH+r72iz39v/TLmuShDLlLEMO/o2Da9K9Rk/F37HDBlLRl7a5zN6+wYFmrymPm6OXWXjSqr
	gJZ0FPCktyjtXmzVTP+PyUtI+UZzB7AU17a3PWugC2UwG414C3STqoCr7I6MEE01ipbghzLvxSt
	N8cAXkOerNprrpGfqqG+oI/gI/qLJuSSJN3WdO3TH7MP/dtCMnL68/6OhJxq3QKSS2/9lOwGwtH
	8yZMYRTvyEGL8avsnYu9AInEy15eSd4bXJ6jWVC9EW0Pjh0xmNIWjD+A18wM2YB8swUqorusKQd
	ptaLxeolo5ZZuJUrQFId+1pj//Vl76h0mqydLwZhaw==
X-Received: by 2002:a05:6402:1592:b0:6c6:e89e:ad1a with SMTP id 4fb4d7f45d1cf-6c6e89eaf9fmr547346a12.23.1797246621417;
        Mon, 14 Dec 2026 03:10:21 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0f4fdsm1900157a12.22.2026.12.14.03.10.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:10:20 -0800 (PST)
Message-ID: <7f2b2857-66bd-465f-930c-89b16ca17c9d@linaro.org>
Date: Mon, 14 Dec 2026 11:10:16 +0000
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
Subject: Re: [PATCH 2/4] media: qcom: iris: Drop PD_FLAG_DEV_LINK_ON from OPP
 power domains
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
 <3kohBtzXggM9M9VMu1xoctc9V_FNvTZR20WLRI0lc9zrD2GxvXBrO7x8wa6qePWFl9XDuwnFQRtL4AQVJLKjwg==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-2-f056af12509f@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-2-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> iris_init_power_domains() attaches the OPP power domains with
> PD_FLAG_DEV_LINK_ON, which passes DL_FLAG_RPM_ACTIVE to device_link_add()
> and immediately powers on the supplier domains (such as MMCX/MX) during
> probe.
> 
> iris_probe() never accesses VPU hardware and enables runtime PM with the
> device in RPM_SUSPENDED state. Because the device never transitions from
> active to suspended until a video device is opened and later closed, the
> OPP power domains remain active from boot and across s2idle.
> 
> Drop PD_FLAG_DEV_LINK_ON so the DL_FLAG_PM_RUNTIME device links keep the
> OPP power domains suspended until runtime PM resumes the Iris device.
> 
> Fixes: 38506cb7e8d2 ("media: iris: add platform driver for iris video device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>


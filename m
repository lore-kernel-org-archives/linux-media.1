Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588447;
	b=mpDQsGkCUADmImxp8p+SdWXRvyK2mMut/vMTrcvD8m7DLYSewGV4YnWvasJxmuc0m16C
	 +JA2hUFY02JqKhjWuOva4p01x7eCe/B1131BXA/HGNMp/D83P74xY9kThDOCyAacTVB7O
	 TvcuxlD8YqxWOckDUI4w0sH0UzXpCxqIArYB+VUvqRMC8r9lY5gxpUh32s3VVVvy/srLK
	 8P2Gui5FITBR9pYmtkJGnPgYtPQousREi4WI4zoFlEEazyEgq+hJMnmp+rYCUQrXgtqsV
	 63KrVTwpOb26nZbZvU3+MJ1oHsxNdzX0qyi/yZHyHDofmNp8zMTjPVx+YtnpS7f3sjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QVdmhI9SmrUB1Hkz3+y0hXnsyWcZaMXp1lLbX92c6jg=;
	b=IcVN6PME+kGycTahGw2FfgnXNzyg/HB/5gd8DprubX3LBIZ6v+eLAPDL0d6F00frAA48
	 a8NUK5s02jcbr8XTxVoAjp05+s5lEbiTy8KgAmQTqPpncMaM6jC7cHK6S5fooBR5vl2DN
	 9nhOYXEjB711M3a4PuifAg4oDUyvXXkGv5O5WIQcRgwE3dnPv5H7zmzhgalgzZBKdmH6/
	 dJdeo22/N9qfYH7bzIu6Kwo+SKObVBOVq41NfK1Xpx8Hi4omNwGTACuF2GX6PwvFl4f6C
	 uito/TGgRilaXHPWzlmKg0gxCftJJaeDa1w+sIZzPT+7EKiTmqBrnnznUX/kBTA7WHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK3jbzwS;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA423606A32F
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 10:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA423606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK3jbzwS
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e647b688a3so293667b3a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 02:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588446; x=1798193246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QVdmhI9SmrUB1Hkz3+y0hXnsyWcZaMXp1lLbX92c6jg=;
        b=vK3jbzwSarzF1y2AFKgzxgTCdFYsuAQtA2UGYzYO5CaFbtKDx0gFltL+pBjtg/1WrT
         dE4o6HiEpSBjv9mqE4VRf1OCgBaPXLBbnpfbuM7gTIE5BLnRpCd25BMpJmSC8zI1rrxh
         Bu+P8Vt+8IJ8uGEFkAmZz0Fy+yuW81ds6NcZ73ZPCU/uW1fMLoKJfOPEFLXTk3MLx6lt
         Eb781OX65ZEPEowqcFWbi8jgHBy+861SdyzCDb8e3dwXjA9hkUVAyUbGeYNTyNcxtEOy
         FiwUnW6VgapVGkrJmru9FyC5u2Dhf0vAmXackkQMA406W9l/74MXIUlGxhRFeCmCKANP
         5Www==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588446; x=1798193246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVdmhI9SmrUB1Hkz3+y0hXnsyWcZaMXp1lLbX92c6jg=;
        b=zkuoAyZQQaWP5pcH+onizswcu2t8u0fFxKqU534zclWxgzxhVga7fXvPDKia9pKBWc
         foDKjt+BpwTHPbr/m2xDtqQ1h3ZYmyV1GITXHM3EzzvTWjBY2LwMCM55+naulthYmwQs
         bkfj2RPFrvevCjqVPxiHDRefcGCIFz6B1gopSkz/IdTmBwLPE4MddCBu0TEHa4kCvZZJ
         JM5JCpnsvju/eMa7gpnTT9P0lsrDN+V1WkhtSpc7WUSLSbiuBJWmKe0rwU7kZEFwyq8w
         Z6PMl2iOO5aELNqNK177B8ojmtTSli0T3Z2+8//V05Pk4wqXdDERpQk0XLp5W5zwqEI6
         7FnA==
X-Forwarded-Encrypted: i=1; AL+hErGaWuX3iD/VNoEO9L1W9p8qcxWmwYnlkkaxgV9Yj+jNV80amxsQR1Zqa/sHZHToJCsqZagxYV+gBKr/Hw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcbnnhYQqTFkYp2ukHZuaevrj8w/eTe6ox/XZ3oa4oKt5agd9a
	yPj/0vW9qymMjRDcIiYADPrVBpmIutreAfjZ0iWYJ5/4+zV95U+BbpvT
X-Gm-Gg: AZFdTZfPej4Pfp/o3GMlQmbkqO+++YkIJmGmuxEhf5Avk7ltoElTxOaUUQOK5+yd1b8
	l9IDIiUS1TRhZjXqNEhfIY5mwG6D+RTWSJ8kTFBxsbmxiNdZjngOcw7TPSDAyCW/V4uMvmvJbl0
	WlGx7dyoMR/CB2TRhpulPBC+rR/cRp5wszKqRLXOAL0nhV5bnSLz2NvTXw6tLy9Y9u3I1sNZ3yt
	oBwn4RH5gm2qHxthFvgMvrAomwGxezFyvS0oxxwXChxtNu9Abi9WXxDagczsCGa4eDRpMFyqZAI
	vFuq7VQBqEW2hb0d5Cz3dp/MBmo0ljmk7B64GxsGT4zg3ANIrAzKCT4/DnFBm33tLu9XwtKabEs
	dpq/1kS4tpz52hbSd37eT6UPN1JEeMEHjOh7PonkvofJKY6Fm8cNB3am4yRrLtQEOmHfhh1s8mx
	hw6vxIysqW5o/ENdOYiPQwHswyeq22aQUklomT7RfdNWGa4Y3xIFj4hFxoVfKYA2KbU46UxWjKK
	wYYO6zSHaXB7yyP1DFPvf2QMUHgLMUU6ozDUQD+WriplIjofXDU59qOxdmmiSNs8Vtb4heudzpK
	rNFR3tDJ8hl1yhhTiYpRVQ3lChGjxokiSrYN3tX8TYYjFwaZbLHB3ahcueloHecoii9jy2Te0o+
	qcVlQb509SgqdfJVj
X-Received: by 2002:a17:90b:4ecf:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b970007201mr2650047a91.13.1797588445977;
        Fri, 18 Dec 2026 02:07:25 -0800 (PST)
Received: from [10.11.17.178] ([165.85.203.123])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c51b354sm1894307a91.4.2026.12.18.02.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:07:25 -0800 (PST)
Message-ID: <dacfc916-59c2-4078-b067-eae3d8d0d139@gmail.com>
Date: Fri, 18 Dec 2026 18:07:19 +0800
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
Subject: Re: [PATCH 6/6] media: amphion: Restore VPU setup after power loss
To: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
 <95758186-21e6-4cba-a18e-7a16a67ba42f@gmail.com>
 <ayTp77KQfLzPFOYV@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
Content-Language: en-US
From: Chancel Liu <chancel.liu@gmail.com>
In-Reply-To: <ayTp77KQfLzPFOYV@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

>>> @@ -708,6 +726,7 @@ static int vpu_core_probe(struct platform_device *pdev)
>>>       pm_runtime_put_sync(dev);
>>>  err_runtime_disable:
>>>       pm_runtime_disable(dev);
>>> +     vpu_core_release_active_resources(core);
>>>
>>>       return ret;
>>>  }
>>> @@ -721,6 +740,7 @@ static void vpu_core_remove(struct platform_device *pdev)
>>>
>>>       vpu_core_remove_dbgfs_file(core);
>>>       pm_runtime_disable(dev);
>>
>> You can use devm_pm_runtime_enable() to simplify code in probe/remove.
>>
>> Regards,
>> Chancel Liu
>>
> 
> Thanks for the suggestion.
> 
> The probe/remove PM calls predate this patch.
> And the new cleanup relies on runtime PM being disabled before it
> releases the core resources. A direct conversion to
> devm_pm_runtime_enable() would defer the disable until after .remove().
> I'd prefer to handle the conversion separately so we can preserve that
> ordering.

Indeed, it's another topic.

Regards,
Chancel Liu


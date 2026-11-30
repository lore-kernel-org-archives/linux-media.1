Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053052;
	b=Ao0f3sMRdgTWggNcPjXzhG6Aq3VZ6s9AfW2cxODOcguRfBtZ6eaxkzwxErcmrXo0+LNI
	 aQcnMYSgd6FC0ApvucpRDyZVds8XM9YTa1Bdi2q1VE+Oc/gKItz6T+LdC0OhXjH7owXr3
	 mrceFEgvGR5LUd9hJgZkeCtywgKaBcJdGCA/Omjpl1FhXsnkSSDmtO9t1NicmqrNIvrR+
	 WrZ3hoeG6H437NiRCV/ColnPw3n5hvqv+Q4HjlGFx8hxVZVg+20hozAMLaluLhktpH7g6
	 S7LMjMo+mowqzwABEVGUmjVdSU8stHa7cEhpP5bLfVTmrQhxej5vyGcp5am9Rr6eeCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pTLn40DgLNIzrw1o2o2iOnL5sbrpyrNIRG3ZW3547bo=;
	b=oXumC9ecbGK0YQzczfJYQWtKrSn3PrJopX9IZJDXaGE18zA6EceqI+ipg+a/P3BSgTth
	 kXKnIRBl2c6+D9DFpvbMBdknDIejaQCnN1NRi0qOd166UmQy4c55LeGTVvPTrnwDFJfWU
	 Exbt4Hhnle/1R/qsZxpEQeaS+33P0rDXcldn/+qAUPlmVkTcxpztx4w44FwqkI8I2lKbN
	 EWNuZu8BGCrFQCn40vl9xcnYeotGcXd/FpzCmWyKzaLj+uQI9WZRXrh8rOye3JlJSp4FU
	 JaF6mI7iO/aHwswtTq8RJ+xKfld2P7GujpUh+r6T1fIGjmIQy2DOVArwHT8YRfblDKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=vABdmpbK;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE6C606A327
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 15:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE6C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=vABdmpbK
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so13496835a12.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 07:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796053049; x=1796657849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pTLn40DgLNIzrw1o2o2iOnL5sbrpyrNIRG3ZW3547bo=;
        b=vABdmpbKjPE9zeXHzQQA1lq0yO8MHCFYs1ySO37yKQOM7pm+AP1yQLVNkPIF5CK17G
         3a6KJMmauF3egJQX4yZnenNUCFDnCpYadIHLNGecXSltWfqatkhzEzpc4uL5bc11kSHU
         CDygrh/tB5wFll58I4UzmnstUUyBn45m5JHWimtuhzmvBG4+o++6Th/Lx+zuJ2KNSh0k
         qjw1WrQc2+72y/Bb3b7T52R8Ax1SZESfCATxvSAHNz7N/4YR1YC42HYnp3rFNpEe/xkN
         2XLrNh7zyzc/fPaH3064d9Iqm0m/zoosVywSS4T1wleSFrLRkECOQ/BnDuNMCPQMphCo
         6cJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053049; x=1796657849;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTLn40DgLNIzrw1o2o2iOnL5sbrpyrNIRG3ZW3547bo=;
        b=VFP+fYF9VjBrSvHtmdJAsJ7CpwUa+Tk8Wf/Ny6tR8PXdWUOt0OUrIFU3OmAhcqI3vi
         BKtzRjfC1RkW3r0109Lg20PB+J8iNhJ9GU5x/C3tKtL5vDn9sZUHZstWpEjHfwl2Fz1u
         A9Zpt+AXRCWqiMqEmptF0n6CpNnTz+AgbcdsK7geQiVGKRO6obb4bP8tKCRv8e7cPcyB
         tmk3K1dev8fqEr2ozA7r5x1clGnh+mQXOX75qwoGpAkvyolfyuGCu1rNvkIZhWqe8Afj
         9FVeanOJeSRVneHVf0A9OfmuR5dVR5JXCWxzXKz/qKQ1KCU/xRsJDtD1LFczy09NkWAG
         H87Q==
X-Forwarded-Encrypted: i=1; AL+hErFohOy4Tg0zlpnxbIyaHduMc7zLafopq2AD53J9RKTzQ3GuTkIQjKVRxi7MsE46Fj26dkZmQmzh1y6QyA==@vger.kernel.org
X-Gm-Message-State: APuU4Z87hUlhCcsoG4HoxcXu6veXzn+92YjKFqq5COaST4JwKi77E8/i
	uOhOcLJqq+yCBrx8LmBWs2JAi3ttm1cAruvIUEyr8izaPoBTmsA/biZOHJE3tyPRTY8=
X-Gm-Gg: AZFdTZfhTelaR/9fSe+tPjVN4qIE26GyHS5UpXDxUqqHhry0Bef+9hZIz194cm6btgt
	YwfncYPMC+qr65viOxTW+0j6I9OSe5x9q7j6iX5J+qJ54KvTcdIIuXfwChQLj5mD9IINiwIgr01
	Blla/OJ0YY7ONA+MORQ2ImOCgWqxFRvKEPcIkupor+fNeDZufvQkrE1ClHf11Jj7nGE4NVkegQe
	74VbRZoZmOibc2lOa2PLb+hqhHk3xnr9cXVKHtoNumWV6Oo2Z+BGoE1ZcTlp5vqZqtzMWobmoCH
	CUkxyJd4ifnXIycq3Rm//ZG1xFthY6Lc9j3G3mxEVTkcswzkMyiTWqjM3khaw9Lzrkd+ec5AJrT
	8ktwXzqqruhgBRqzgf+RR9eHwHcYKEoHnDTThk2SkYY12PUrapK6n9uMvTn1rd6tmmUZl/B/NZj
	KoocKR+nB3BXRu78j3Kvg+EKdIVzvSn6vNOpBEljv+9zVEBVHiZtSl58ObhjAjcdT6+0Sxr8m1b
	oi3H+Ua43n9bb85UTif4E3zHgtt6ovUaNoFy6GxfV2uKVax1I3rloxtNAO1f1DwojV/SHEpWcMi
	rRRtOpUa+XyRg8AQUt4YuXdTiGPc38b7191cL0E80c8wLwzVIz7rxif8Tdtu8Mcc4gO2tXzET8V
	+J4Pg6SP/PCzDCKrRsAOBwtySJ7z9ltPf8PcBM9KMH8bbkbw=
X-Received: by 2002:aa7:d34a:0:b0:6b7:834c:ebaf with SMTP id 4fb4d7f45d1cf-6ba1fb13207mr17174256a12.12.1796053049429;
        Mon, 30 Nov 2026 07:37:29 -0800 (PST)
Received: from [172.16.220.224] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba9b131d3bsm11573175a12.34.2026.11.30.07.37.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:37:29 -0800 (PST)
Message-ID: <0cbd841d-dbc0-4937-b9fe-9f6316cc48d3@fairphone.com>
Date: Mon, 30 Nov 2026 16:37:28 +0100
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
Subject: Re: [PATCH v4 1/3] dt-bindings: media: i2c: dw9800: Redocument
 DW9800K
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, =?UTF-8?Q?Andr=C3=A9_Apitzsch?=
 <git@apitzsch.eu>, Luca Weiss <luca.weiss@fairphone.com>,
 Daniel Scally <dan.scally@ideasonboard.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <20261119-b4-dw9800k_cleanup-v4-0-df26c431595e@fairphone.com>
 <20261119-b4-dw9800k_cleanup-v4-1-df26c431595e@fairphone.com>
 <20261121-judicious-vengeful-ant-f9bcb1@quoll>
Content-Language: en-US
From: Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
In-Reply-To: <20261121-judicious-vengeful-ant-f9bcb1@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krzysztof,
On 11/21/26 11:43, Krzysztof Kozlowski wrote:
> On Thu, Nov 19, 2026 at 10:51:23AM +0100, Griffin Kroah-Hartman wrote:
>> The DW9800K's properties are too different to justify sharing the same
>> bindings file as the dw9719, Create a separate bindings documentation
>> for the Dongwoon Anatech DW9800K with its updated properties.
>>
>> More specifically:
>>
>> The DW9800K did not share the SAC1 and SAC6 modes
>> that the DW9719 used.
>>
>> Description of vcm-prescale does not match the calculations labeled in
>> the DW9800K datasheet for how clock diving rate is computed.
>>
>> New property timing-control introduced to offer more fine-tuned dividing
>> options available to the DW9800K.
>>
>> Signed-off-by: Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
>> ---
>>   .../bindings/media/i2c/dongwoon,dw9719.yaml        |  1 -
>>   .../bindings/media/i2c/dongwoon,dw9800k.yaml       | 91 ++++++++++++++++++++++
>>   2 files changed, 91 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
>> index 8e8d62436e0d0c4f9af9e52262b23881abd37cec..38db0764c0f70ad49295dcddc182b7e100a68b29 100644
>> --- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
>> +++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
>> @@ -21,7 +21,6 @@ properties:
>>         - dongwoon,dw9718s
>>         - dongwoon,dw9719
>>         - dongwoon,dw9761
>> -      - dongwoon,dw9800k
>>   
>>     reg:
>>       maxItems: 1
>> diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9800k.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9800k.yaml
>> new file mode 100644
>> index 0000000000000000000000000000000000000000..99f3b506cf12c63ddef1e3d18fd59179a5e7800c
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9800k.yaml
>> @@ -0,0 +1,91 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/media/i2c/dongwoon,dw9800k.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Dongwoon Anatech DW9800K Bi-Direction Voice Coil Motor (Bi-VCM) Controller
>> +
>> +maintainers:
>> +  - Luca Weiss <luca.weiss@fairphone.com>
>> +  - Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
>> +
>> +description:
>> +  The Dongwoon DW9800K is a single 10-bit digital-to-analog converter with
>> +  +-130 mA output current sink capability, designed for linear control of
>> +  bi-directional voice coil motors (Bi-VCM) in camera lenses. This chip
>> +  provides a Smart Actuator Control (SAC) mode intended for minimizing
>> +  mechanical vibration.
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - dongwoon,dw9800k
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  vdd-supply:
>> +    description: VDD power supply, can range from 2.3V to 4.8V
>> +
>> +  dongwoon,sac-mode:
>> +    description: >
>> +      Slew Rate Control mode to use: direct, LSC (Linear Slope Control) or
>> +      SAC2-SAC5 (Smart Actuator Control).
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    enum:
>> +      - 0 # Direct mode
>> +      - 1 # LSC mode
>> +      - 2 # SAC2 mode (operation time# 0.48 x Tvib)
>> +      - 3 # SAC3 mode (operation time# 0.72 x Tvib)
>> +      - 4 # SAC4 mode (operation time# 1.20 x Tvib)
>> +      - 5 # SAC5 mode (operation time# 1.64 x Tvib)
> 
> That's ABI break, although you explained the reasons, but ABI was
> released and I think this can easily support older ABI while fixing
> things: simply use old values without SAC1 and SAC6.
> OTOH, how did DTS work with value =2 (so SAC1) and =7 (SAC6)?
> 
> 
>> +    default: 3
>> +
>> +  dongwoon,vcm-prescale:
>> +    description:
>> +      Indication of VCM internal clock dividing rate select, as one multiple
>> +      factor to calculate VCM ring periodic time Tvib.
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    enum:
>> +      - 0 #  Dividing Rate -  2
>> +      - 1 #  Dividing Rate -  1
>> +      - 2 #  Dividing Rate -  1/2
>> +      - 3 #  Dividing Rate -  1/4
>> +      - 4 #  Dividing Rate -  8
>> +      - 5 #  Dividing Rate -  4
>> +    default: 1
>> +
>> +  dongwoon,timing-control:
>> +    description:
>> +      In LSC mode (252 + value * 4) * divider value in microseconds
>> +      In SAC mode (6.3 + value * 0.1) * divider value in milliseconds
> 
> This should use property units, so microseconds.
> 
> Best regards,
> Krzysztof

I dont have time to finish the next revision yet, but is this updated
bindings more in line with your perspective?

   dongwoon,sac-scheme:
     description: >
       Slew Rate Control mode to use: direct, LSC (Linear Slope Control) or
       SAC2-SAC5 (Smart Actuator Control).
     $ref: /schemas/types.yaml#/definitions/string
     enum:
       - direct
       - lsc  # (operation time# Tvib)
       - sac2 # (operation time# 0.48 x Tvib)
       - sac3 # (operation time# 0.72 x Tvib)
       - sac4 # (operation time# 1.20 x Tvib)
       - sac5 # (operation time# 1.64 x Tvib)

   dongwoon,vibration-period-us:
     description:
       Vibration period of the actuator (Tvib).
     minimum: 1575
     maximum: 100800

Thanks,
Griffin

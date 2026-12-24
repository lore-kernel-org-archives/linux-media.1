Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108410;
	b=hkAwiGbLB238X/rOADoyRwssUukhCacngeRjWbJJfvkyd6nU9VxzpIGlIqhJc8XRWJKD
	 ctMj3II5qbYurvI7HquvzbwXxuQbdQnKlNUhcYZsmDQbD/6V2Wms0sa9M2SPCYROA4Nn0
	 z8Ov8GddETkEIs41a1l/TitzwZyLSneQ7yMI5JvOzfQV4rwTc4svnnFZa6KH4xdQBa4GA
	 jB8pOxjQmuF01UsLWmr0XXt4LbLA6k4hl1WCVLlILxNx6MoYpmzZaGVFevYe0yk88CHy1
	 212O2a5aBvXsrEKsqfxCnRjardMTw4hCoy+kDIP6Tfm+QyxCPKN6tYu0buAe48slXQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
	b=VUiECrdbLUvv8VwAZvEYnf/7KCLVZgZih5hK6aAyt0/DVYtNYQWR71UAQpTXTw6YdgZ2
	 ySCFYHuCLgmY4gojdhGFh87O9bsxziri5Njp3yzreik1H7QeSIRj9zA1ImNEb3E2WdiGQ
	 88s55idEkND4dsg4HB/Dw0qG6f8C7K6fbEkeGNAWwGhHx+wYFBbcWiXaiALNJ68kxc0GQ
	 Praensri5FE3X11k4JuhQ6sZiPTMgWmh2kdO74dC4J2D4qLPg+aXTyumgtyyx+QfvzAU+
	 vfAIl0TL3I1oK7x/YJ51dnMEXdfj0LPJm4sU/8N91TuzNFfUqAJhVI3pD95Gwt/vIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iq2HaFj5;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3E1606A327
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 10:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3E1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iq2HaFj5
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1374461f8f.2
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 02:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108407; x=1798713207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
        b=iq2HaFj5MfoPbcVllI8bqV6jgdQM9af0NuYk8t1pLDMynY+g19JMnr8DOfc17gOk5r
         d3JS7LHnuprvJBPfms/012M2Zlr8uqDWaF97nyvettZH2TH22McUY60CqGONl0eu1XDH
         7+9K0ntT1+Z9ClBKll8bGRajK6aKDHXNu85nST5/UHWO69Lg3PhjehYBR14kOlEc7NQq
         qRNfy89Nj54+LmfDyiiJo7O4gtM1Cc4aj3uWx1naxWMhYk/k9SBIQ8PrWWqLVEoLmxQV
         WS58iXbqk4HZGrLk4ebicKBilcXZl8l835AJ5E7tOak2ioXwZG3RNjnzLyGgP3xbwx05
         pctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108407; x=1798713207;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
        b=nKjS3HoNRyUoJ88KpEyhccAUFAZO3VFR6nKNo86gZ5wIcXIYYXlqBQPHgcFwW9tDFt
         j7tVYqevhqKwe5uQhdrEzf+AGgw8DTrv1kjgDBPV/cKrfc6gFm0crEhQnbXLoQVT4XpD
         PQrt/1w8PYIZHGUdhD5jZmx9Vpezzcqr7JYl8aTKZpVWtzgqBRFMfAjN7SZMylec+lUb
         yrAgxA+UbcuaaLJEfhbLtMibFxrZ+HMo/HrrT8RpEXF5s84wAMY97XBfyHUFclpwtR7i
         4b+J93MKLLyikgBt9pa6oiPysEAEF+UDD/XISasS5zS8KhDMaBpODCO8KhB1B/jHX1QY
         O7dA==
X-Forwarded-Encrypted: i=1; AL+hErEe98AFK7U1RnW3UVYoNXI2aB8JTfMDmoTp99kYGzMJFReNOjECV7XcyNzsiyeUEl5zFTSc1r5EiPUN2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7BMimgrKqqNQLwcrOTqQrc/mql9eBYIwgn/cBffGuJu1zNkfM
	UTdtIWh9zeu0S4OTbx+uVdHsX5x24bT2F+vAB3hpXsWG/BREARoCupRHCvw1VW2JKhY=
X-Gm-Gg: AZFdTZdZ7s2BA503jdtVZTo66GkNkKKxahWiX6cdznNwaPtcPLY9++y5WkJgFVbf/ch
	P/INCVmjsOGjsGlJE/G73NF3wuYehRnu8T+SyMzq4ayA8+SF9VKwGRBqjTEJScoZePhn3z6kkCc
	I0llD4uA+ubMizD3sh99KKVjEXw0t6JaAyXb6ryE2Nk1TupujJP1ELgP0ZyOCzw04YoXn5gszS5
	xASLv404sdKEo+DCEaOxVKUkJMXzulkJvR64UZ0JMTWOxviaTDX1FpoCmzVe9H8xQZ/x8Clefk7
	2nR4zP2u6HkVlueit8BjP04UHqgBvB+sA4wRMlo1OCHTbrpiIrPQ/gwUB13GabebHWGCUUSRa7A
	hILRRPFwJU+Q+1/wO3QQVe5aohsEl2zVFEgLbbJ0i+ePGNm0CebF9dyQ/FMJacLsuBM5AHuEvid
	eznjw1A3PBSJxySNBeymqK9TRzJJHehGHa9KCJqg53KdrxHAQv4XyG7bw1Q0UPaz2fmSmTiI01a
	IBMOaIYlEEqerLiL05vwvkJgDWnmMkCLdDmUEJ9//B5LiWiDl9mIWiTV3M8Jmhtk+SnNMCgUhUV
	YvSZgtZB+kOmSI+p9R2JNOCPKmCR8aN08Lc5zMRO/gSuA7TGlMSMXKPD+4qX9bRB
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id ffacd0b85a97d-4f153c13119mr384081f8f.8.1798108406867;
        Thu, 24 Dec 2026 02:33:26 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm11714960f8f.28.2026.12.24.02.33.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:33:26 -0800 (PST)
Message-ID: <e2ed5e88-6d2b-47d5-8b79-eedf370d2db4@linaro.org>
Date: Thu, 24 Dec 2026 10:33:25 +0000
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
Subject: Re: [PATCH v2 2/3] media: qcom: camss: Vote interconnect bandwidth on
 SDM845
To: emcp@enser.io, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss
 <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-2-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-2-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson<emcp@enser.io>
> 
> sdm845_resources has no icc_res, so CAMSS on SDM845 never votes for
> memory bandwidth. Its camnoc masters get whatever other clients of the
> mmss_noc to mem_noc path hold, in practice the display, and with the
> display off capture stalls. On a OnePlus 6T (IMX519, 1920x1080 RAW10),
> ten 100-frame captures each:
> 
>    display on:   10 of 10 complete
>    display off:   2 of 10 complete, 8 stall after 0-1 frames
> 
> Vote on the AHB path and the first HF port, with the values sm6150 and
> sc7280 use.

Trim the commit log to here, the rest of the commit is just fluff.

Then.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

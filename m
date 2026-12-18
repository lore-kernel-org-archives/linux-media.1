Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599622;
	b=1B2G3o8EWoswn9KT6BIxeyjSbwNePa5/aoRIm5ptcYX/JQ+L1uEHO5X08iVQLHc0vR/A
	 uYDp49fX6FjCbUMGw9fwNRlrO0H8TPIfzGbB4o9CqOmc2+C+MUk2DmXI2xvzODHbB8qwn
	 hilvY6Lv2IGvtS1eRIhqX8qP++Hc8tetJ8YC4ulOPOUnzZ2GxFVJtJVafFQQJ6thNJXgd
	 0GVMZfzUTG/qDp7T38CTc2AlwEg9TS51PSMcryLevEx4SFAFMoxvjDAicaGf5Hyz8Djb5
	 DD4wqCltax/KdgbRGxLVzQCoXkxsaLHZ7IpH1WLx/uIX7zwOHYXeNmWQopah0oZqiJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=L8L7LxI2faaQ1obquex/hWhSmvhSu+iUnedSR8DF480=;
	b=WgrAlRBjyYIVPwMe3tBuPHxX/+xGZU9ZaXgLq2g3/E19a2DiqR+p+wU5NpuAqkw11xbH
	 5qMwad+liA81Wa4QhxjVn5T+gISP/7g5TNYLD6PWh3NjCkOWhDnideE9jVorgU9g12OQc
	 7/D9M5vZRr0mFIwEmdUhBQVF4nosOY7pU2hBMf354n2Mc/WEAyfAmUED3Nui/q+qpz6zr
	 wVEY6se1gY2OYwqHL/8aLWkJJ0sEaPpwIgP0oP8zPVgPpS6e/hUx8K6xvoz6Hm6H3DHzH
	 qVcNAh+9Ozeshi37QqoWfKt9r9tQQU7Gc2OSB05M+7YfbMKp6jXkhB1/nXXTDp08xmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ov1dGnqP;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D19606A331
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 13:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D19606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ov1dGnqP
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1582041f8f.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 05:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797599620; x=1798204420; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L8L7LxI2faaQ1obquex/hWhSmvhSu+iUnedSR8DF480=;
        b=Ov1dGnqPbRTy/KhpzG0u9iH4C85UHnN/oFCyVDVjmSTTINq3J4I1HjlqnI5bXe6569
         cte9JH9V+FRC1+i9xq6F0ZHZxSvOJoynMZr6YukyYY4Kb22sPjnqmgb5wtsEF0QkQj1c
         iqOwqQvaK4HyeMCdQd89XYNYZDpti2N7FCzFdEzkOI22Wmv5mTHYa7ybJua93r9KkWjt
         a5m/n1Oj3DeV8HdGJeTEwYm3+jjFbBPI+xfg3dLTp1QExuwBoM5aljvIZer7qQCDM7XW
         Tyzpz0x8xejkAuv5swWFk3Js45N1An3Ee6ZJwDYbMTd8YpY30S8ea1KshSeY06FTlLYC
         PQKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599620; x=1798204420;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8L7LxI2faaQ1obquex/hWhSmvhSu+iUnedSR8DF480=;
        b=tjCkmPDgKaRRy/PWLsHfzdWn2v2+HS3WRBzw88TSoeRm6fZKbEODhbuYFu+WhV6H8u
         /ohqbuM+MRnHNk/La8LiGUU4OMxODRjH6qn1CNS5sjGibXahp+4c23tFs1n1KG1BoSOV
         PvUPYJVr4XWQz/8JtNJ994Vm/1KwBgexGYXKbU+XN5g/ZNU/tO9VM5MMHn999X847vzu
         tIe1rWd9qM6gPhtehULbyU/blitqoJZLlWA2BuZrDM3SbRULTteqaj03NykOvCYVfUza
         8CwqipPFVH75zxIRtfafvlhBKNA73waslcNmEk8WAQ20XcQN82P/zXtj0vdH+fNwq7FZ
         VMSg==
X-Gm-Message-State: AB4q+uEOpuNSLK7Kjo9wA1pD9Reyfe+5uT9CicpP3GPxZ7W4jmlg1TZE
	cqvvOUZE1s1sHVzVD6rP+g+aHWlCGWl08eaQIwomL093/4z8z2XA/0ka7ejeADxJ7J8=
X-Gm-Gg: AZFdTZfOFctto2n+c8nU6R8SE0HJZM98Zpf0VoFpIPkj+XmM13JTC3Vr8Exo7oT7U6K
	eSJFgnf2hDky5i1f1aE52Fsbp/EssHjFSEu06FMC5WuJkYqQCaHkZ0KpwsEi+B1ZBb76JAsSFT0
	CCvPTp2ROTVNRpXDJgl5ik49o+vzk+Rzz9FsoBBKt4B8KFsa/EDMl2CCkMzOLQY3NyNcXebtFe9
	A4/hvyBhy95jgdmG/YwFigcgJ9npVsYsybM0NwwMnDBfxM8b1GYqErkwl/1sj4FOOWOcB3oqAVB
	3rmfY3IOem30y2V2CERQUw3zUIXpMJDlaIFKdlU40mz0LH/LXwG8l0Gxq4mhjYzmTS1ky4N5pXb
	HHPs7ZtoUVcIm5bisnEm6ApdXXtJ/+c4p0fDmMjK3GGj/C2JY6r3wANAPuSUwFuaoYeMY1fHIw+
	bEGjVy/6ERlXTOKmIbVL4UqouHa3IcnwC06qx1Wgdt21RSssR9984iLhBVJoWKT0pQ6fK5huQ1k
	+aygg7ytZ3RalWDA4KUJ2RtPGxoS8/0G5sKUYGRGs19UNe1n9xI3lkolh8pA+hfGQdh3DvgxPMU
	HYGd0i/No8dwqV2QcudrBI6/g6ii9gLDD1mC2EIE0ZAdgMEv7aDOYhiiHA8AIA==
X-Received: by 2002:a5d:5d0c:0:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4ed6e066f05mr3096260f8f.4.1797599620367;
        Fri, 18 Dec 2026 05:13:40 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ed325d63a4sm5395658f8f.29.2026.12.18.05.13.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:13:38 -0800 (PST)
Message-ID: <dfec1d22-1fd0-43c7-adaa-771d072982ee@linaro.org>
Date: Fri, 18 Dec 2026 13:13:37 +0000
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
Subject: Re: [PATCH v14 8/9] arm64: dts: qcom: shikra: Add OPE node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-hardening@vger.kernel.org,
 Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261106-camss-isp-ope-v14-0-49c426cd2715@oss.qualcomm.com>
 <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
 <e90a7ff2-ca28-473d-b31d-b29a217b1b28@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <e90a7ff2-ca28-473d-b31d-b29a217b1b28@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 12:23, Konrad Dybcio wrote:
> do we need some sort of a limitation mechanism like iris is
> now fighting for?
> 
> Konrad

Not for the writes - Iris has the problem that firmware generates 
different SIDs depending on the IOVA address for reasons.

That's not to say we don't need our own device / iommu domain just that 
"ordinary" upstream writes "should" be fine. YMMV.

I agree though its safer to exclude CDM for now.

---
bod

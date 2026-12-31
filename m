Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717407;
	b=fvYKGsN5ZHSKvxZL/lK2Dbr459JVLATpzhxCKMvExA9MKucZq63HfM/60SEbaQvJECO4
	 Ht0hBd9aTSJOq60mf+1KUpLeC6m5fxc6w1yFwekyLVpBI6I15Qr1VRDwg10+eob5mNQN+
	 xR2KDdIv+acau2Zsfncl59hboX2ybL9zFPvBEhuWja1Cnt5dVyv7VKe4gAYWpZNrtq+uK
	 cdcNTy/1neAI8zd2nBFjzMSxWZKQ6vzVYWwb/1XYJ0oN2Scn+j+415cbzFwqW/3zIaLwz
	 Ma/ZPM7wLmDhG1yK1wvBMRwRDWIGlwq5cDRTwBJmfe0lfi8oHqlTYkjRriUKWOkbjJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
	b=OIxkkU6jtCRBaBxndpTd5E9T5TuDwm9nklf7gGLmm8TBcCTLSPE1mqlYtvFzYsN4zRAj
	 Fn37b6lllWwOEDH1KHA6imrE7vpbkyQJWR8XBWihD49ebk9JKxl03+KdCXcbgfLafmp9s
	 tn3qzoCHzc+ZxxNT/kAAzgeNU4tbfN9kkLhEA7T44zcQ8ywtjPmUqZIG2fj51RreQE64W
	 CtJ7ns/rzd4uI6UiH70mXjKs/hhCR3HIYktLFrzSEnY3VBIdodKBJuUHYF3I8xGcUOl8K
	 sQTOnThwmp39Gh0AMB9xHED38EKH0WleQWnYnvhgQ2BgaC4hhCtrLAOmEFzhY1mZ4Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B76606A68D
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 11:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B76606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3021084f8f.2
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 03:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717405; x=1799322205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=SXjkmUxbM4LpYO911mUd6I5qYl0C/Xy0sfixaiy39hdYXH7mXzn0za731z+Qy+50dw
         1p/6B7Ew3YRVs9ENz5nC1R03drEwOlTQB+/kJqCpjB+NpYIu8ayk52KILGazMIo6We6s
         l3VH9yeZq9cW/FGYp4HJYRi0bojOelQX1AFdQ2xRhU8NOYk1HJdvGP8yZZHAQnkxzG4b
         xZGeEr12HnzPJFHffz+82cY352Wgz41EaOWGPtND8ZNrR/TiSI1JUaa2MMxU1VMl7D8D
         KugZFzg8JdkUV/9pAXjRbAouB0bvylHHy4Hzx0aNSEQrTzZ1gm7XDmwTOVMlE5blOO7+
         WthQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717405; x=1799322205;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=hS4KaN0QIlVARsyfDtxFSD1QUKQIbPFknqjnjLzBSlXLo/TD7nM3QwTmK3PtNBqM9I
         efbjP34VPLhAtXoIemR63L8bGxbQSyPsm58eYmhwJNrIRR2gqAqNvrUoOS1L5bt2Y4qG
         wZAKdD8AYz+p8vA8NwwBdjCeQR06ZiMQRIHJhQMexMZnANHN0nQKNP8OkTuDKbV1gogH
         71u56DHy0qZqLvMxXhaOtumeDhzXedif/auuywuIKk046TjfbRbXv1qHM4bOlhoIdPHQ
         uzPZxddQeAwP8OMzPjMBSeUxNxc9X8YpN1JK2WfZrsdc664/TyxDZOpj7xRuFP2lZELA
         uiKQ==
X-Forwarded-Encrypted: i=1; AL+hErG7TqOqXYiTiUG+T6eU8A0lzxFQC1j/+ebkWuyFn9AnpweufRbEnt3PhV5PiMteiqlPUJ5Atj2cXFqIYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE32agwXijpeoSZPYvc4r0z73W8eZpdFqHJ/rUHS1Iv7BS0i2AU
	Ral1ERc+InRzompPBRh28fLtZ8uUi87GzeA4FVxkXcnnrSDP+KEN9415d/yt1pN7bc4=
X-Gm-Gg: AZFdTZcf6wnX07Ohk5iDOa/DW/QA4tcn4QsG4S4QLdQ4+49cQiswbA/BhebaZWmCKMh
	g7mte2BYaqrYqtI6su5Llia2AjnZHmu5juhTmtqlZWvOOFKgso+W5ogoZck6qK/T5iC3akRjv6l
	720KVahV3n5DMBcfHy3dzGffXaxW1ZIQDBaj6Xpz8nr+aYUwpzbxYG/2RH42s2wPsn7CjnOdMU0
	9Ib/039l5B/yWUMuvJwfm/Fp6dtLT49c1EvBpfJgCDIrk0u1zzMaog0QLa8Q0K9+JDP9lqiCKd4
	J3ADJvzM9fyjdYqQ0fDXRNx6g12mUEuju2DyyocE2hHFWjA+wir2f/XLMi5C+UvUs/WetFMBIal
	Dxd+NqxfgJEDyeOn57+/0mK96aARXEJ8hmko9fk0RuMZzaJTtgS63zjnIPD5uwY9QHEnfOYfPZ5
	2/+e+K3KlYRfX13XOTv9B3Ku9oWxtFcJ/wj0k5zwGg7T3QT0MNm+XPRZgRiggjZVvrgdccz6bw4
	UzDs9YzK/pQh+SuSD/uvHn+pVcfW9jrQkjEH0SeRAIqItirhzxZ9h1dnGBM8P37n9iiWyZomtzP
	BlXbzcD51z3EzOIIcbudp0/Zn/iimZeElklUW0kG9DWLsLE2Se4n9CtW1iAp
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr439975125e9.9.1798717404861;
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm932738715e9.5.2026.12.31.03.43.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Message-ID: <038583b6-205c-422d-825f-ec0ab87c718d@linaro.org>
Date: Thu, 31 Dec 2026 11:43:23 +0000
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
Subject: Re: [PATCH 7/9] media: qcom: camss: Add MSM8952 resources
To: muzafferkadir@mainlining.org, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <a1-mAltRnWVtRKze4vitepDv9MYP8mDmNYgj7GiirANMcxPAtq3XNU_SibMhsj0ctOvQdSR-UJGVt7KNXAkoIw==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> This commit describes the hardware layout for the MSM8952
> for the following hardware blocks:
> 
> - 2 x VFE, 3 RDI per VFE
> - 3 x CSID
> - 2 x CSI PHY
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

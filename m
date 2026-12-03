Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289835;
	b=M4KQfqeqfjdHcSFuE39qhWLKgy+2N72NUTOWTZHejamxa9xsI0hmGY9KQeJw17J61bQe
	 ygXEEl3AxvjFb88xYzrwVYCHw4eXIKGc1sz3zL596sYihEempD8k6xhXQRVIxbIvyeufO
	 vbapoCkZbsl/RW2BYq66QRDMQ7n3ZPXGsUHcsUCdPvF+3X1ouxQI/eSRbgA98eoz9r5x6
	 LMUcInYQVMPjKE4A35fHh0MYYrARys0CSDjYrg75JOsolSzLrrgWBVZkLQ4ry8Pa/dr70
	 WnSvYDbbxoZew2X5YIOAF9vAke4nQUy3wyJbvDnfUF1cjdpJ9VY+JjR4XTaVVZ1m3UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
	b=pI0g+H8HpFFkVdCLRCPWiRrFSH5C8wb3wq1MeaqAJOrdsmY005wZVvi3x4rxh9eAboTd
	 zJhqmY+WMD5To4YsCxSS4MrLwpnEWdFQdml7ligNeY0pa/CzQQl4gu75xLX3QWXA5ftG3
	 2xkFXGWE6e3taId+797yo3dem7U3PMpwwaLCo+Opmg4Hj6clIrSbvh3/VHIi5VEhQf9Pu
	 YwJicot10KJRZp5BtAuw2zcSlysiEMTG7VwMC7EI4vNDnz9WyWmQ6Xtc6iIa5wp3PHKvG
	 OqHv0qbuzz95EYaHENeT9V7yOCYOTXBbL5VbRSzemnE6f9IhW1yv+97qwlRipaB8uKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rE2TAerr;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D97606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 09:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D97606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rE2TAerr
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c36b5109e5so176139e87.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 01:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796289833; x=1796894633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
        b=rE2TAerrnCu3Qwiqs5UDSRYRBfgPNo5cJVTLWl9me5ZvSARpBUQUFn1evYi38ogkWQ
         vXCvgYJNFpimCB86PIASN2YHmzgXer0EiBrkTyYky6rfu5owMHyG46C6+pvjbr2pqmME
         Q/W7WIYHS599Q5A6zvpj8nrq8i0pH5xm2RLzFkRDuoHe+t/wdYr6+w/VdKwvay/c5DZK
         yIdIRFj1/2fj9Be+Mjs+GS5bKXbx1kVgcgvjyFqnFRTiSYIcMGjdBDJD9iF3aQ+O78B7
         HYpNFY01xmOGlNxGViTdUtQ/uPoXYfBLWOVq8hW54nLNco+0OYTrmH8KdHuvdoo+xl49
         4tVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289833; x=1796894633;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
        b=mNn/cOnsAoeI0gTS4EarYeze9FTojg7a5gUXTnA25YclpTShjMCWsuPeL4riNnkTeZ
         VkvoXT2Eua0p7U+hYBVcdCH8TiuCpCQUtf8UCVBw0tjd6iN53WO+GuyuWbRC20Lw/1Tp
         pefpD0Z7KHgmo0fdfY8HbGZeJXTnw/3/rH+vtAGa9Lc5fQ2Gxc8dbIISOrZTcno/z+Dn
         pZtpprquNnIsJ5ySJ9C0qnMUihjjB/k86ezoscph5uAMn/3M6DMoLN+hB044uD/H5JXt
         xEsAksUmam8qabDeY0HD6p/m0RrTUtUXiGVoNi3TyNVZkyy0sbbXJKdGXlXQrg5KQMmx
         vpGA==
X-Forwarded-Encrypted: i=1; AL+hErF+GhPf5+/oHt1L6whhU3k1GRegATh51rMmD7R86iib7qksK4FfJiUkEUGRidiTNeXCeYKR7uzvuAmbiw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8aZwBUzSgHynC/QGK+uUcGom5cP6guZYsIqKwjKwh15R+GaFos
	zPuUWsPXR0M1bW0DeNX+ZU+5yewLXpKH1j2xkdUXvWyGBTxUmLIG32ebTNATG1UUiNw=
X-Gm-Gg: AZFdTZdYgoKfLH2DBJsrnngPbmesVUkdfODYW2U9CBhqTxiurv91DHy8jOzEZY9Hrr2
	zAPElq9iysq5Sq5O0gv+RSYf506PwoPqPbZdvQoCJ+Gv6s8k1q1Um9QgGncKdEynfbiE6uHFs9f
	D8lmdPB8ZctY06fkU6ZZAcd6rGPowypS+UuzLHqm8VE2dgExh8oFukUaQJ5D7R8pHAHUYnMgDv1
	O1+6ipCI5wplW1D5V9b5sLrWZ4lJ7WotS7ZXCkwM6+hfsK2LupKV7owRjMXJ0pgUkLmSdYuLGZ5
	EqkyTwfeB4jfiWAA2w7tr28agmx3H+uS0upfWWD3Bmr2EchydaLawswbHfdPrS1foR3rR4w1e8z
	PVhJA9EfKLCO23pyx/FkXzwcCvAY+h7tONzlAlNIEthdIiR6eb8Fg8i89GaRZWxMNoPSdqspRSv
	l7zDE9UJiVDOnH+3xF5kfVMvTrJUrLL8D50TCvGRJbnQbV32+ahBFVb0QnVg5mFL6Wipu3jPPiO
	bSGHALa2LKIepyur0nke4IQQLSq9ucATcmv6cMKmWp0D4kRvcNE88+2VgsqZ3I73DIbgVa556FN
	VVKLgE9Dct0zU4xQ0aktjzwa1PABigb/Bcc/1hcx8U7ik0ltgWGkcjX80wEO5xEmiqGA7THXSFn
	p2ftrgk0AxRpXBhb185MZso29Cm+s
X-Received: by 2002:ac2:51cf:0:b0:5c1:57ce:d4b4 with SMTP id 2adb3069b0e04-5c37afa9cd9mr456462e87.2.1796289832969;
        Thu, 03 Dec 2026 01:23:52 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd079047sm10302679e87.76.2026.12.03.01.23.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:23:52 -0800 (PST)
Message-ID: <a17130c5-4ee8-4b0b-9d21-ac1bb6ee220e@linaro.org>
Date: Thu, 3 Dec 2026 11:23:51 +0200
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
Subject: Re: [PATCH 1/8] dt-bindings: media: Add qcom,sm8150-camss
To: gauravsuman007@gmail.com, Andrew Gigena <mail@andrewgigena.dev>
Cc: Bryan O'Donoghue <bod@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261109-sm8150-camera-v1-0-3d2e7b407516@gmail.com>
 <20261109-sm8150-camera-v1-1-3d2e7b407516@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261109-sm8150-camera-v1-1-3d2e7b407516@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Gaurav.

On 11/10/26 00:38, Gaurav Suman via B4 Relay wrote:
> From: Gaurav Suman <gauravsuman007@gmail.com>
> 
> Add bindings for the camera subsystem on the Qualcomm SM8150
> (Titan 175): four CSIPHYs, two CSIDs and two VFEs, plus two lite
> CSID/VFE pairs. Like the SDM670 binding, only the CAMSS core blocks
> are described.
> 
> SM8150's camera clock controller has no SOC_AHB branch clock; the
> slow AHB clock source is listed instead, as the downstream driver
> does.
> 
> This was written and tested with the help of an AI coding assistant
> (Claude Opus 5.5, Anthropic); I reviewed the change and the results.
> 
> Signed-off-by: Gaurav Suman <gauravsuman007@gmail.com>

Thank you for your time and efforts, apparently this series competes
with the SM8150 CAMSS support done by Andrew:

https://lore.kernel.org/linux-media/20261106-sm8150-v7.4-rc1-camss-v3-0-0103e8a0bbcd@andrewgigena.dev/

In many aspects the latter works seems to be cleaner than this one,
perphaps you would like to combine your efforts to bring the CAMSS up
on the SM8150 platform and boards, participate in patch reviews and
so on.

-- 
Best wishes,
Vladimir

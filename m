Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101679;
	b=PAIGquGmvuSYzxIUn3kx42I9QGGMHBVD40ML64i6jsTK+seabpeoBSbsHvqEJJAh9gTc
	 phRkGiRCl9h+SE6FkTqf8yEfFMRhOZWMTPTu1pnocP6xC8DGWpqM+KTo/ILIfHB0olHEK
	 +Gxs9il7HqUmg89kl3nJYcyEJAR5UluQjWS/efVFWcdwzi/4hdvJObxxov82wR+4s4jM1
	 KbqZaILjL7z4JGelzNiIeHAvkKVB/lAmw0nz3rJi8/BlGj+O9Fio2rmVthzZRLsKC7gaV
	 7hqeRdwFBGuB/e+Z2BfRwFyO0JgJlRje3LOHD1yQrkdpCCHEHq5s63GJnNKCoUa+rEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b4ZOeCmEVgTUbrgX5EOdjNW5MYEPYtv8LoW2Z/SPAz0=;
	b=ev3lG2C9VaADz261DxPxjarvHMF3B1aXI8gO42D2HEJVr3CZuYq9VMMeZXivqG9KaEop
	 hU3rqQeiaIgL3G7dFE6FPuOVY46j+heLTcgpb/GsUJ3HEVfWYbcOAQnw0ESAleqnD01D/
	 oScfOkIdFLsbE+tot84hdBC7QlVU5XNEql2p5rkdUItKaXOQBhuMbFYl4q7wPwoBqGdbt
	 0D+vUAaPJd0HLcleHN1uE+gFOO8epp2YbqlyPqdyHklIwLWH5uL5KdW0A7Rf0foygASzI
	 2s8WnywjO9scxML7WRHZ5IBgd5zhW56Tu+9RiAlGQ4012xBK4MMM3mJt0LcMvGyws1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLBuusWi;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78974606A320
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 08:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78974606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLBuusWi
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso2130821f8f.1
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 00:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101678; x=1798706478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4ZOeCmEVgTUbrgX5EOdjNW5MYEPYtv8LoW2Z/SPAz0=;
        b=oLBuusWiG+ecRPZ+uKvj2VTCJkpnC3UJE0026uRg5f8VHc6Y6bF/1IDYH9j9aG25BK
         1wHbodTnX2tc0WEWkEyuv0e54JDkKMctqQXrysVLfr6PR2c3T82nEjz+I68gqYvG5Kao
         DMY3nGbTyOyriI8DIq5d2ZFWMr451OYlxEH5i5FaGppKCFpqZbYxz6HfiyiTDGX8miBu
         j8Dy0jU4lPh3SMuJ085Y+NHnJBt7llDnT2EQG5OkMsc29OUq227Yxn1L8NAWsDX9mZCf
         Av/+UVYo4dRWSFZw3lObWgLRPqIbletn6P256wPxlj/d6cFO9AhaI36FyzNWJvf0Rscl
         Sh3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101678; x=1798706478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b4ZOeCmEVgTUbrgX5EOdjNW5MYEPYtv8LoW2Z/SPAz0=;
        b=D9QEd009cBAq1YVd0X9OYDJMW9GeXrMkWH7LGfCHQmRtbfxIH2bIkZXvcKZ3pN/mZR
         WFyMuR4UJdKgmWZXetHQ1EDrQm6VYor9+aGrYHagAXK7ueqouj2WPL2ptim19WIKCZbW
         3l5Lm2XSzen/ucyQG9HmH7obCEE+Bccgo1+whHYJEe+wL5gjtlcEl2TGd2YFOT1ODe+y
         0gS/huJxUQE2Y+luLnPSHjU7uC4lEVGTf+HNvWOIzPGl4ugi+O2ukP1XNQRWX9aDb7Q2
         8As+oWXg0QrQLEU5yiOVFVrZuISpGSMAq9G3MZi8JrcYdWi2H8noFDWCpQ/vzxYPLBZx
         zZEw==
X-Forwarded-Encrypted: i=1; AL+hErGx4TvSEJBWWy5RGJAh+r2H+STsd1+Q119tHyiGkC7Nv4I8xkOoS8VXpLH+X30Z8eCsfrtAdw5tc1CMIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEF4xkm9htVtxZQaDH/lqAv2ImPS+4QGtyrJL/ek1woc0KnSynZ
	L0l5Y7Az8K6pJVRyXypk4OoVdVERoU5Yd/TCuO86Y33BaMpVP6tQfIRd
X-Gm-Gg: AZFdTZegrthwrrFs9cD/jpwHpzvH/km5awSi5ge8mxhuFq77JnoncVT1CBIlfT3gRkg
	/RKEgQ4fN3uYebERxzDSk/tB/lg4zYhxfdxcqHtv1GnnRd6jInG2B2Xboc7JindfIoptqOXsydd
	RXPA1BArJru+t2mw3F8xWCAth08qurPCxXPFm8Dy3Ks9Hpfko5jXZvXEfjTDIDnD7CUCrDA0MOT
	GCRSfJ3ogsg2a4NNxXLLsGYTTbwJBCTxmdST4wkSxwSvuHRxIeNOw/Ybn1lNkTppRg8EFcAGrq3
	Un1Yh+RUy7nlaPSJ5ITQOO7m34gELyqA5+WFgQruXPpheFbtMoCicVeM860535YXgT+A7R3A1kZ
	7hPmW/UsYhA1OBzszhrujZS+ESXfdOlue9YAGEGMwafWksehob57r5lbW2jtFCSv/PT/oOZr0ER
	GpWmGj5O2j0FnmAO2uBo1OXKbY+5hqIFIERRLFmx4PVMjO4SWYy7XPCPLOpSlR/nDtmQnNfaMo2
	nODsVlOGAdYFEp05mNmLquXozNimVid/GXgCHV/fGgfmaybLrAK5flB+d3ADNemnmNtdw7fhA9k
	DmQMCmgjVYuLE5sGDheWwG8GZg043Mq+ingqYlhETPGF0Lihp4KKX68JdesohoWmtp5CAQYJYxE
	WBNK5uM6jEZ5z5S+mZKY=
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id 5b1f17b1804b1-4bdcf896c32mr133082125e9.12.1798101677328;
        Thu, 24 Dec 2026 00:41:17 -0800 (PST)
Received: from arthur-elite (248.239.19.93.rev.sfr.net. [93.19.239.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcf88c139sm181640995e9.9.2026.12.24.00.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:41:16 -0800 (PST)
From: =?UTF-8?q?Arthur=20Woimb=C3=A9e?= <arthur.woimbee@gmail.com>
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] media: qcom: camss: Add SM8350 CAMSS support
Date: Thu, 24 Dec 2026 09:40:45 +0100
Message-ID: <20261224084045.1345-1-arthur.woimbee@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261104234533.3044265-4-vz@kernel.org>
References: <20261104234533.3044265-4-vz@kernel.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Nov 05, 2026 at 01:45:32AM +0200, Vladimir Zapolskiy wrote:
> +static const struct camss_subdev_resources csid_res_sm8350[] = {
> +	/* CSID0 */
> +	{
[...]
> +		.csid = {
> +			.hw_ops = &csid_ops_gen2,

When rebasing to linux-next, this table needs .csid.id = 0..4.
camss_init_subdevices() now passes csid_res[i].csid.id instead of the
array index, so without it all five CSIDs silently get id 0.

With that fixed, the series works with a real sensor: a Xiaomi Mi 11i
on next-20261215 captures 3280x2464 RAW10 from an IMX355, 4 lanes on
CSIPHY1, through CSID0 and VFE0 RDI0.  I had also added gcc_hf_axi to
the VFE clocks, so this does not tell whether a sensor needs it.

For the CSIPHY part, this is the SM8350 table I used with
phy-qcom-mipi-csi2, taken from the downstream sequence.  I don't plan
to post it, feel free to reuse it:
https://github.com/awoimbee/haydn-pma/blob/9888d6c9d0e8d53d2d5e36be69d1157c5def9a52/kernel/patches/0014-csi2-phy-sm8350.patch

Arthur

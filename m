Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285568;
	b=4Ey1+/DnXva7/7DsZb/VLMK1uUsdAkm32XYCAaAqovCITRxHByxXc4kyRdCuUslmYPGh
	 H8XfafsVtYqBWx/v5J4FcV15DWm3BjOGrHbRNkbp/p3oWf7Xg69ZIpWka9YX+Jj1/Fpji
	 pAa/RJY44HSe/YMarujJfhDbONDmmtqPGZ66sL3pCaz0/bZ8bd9+DjaqMkcU2PdqEZTd0
	 SD8v4LImQrASFnKD7ZHLdg4GV2VP+hdZVeou6Koy8n2Kvfd8fVtRThnDnOgY8tN96cs9A
	 9L3WzPqJHEjUSYjzVMNC87QNSCKxjqCWX8qUUX7D387s0u26C2ZLQfe6iRqbfkDFnXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
	b=ig6LKVY4t9+RbEqjFi3wWTmK6rKSoevXXAsRBzgPj7w8JQEgmwrfhCJH6rnkhuEGlxh7
	 ppT5lYVNzig30Lkvg0NS7FEVxKcHuEEjqzMCWQ1O4nNLrIFpq0kvOhsngwe6R+LJLsHQ0
	 UcHTtT97yFoHtg2jZcCJwu4dMfgKgNKG+k8xNFaq8xCXoHF6FkAZUJSv/qch4Lu5TBo9t
	 XtkOpEe8SaHA2A6VS+CeMSpGuM/OpK57xu9d7fue+xyL5q3w1u7aDF0oidJAOCPLVIIPM
	 Dg1SrrNbZBuV+wC7dIc37hw79IEumuoEErm8tMF2CSkuxF1tFTiTJg3lRyXC2WEpbEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDjL3TEF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FD5606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 21:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDjL3TEF
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so4112905e87.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 13:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285566; cv=none;
        d=google.com; s=arc-20260327;
        b=fz22mAhIOB47b32hkGAUR9z3Y54N9kuf7kYH8ZBcEGyY2a5Bnnp8T8ocYJCokz/Gm/
         FdSEXY1Rf12rJn0/FPsDt/33ua14RrERt3SCQvlkgsSx6k3XFEwbrCFaGo1CiQU8+MCx
         /YXX29Fr+bO+lMaH3Cf1CEyox5h+cg2K+0JQzAcDo3d7JO2adilcs+s2Qn5IygYNG3MO
         KxZnqKitQJPXKNWoAMY2E26/wNPaPUjNLm+unxHbtkTxF88bTsRoBKw+781UdK9mAP6Y
         HYCELlxWR+MNVnP0IzWSDtniKyiHjMJ9fkNwEV18w0Ypdf1BpvrLllwf2TombWV5zzDD
         Ugjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        fh=gLzeo11sd7wOsLjJTYkSdCuDVicBvhbueSpEtWMArYU=;
        b=kTWVb/nAWKrHv7QeoUuW2DPXr5Ws8ltj8gfvl9t7hzJufR4kMN+/Nd9RK9DiJemipx
         Ebin6lNMAl2ElOiuhsze9EZZU7uXJ8MI5sAbxrsDVKTJVw5RiQ5DAYe60Kd7Dy3BZui5
         LVoZ7yNoTgEOTOZXZ75UyrPf5piYZdStd8bPX9DrgBEjgGQUXGC/9jWYPXY4jxtCMmwO
         M0Qf6iGGIWDIDWahiurjKU60ImUcvurKpRCHb1qlE6t183MJx0h3FQ/Bsgw1MMcwxvHB
         KlKLaj2cQzwvS9GcQTjA82oAyYdnnDpZPrnM/FZLRVW9yJDOVMDvK+aLmSf9GrYTcs7a
         YrPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285566; x=1797890366; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        b=vDjL3TEFChvGBCXm+lPAsmVqnGGL2VGlSz2ugkANPD1Xqx64WfQuljSM6p50byqZhC
         Rt2g4RzSDMtKdYSx8wz3IxfNJupx+gWmAtCKoVsKYqD93O8CfqtHiYm+OceuFEebgYay
         JJeSdvFnGt4SC+yMh+s/t/LA+4w6CGX6ZXo3EZIhk+x/Eh/5nVL5tascnJ3OpAWiiw14
         KQx2rXc1m5gcJ48AxIz+GVvaQA+rJ4+gldB8tUsDuIXoGrp2uYgRPZNBLk5e7MVIkf6+
         Ks8tVh2mckswXI28I3dh8vhMSVwasqMnU3X774PkdFHuO5JeE4STcnuz3e2dG8f7bEi1
         1Ajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285566; x=1797890366;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        b=jktem5SQoFmeiOjIgtFKR+nJjnglZfUho9Du29nk//3ntBjvJksne2mIxRXPVWqW/v
         e7iUGeT53HFYDCkFazD32FULidcZHfDfUg3pE0jJCXTn3zA3CR1TOT6gy7CAnM7L/H9u
         AMYeC6cBB8H0OnM69TtpAgjN2x0ubJhKxW5PF/U0H4Lh4VfuYZMMSY0ZWmj6fmI0eX4r
         BjQ79BzHMhFaCyBtfDeqNGcs6fqEn1SbxqHrxEEBq8xKgvCrBimocd2puUnBGKRPPzLS
         QTGZz/MRufSIs9CrLDa+3LcrU9Xo9smeUERCocgzkY/+ZVYZijWFjXTnCPL/PDo/Awv2
         WCBA==
X-Forwarded-Encrypted: i=1; AL+hErEpGkTx4S6CJJo3Dcu24I5yY4b7un7cipYwCsHU2M7s40EsaTu+T+0PVbpqsQ0POh0jT28auJm8XeAsLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHaJP4IHYiQY1BuzPDkvqk2c9SzbODuVNeVQmeIbIFYMofqNZE+
	RCsBDmzqb/cEVGdbuKax4DNRbLFvfuR6QRnNjgIwh6NI3b7OJM8tBlKNNF8CELf45SvWnzt5A1H
	MoantOn3LCGlzbsmZ/5DEBv1kyOBdlk4=
X-Gm-Gg: AZFdTZdI+1eh2Qsai3my96ELdNMAKiP0WBXCv0gexnFFyhUJyEH1Z1P6klDvkkZ5jPy
	sdGdNKqc+aJzB8/mAtVs26Gow39VaJcDdppyq0Q0tZV+TPm/H7BiweHDYwNxHUpOtxNeD/ASmc3
	MTcCZSUy1HXe3WHZ2HNAqPLDSw1gV6Yc2QJl8DiUxndchdwVsJRQuP7hsjk9u6esuVioyOyA9//
	AUEXV4RJSFLl0CQF9PYmRdOZsux4myXlcml7uX2wQeomnFEVIGD/YG1Ln4InEJAmwDeOA+C5l/W
	hajfGMPr0j00zpAXH6AiEjq0A33XtB6KKsWh8fpI5vxojcM5h4w65loZcIOvGb5cOa9eoZDlTGK
	UXO61r6o14wfGkP0WJVgJhlz0nPGLa9l4zAl7vvmylJRu1W9H1hSetKFgW39y+pDrdV7fDFfTvu
	s9Eek3awYRsCH50IMjWqVJbz1wDIFoGMoSr1pcUoNotfPTA+CU+hxAHm1C+LYcHkgxZmM7tEj4L
	w==
X-Received: by 2002:a05:6512:3a81:b0:5c3:9b44:e4ba with SMTP id
 2adb3069b0e04-5c5189d8cc9mr1813644e87.58.1797285566008; Mon, 14 Dec 2026
 13:59:26 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <H5Aw3PDfGdDJJyZe_iUkxsynBwtLIovXTQrGexk7jlzxstZXtCgEOEfMRotr7jf1Vs9MUDHfKjC3IrTeR0HOYg==@protonmail.internalid>
 <20261207-qcom-iris-sc8180x-v1-1-cea59ec42c95@gmail.com> <153c37e0-3793-4080-a39d-1bf7f7d2360d@kernel.org>
In-Reply-To: <153c37e0-3793-4080-a39d-1bf7f7d2360d@kernel.org>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 22:59:13 +0100
X-Gm-Features: Aa3M54qwr5q1e6q_xciAiIal1UVOcR-uwGBPJaRz6XOmBAXwI0kFldknMtQb3Gs
Message-ID: <CAPcTEm9csfCjEvjJQEc4utyOH9M9k2U3zKE7hfBDihCZ4iQBTA@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: media: qcom,sm8150-iris: document SM8150
 and SC8180X Iris VPU
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan,

Thanks. I'll list myself as maintainer of the binding in v2, and fix
the dma-coherent comparison in the commit message.

I should also have said this up front: v1 hasn't run on hardware yet,
so please treat it as an RFC. Sashiko also found a real bug in the
interrupt clear path. I'll test the series on my SQ2 and fix that
before sending v2.

Thanks,
Robert

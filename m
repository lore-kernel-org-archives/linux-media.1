Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765325;
	b=hb76Cp9e3sXi5lcEaV+U3L6ApzyLKZ60aJAa9t9nIMlfvQSNoeggH/iJIFrlGVO4I9R+
	 hL9zblbrhwL3KlLpbvyNFyc7IXAaLrxVuh+lgSTbaQUDfYhc5L14RFKlx3qH4KML3n0LF
	 mV+0a70USAu4oF0e/JAptwk4XkXLs+mWlWud5eUWRZpviq/RgXwbhwKgExCQEx+QbYJgg
	 eeLq/x9FqficCQqZ0G2BqOT7LwPZ+mGyB0HUF4yt1eH2FI53qBFJlyQFIuA6j90HJBgka
	 6WW4p1w0HUjkEzbEkWnKG5v728WJngr7Cfl+1IfJCfPuCYpHWjJHCb9NBr+b8M0P2tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
	b=H68meyE1JW57LliKrCnPd6BwT0PuyV1s/mKWAhs2e5E2yROQ9ro+OqJmiv6BCEfyNOIG
	 VCT62F6Wgdu5DLPahwBS430FvXQqILTvYXogKAJhHklnnrZUKkVKNbc84qHzXQdi0mdJ2
	 H9IHk33g0h8c1DgaQ4ZNLOcHeQU2ve2Mrlvl+7GBNnGHQ2aSfOJVI6SHrvdw8/lC2eAYn
	 S6UnSjzCF5+pgR2iyMbcGn36TxYmyuFKaBhr9ofl/VA4bsuoDqnvjMwQVns4J2Kmlgqau
	 Bq3CDwb74EgFSuAWAyaV0P7lErMAj0ESCCxp7gEkWdNDgOi1wib2OZlQzeBtowl0KGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tg7BjF0M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC529606A33B
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 21:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC529606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tg7BjF0M
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5273da69b9so16716766b.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 13:28:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765323; cv=none;
        d=google.com; s=arc-20260327;
        b=NnAXexR2uLRsOSUBUss+jlX/qAXv6p9AexUp5QeDk1Bo9Bw4QHlA9CGVMnr65ajemz
         /Jjoux/op3m42a62FfATgbgerDpGIsOnjpw4Snu84fMGBYH5GzL7X/nd9TqPEhq+9L2z
         V9ST40dwcNuJzZQKhl4eMvsqOUs0MqV5JPU0+TGa3mixFWMqqX6PkR/5OavyEdfisvhp
         Y57kK8CNqC13VYNGYrgdYU+YeAG6k87enc7tHjfztnCjVQIDLxXJ7P6GivN2PAPnSofx
         pylpo08BkVDejNBYHJM0iSxCQzI2D2KdA3dv5fvZ6MApSxGPxWyphJoX89B8esCaPuI+
         I/zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        fh=i+KVQBYG0ZwjNS/lbPrjq0Yykjmh6O3bFhbQ6cZSEY8=;
        b=dnfyQ4l4pjTEbDaY83VeThC8BAMRGqTKR9eMRUp2kphhiSOp+b/d4Ga7T26zwjlgJY
         9IW/H51tKJQRcqnvBJ+2J0f3dCbI/cP45aqjl6y0nsfbaWi03cXEDy5PvEA0AbefAjw4
         apt2qxlahfF/d6fpwlp442KXkmkqq9hyEw+coB2VLxGmPU7hGCWO+8VAGQLgnk0FdhLl
         IewJWz+rB3FxfIlZH0XGG33UpCK2LUpgBFX5AWIdBfOJx3MHWsiNcqAsOwzDml9sBpZn
         UAn6E61rtoFOwyruYuoCWSFNf7lM12+ij7l181ulSv49WUqb6NxuKP4syQswTHUjm5aB
         mY5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796765323; x=1797370123; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        b=Tg7BjF0MpkiE5gHkYBt9dpBAEhyLJ5KnrYN5ir72chQhjPaftgtVnDquGeiEkJqqCs
         0Gn9BnL5QXRzNedsQjXB00O29Ms6Elu/muMB3cBQmK8bT/9FWStn/AwA2s+mDIEcKrEI
         ANa4zPmnY4dND6Ub5jn+51OXCijT9IYjbrtqW11QahVdUrUU3JRKW5Jr9zvZ0v88kZHM
         2S+tVJU9G7ft1kUeLtg944DoNFS7DsLUyz7KJRPRyjDn9+4u2quh6BdeO7JGKf/N/mwY
         F9gYHXarEINHhbPMSPsMe2gZRter1XfHAkWjxL2MzWEikhUqmJwJ5QsAJvY98U+xV0pM
         tefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765323; x=1797370123;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        b=fq3ovR+wtBJ7Dm2tD1aroDstm2fOrlHL+kif/D24rZ8UTa+LaltJb/VeqgHoTMuF16
         tO107Q6iQ8mn3O7Optnv+VAkxWOOOfFqVsonQq2AhiYKhljt224IBS08iAhb7Ar7Vs2c
         +diCoocaGdxIILDDzXRTt5YON23saxXmqovUKEVLGonNh4Vcnq+5VnNLXJhOt7g27vyF
         hG/imFFFuHilxaPl00kDRk5k5tem//UhCODQlhrd/OYBEfdLFT/Pw5lMU4pKs/R0UyiA
         GB4BJUKzpYw37v71QUTWXpE3esHwcrbp2mfzYBEfs9UW+rMBSlRP7DHw8W0zdBC91hqO
         LWeA==
X-Forwarded-Encrypted: i=1; AL+hErFlB7G1VMlge3mlzq0P3lCD438gzl9VLPDZ57D4ljIbf3HGkG2+gi0qTjAwJtBgCEMXT/NGzS5Nm3tRRg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8i7+W8CX3SMzil4UQqeyQewy1i6X4oTJygZskJx1dV8BaA7U9E
	pLdUCByopXwuXnKAUW/JVVZbxZ1IdgvzIe1eVYSsakNvGIB2nUHY9ijIV4/sqfoqmOfNImDQt0D
	4qvddNYiF9MP1rjGrWWGS9HX/axHyUQk=
X-Gm-Gg: AZFdTZeX0EkkdILVow7CC62bSrHQaavIjMslmD6YMl0TNMCDtxuq6Xdx7dXcYibn5Iu
	fF0Hq7soSEK8/a7pt4iW9cRr9BxOzNktXr5bx5OOyQFGnnTzK3uGlQkNbg5JyKR5mhIq7+tQPRc
	U5aw/ZE2fzYZtgOAcS37r89WwFeZ0Oj3UTbWFOQhaPdU5B7TJrge8hRhyrqAdpDNc+aQN4L1wdy
	uGHqF1aq7mStVacOeuw/1nGTNHfZ+Y5Nil0C7SGaWosEAgyXr1t98H28VeaccBPem+aw1Yqt0C5
	BNJmifvGQZb0q3tmrteWzA1PvO7/Q1lPOobNvCujn800V7wO0ZYwRr+ebREGaX9MJwUvB4GXl5W
	rZGHRXi7Sd2Sj9IlA6SdbZFQ9DH/+VXoGBA0aCNproE3fw8IwWcu167ps8g==
X-Received: by 2002:a17:906:d54f:b0:c53:c75d:762f with SMTP id
 a640c23a62f3a-c55966f0823mr49311966b.43.1796765322958; Tue, 08 Dec 2026
 13:28:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 13:28:40 -0800
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
In-Reply-To: <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
References: <20261017040529.3832120-1-anusha.nandi@oss.qualcomm.com>
 <20261017104853.148839-1-geocausa@gmail.com> <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:28:40 -0800
X-Gm-Features: Aa3M54oHd67J5rvSW47qCYoS9wZDgceqTi6id0eLmWC4alCjjNQd9mWBK9MghnM
Message-ID: <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: configure C-PHY in the new csiphy_stream_on()
To: anusha.nandi@oss.qualcomm.com
Cc: david@ixit.cz, andersson@kernel.org, konradybcio@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, bod@kernel.org, 
	vladimir.zapolskiy@linaro.org, loic.poulain@oss.qualcomm.com, 
	mchehab@kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, gjorgji.rosikopulos@oss.qualcomm.com, 
	jigarkumar.zala@oss.qualcomm.com, hariram.purushothaman@oss.qualcomm.com, 
	akapatra@quicinc.com, bryan.odonoghue@linaro.org, linux-media@vger.kernel.org, 
	krzysztof.kozlowski@oss.qualcomm.com, daniel@quora.org, 
	konrad.dybcio@oss.qualcomm.com, alex.vinarskis@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Anusha,

Thanks for taking a look at the C-PHY fixes in October. Is there a
current revision of the series you'd like me to test on the Snapdragon
Surface Pro 11 (X1E80100)?

In my earlier tests the front IMX681 captured 3844x2640 RAW10 once
CSID-680 selected C-PHY, and the rear OV13858 still captured over
D-PHY. I also verified that the 1.2 GHz V4L2 link frequency corresponds
to 2.4 Gsym/s on this sensor. The Windows sensor configuration and
live register trace agreed on that rate, and capture worked with
those values on Linux.

If you point me at the revision and its base, I can retest the front
camera and check that rear capture still works.

Thanks,
George

On Thu, 22 Oct 2026 17:52:53 -0700, Anusha Arun Nandi
<anusha.nandi@oss.qualcomm.com> wrote:
> Hi George,
>
> Thank you for bringing this up. This will be rectified in the next series.
> Overlooked this.
>
> Regards,
> Anusha
>
> On 10/17/2026 3:48 AM, George Neacsu wrote:
> > Hi Anusha,
> >
> > One units issue showed up while testing this on X1E80100.
> >
> > camss_get_link_freq(..., cphy=true) returns the V4L2 C-PHY link
> > frequency. The media documentation defines link frequency as the bus
> > frequency, explicitly not the symbol rate; its C-PHY pixel-rate formula
> > also has the factor of two that makes the C-PHY symbol rate twice the
> > V4L2 link frequency.
> >
> > For the SP11 IMX681, the exact Windows/QTI sensor mode programs PLL2
> > for a 2.400 Gsym/s C-PHY rate (19.2 MHz * 375 / 3). The same 68-write
> > mode programming was also observed live under KD on this machine.
> > camss_get_link_freq() returns the corresponding 1.200 GHz V4L2 link
> > frequency.
> >
> > phy_mipi_cphy_get_default_config_for_hsclk() takes the high-speed symbol
> > rate, so passing link_freq directly here fills hs_clk_rate with
> > 1.2 Gsym/s rather than 2.4 Gsym/s. I think this wants:
> >
> >     phy_mipi_cphy_get_default_config_for_hsclk((u64)link_freq * 2,
> >                                                 num_lanes, cphy_cfg);
> >
> > I instrumented that path on X1E and get link=1200000000 Hz and
> > symbol=2400000000 sym/s. Capture succeeds with those values.
> >
> > The qcom provider then needs to keep those units distinct too; I have a
> > separate comment on that patch.
> >
> > Thanks,
> > George

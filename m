Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796185600;
	b=3gh/zvrSwKuGEO6oD7Mml5WqiGjZTxA1BIu7REPswj0ep3f4kYsFLoGa7g4i6Mvzjd0c
	 oSMyNKTUExWGAkspAN/qExuu1Yf/NvPwzcjoXEreDRMTahJdTdDRY5faMPqpELfXsrMrS
	 zpsxbehwQe78CY7tsH84XrmKym5L474Np2E7j6NgoWu67lvQ3TP9haggSsqMwbQTm0fTB
	 Ycn4tRslukjmNWaoiZVkKSSqNuWiOGs1oTpiy5O+hNN1aZ1zxl/Bsp3ZFH++sUzzQhRZj
	 OJWu3kKJeg0WhSatw0fNYfCI9ZbQQdL+olfAUDiz/1yMfzXmcbFfspHrNL9QVSDG3kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=6+O4ISaBbakYIuSOkATipKjDVeT36LpAr32QnjpGrMg=;
	b=wdQf96s8FUJoh3ejYZDPtACuo6HPTrXxUj7xCXh/gtw9j+nI7CnvCsQVs7v0Ysc1Mdnr
	 OonUgRx2KVWqhmmH+YMs4q4h+PxX1nzuycarZYfCCpCom69PDqVX8q5zUfa/6Q5PtTm0L
	 8rGrOjUXQReK4kkIVB1qIFR9/RcYEltQpsCFIoGRuE/DrY3mxGK0IBTXftji08ehEI0en
	 Ea4ZfmsdwFco26nMipq9EIRP1m4wEs3Hj5TfAPZNAw/fOiukriL2n1umvv8K8Uge+JFk7
	 IN02covxqW4PGN7bb6vHQvWN5gnI8d/vknWS/yp65Nk/05nXa1SqACAtp8dL+v9kM0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFKlijjo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F788606A322
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 04:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F788606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFKlijjo
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9495c633eb5so706545385a.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 20:26:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796185599; cv=none;
        d=google.com; s=arc-20260327;
        b=KJUZVJGYDj4sId+8/nb/sdppsRsb1oYC+9b8ukOOoIZPtYwJ4hHNoUg/vbqKG5JLqN
         fZjXEye+oONao4DdcG4cP8Cc829BSEch3qGmo8Bxf0hZNfT6gQWv8Pa9a8VB4onNsqxH
         kko8jeKiJtvBCVXtFX5AVxJc98z5Oyfw+FRDjKNE61hSmjKU1v1Pqbx6FyS02Tpzixkd
         X7QMTsn8dtJKlKHc+R4mLjuhCpnPx5ruey+FJeFdTUCVg7yOsnszFZallL3UYt1PRosA
         QWe0bYfa6sgSjl2PzzaMAldmYtIAQU0lQ9uvjD3fT/3dum+1LiizQGbgT7g6pSoKHJNd
         jGmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6+O4ISaBbakYIuSOkATipKjDVeT36LpAr32QnjpGrMg=;
        fh=WNnpakOhH4VMFPJwd/Hql7lPK28ookjacYLBsT0kZkw=;
        b=CBHDXEkX1cazHut5IFjjZOMGwTpY/cziDREf7f0Lv9deWakT2rkP33oauWem9QRA1n
         6V8XLIOLmcnrCQOk6Lc7Xgac5H88lB7ZxSfcWsrmMm5HSmKQm+Fq8u0NBmBlHVOQYEmW
         1yyD55zyszmHoAQtZJTfkrkKhu81sDEPflOFrhLsqxbWxXADtwrn+klvTd6LysoY2ZRi
         t79xHYBdU6lcc2bWiZWCRT2rmpZQ5whjZRt1ubNoRV4iW5hqsHve4+r9IEViLEp9bfjd
         RkWah25gYwmf0Zj28hR1wc/GyagmFwHAec6jhM3inaj5/oSm6OaJSMQXuQIqDnsUK1lI
         SlQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796185599; x=1796790399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6+O4ISaBbakYIuSOkATipKjDVeT36LpAr32QnjpGrMg=;
        b=TFKlijjogCg7x5uurKU0Lf/1PEVDEUDFagAeN4OV45pAO+qbX6DsUQeR4HuTqu0oKP
         kaK/kZZx5cOG0fXlEl2fTIDqNuOQz+8jir3CVeqsf21DRSlVzo4AB8H68R5aqm2Y1Rd2
         12lAfw+rbw86Bu9zW+uer4WGP2pAmFmnDRmHEsZtVTkm+E75VHPgIwMhmFjfxbpXA+pU
         Zr21VMZTFLmhj5C7sLX6S230k2+qJSbAAcm9Bp6Pqk/ANMYIn6UjNwxxcr/0QR8YDu0s
         fSDMOAZfkhMO2FcC/k5nbaOGCpW0Ot04fdpM7DODJBr9tjiI+hEFAfa8tSJnD6HNV6hd
         dumg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185599; x=1796790399;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6+O4ISaBbakYIuSOkATipKjDVeT36LpAr32QnjpGrMg=;
        b=mNUbBAMQJO7MYeYhVmnNPfqO0TKypbHWaj4x5N2Ze6SwVh+JTxrogPOhulGGWtjoYK
         JQ/j3x3GUYONTWWD6F2Lxy2QqLnOu1THFJBkR8Mpv3u8MtzeG7ej2iGLr//8+AmT870I
         YU4h0i2NpcDGfNn3USi/7eCs9CiT+l9stKKGNGNgxqcLf+wd0SkQcipK6TdUlEG3RRMH
         cRMtOg0/hUMDsFHHf1Vu8my5vHE2ECpWllHu2tWr3Cf9wUzi4NgBCGvH9LKDi1w5K6C8
         IA0C/z3m/5Q0qo+d8QruFLAwjuA4wM5IIA1d81mQaCKtDX1J36s1IXYjwlvpYd5xiKBo
         hAEw==
X-Gm-Message-State: APuU4Z9eZpqXwB7uZ4WWlRFdzApv5xNr6e2roaNNnjcLlO1FcM6gpHO/
	GvTg9OTnPseRLIoyDh5Ic+yo58J+TpoON/2wXc6vWRH3cYBHpPzh1XEmF2odU0U5bHeBJORgsb6
	XA6OQHu4ZYjV6NfnAb5C9yIZF5/gOjdY=
X-Gm-Gg: AZFdTZeLQeTSo574qIB8wwMRwljma6HtBRTjNGuCNvrDSiOiszzPAgVkloznEybM5yF
	DljwnwPdA19lbqQsOYbyswJh/v2J/jJOhgtsfcnC19XaVFkZV0zErC2SYQBpr0G/YvOocUtk3L9
	LT4ZSE3Xv4TVsMYZAUGBUE0y67YfCETF8ZHXTuHc7wChbkZxHbXdOXcOfUUeqL7gs+TXX19HrxJ
	QK9LLteF/+IFz1oW8/fZaL2e5BqhRW4wDaOjEF/N5PYCqkSySXjqQXBxJHSrIJSwQIyJ9w8VWW0
	ZrQyksp0+4ICKhlObsyrhg6F8RTuKpafOFqbY3L53ZXP1VATBdea9S2G0i0O2wLkKTse+OxdAad
	/IuthGVxr6JA7KUhZx4zRFgIeI/K8hj/KBjUG0fJa1uxjATNQuB5zWhJ1jg==
X-Received: by 2002:a05:620a:1725:b0:93e:48fc:aa88 with SMTP id
 af79cd13be357-949bab1293bmr7449080885a.44.1796185599250; Tue, 01 Dec 2026
 20:26:39 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com>
 <CADA=zOMiL_b=Um75022qghGtfhgY_Y0zm8irDk3cogH0JWZbyA@mail.gmail.com> <20261202023454.2807804-1-huynhtuankiet33@gmail.com>
In-Reply-To: <20261202023454.2807804-1-huynhtuankiet33@gmail.com>
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Wed, 2 Dec 2026 11:26:27 +0700
X-Gm-Features: Aa3M54onG0-gs5St75T5hV34Xkcazcq9DgGpwqd2eXygxy9zKV1_EcPpOnSglLg
Message-ID: <CADA=zON6f4zHNg78=tUqy_MtNpgUu=2QFhVhaGYHhYAk4zPumQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] media: i2c: Add Samsung S5K5E8 camera sensor driver
To: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	sakari.ailus@linux.intel.com, mchehab@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, chernyav.a@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tuan,

Thank you for your understanding and for offering to
support the development and testing.

I appreciate your decision to let my series serve as
the upstream base. I=E2=80=99m happy to continue coordinating
with you on the remaining improvements.

At the moment, I=E2=80=99m still validating the driver on
tissot to ensure that it works reliably and remains
stable. I haven=E2=80=99t settled on a timeline for the next
revision yet, especially with the upcoming Linux 7.4
release.

I would prefer to take the time needed to ensure the
driver is properly tested rather than rush the next
submission.

Your offer to test on mido and contribute follow-up
improvements would be very helpful. I=E2=80=99ll keep you
updated as the validation progresses.

Thanks again for your willingness to collaborate.

Best regards,
Hikmah Gumelar

Pada Rab, 2 Des 2026 pukul 09.35 Tuan Kiet Huynh
<huynhtuankiet33@gmail.com> menulis:
>
> Hi Hikmah,
>
> Thanks for the reply and for being open to collaborating on the S5K5E8
> driver.
>
> To avoid duplicating maintainer review across two competing submissions,
> we will step aside and let your series lead as the upstream base for
> samsung,s5k5e8, and we will not send a competing v5. Please feel free
> to mark our [PATCH v4 0/2] series as Superseded / Withdrawn on
> Patchwork.
>
> Once your base series lands (or during your next revision if helpful),
> I would be glad to help test on mido and send follow-up patches on top
> for any remaining items such as the 1304x980 @ 60 fps binned mode, PN9 /
> solid-colour test-pattern controls, or runtime PM / control-range
> corner cases.
>
> Good luck with your v7.4.0-rc1 validation on tissot!
>
> Best regards,
> Tuan Kiet Huynh



--=20
Best regards,
Hikmah Gumelar

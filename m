Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796552533;
	b=FiHJ9DXenLd73W71aaL7rnsm9u37Sllnk7Iuf7AVp2LgUQmPf4MGiZJ8Zjtlv7jMgS/9
	 OauBH0z8tc9zOP/bS0WGbT2FejvwHVS/oEE9alVBk3xpzMJjoPhQC926+kJPPUX4nzjFr
	 fR2F41c039Ww0o4NbVrnbQltaKPxmHqSDsfPv0zbRDJoRA73UQNpHsN8/ZcIRYtiMaWeS
	 RD21Wbv3e161qT/5jllQIBcmBf97aVH1JNPN9XTd2z8dyRIFZMdlZ0SEkMvoPynV/gpBL
	 es5n1JTGZCLb8NSs27CJvactxUYTPBDsyGGRY8CZQaVYagtnd5dxL6LKc1kBjxrPBHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
	b=ErZWftDh1yyYUu7SxpOsdo78gO5UwmpbuVEFEmM3mxBEf+nTogF6BIoFWHqyhK0fbgNy
	 uvsLpwGUNa8fdWV3Do5V+DhduAmT5uxN8YaIIERobkAIxzJmFalUB39P+7bgz/DDFSTEA
	 smVGoP8EDccFAqK/WYalBNtm+oEd3W8PVBgxY48codc+c7A7X0G77DNtTLD8cUU0Wn9PH
	 GWJr1XSmetVw1uM8WAqBo/8pljDE/iLFjcpMw9U2pEDRe2DKpqtc3ZZLTZ69flWrh2D1P
	 mA7i8BhKKejjIbr9OE3QjHavwt0BNWWTEaQZirTKFlU0E8s2weL/1JHTwwJ5xLlSiAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=fatecpompeia.edu.br;
	spf=none smtp.mailfrom=fatecpompeia.edu.br;
	dkim=pass header.d=fatecpompeia-edu-br.20260707.gappssmtp.com header.i=@fatecpompeia-edu-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JsQWDHJo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62061606A321
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 10:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62061606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fatecpompeia.edu.br
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=fatecpompeia.edu.br
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fatecpompeia-edu-br.20260707.gappssmtp.com header.i=@fatecpompeia-edu-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JsQWDHJo
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67da62357acso2583816d50.0
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 02:22:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796552531; cv=none;
        d=google.com; s=arc-20260327;
        b=aVuX6Ix32U1cUyc6tTwrZfloTcwOH1lCeWihc1dCJEfuyhphDl/FkLTParpZJnCLb2
         syXjmWC0jP+AbD4dmG8c50to1g420F+idOb/7qv/ynrC1F9SlhhehLyI6heHLI2vr4P1
         hiPXE0SyfpSemGo5UvV/09PVpmuxDbMT/9SEfQMr3BHrb7tozQy+qeo51zhY73wUw7NF
         Lb0Mwe2/jCvnqa02ds9f5gTSH1K4RhlUWhcTC0isIykdsjUKHj0o7p8pEZAZgQ2XDU1p
         3xy/CeI19l4dnE+6GLA16K4jiB5DAwSyqKYzbcy3ipKT3ZBWATXDHyY2Ig+MFB3B3QEA
         c1Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
        fh=Pc5yDsL0KLyuxPSaF6wg4aMIqDnsu5YkF0w+xHRKRyo=;
        b=Hnekttq+eA9PKMUfxEnJioCK7Qy4xMogS0u20tyvCj2zmTA1gfBbtnfcxT9PrFsSvy
         tzYA2TtWzijXn0FOgNumZobBjZhCZO5EvhbSiXxpyo1oODUMbTMjUtsY2NZd41pBLsRH
         vYbe22OQIhz5I5IxZdpUwMkIime2X2PzSZy3oM7ZnXQthpe2xMr9jt+7vo5PvqphWOed
         nH0eAEYM1vpfmYsItPfqlP+I2QkuTuZHLCF/djWZe/nKqdR4mrA4D1uX2Kry44H0qIJV
         57GKyBXOxNzRMI1xsEUf3I6LXLX4j7vyn70vyMeRawORNcjeQYwP0ngvO/jsW4zvSKli
         bXVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fatecpompeia-edu-br.20260707.gappssmtp.com; s=20260707; t=1796552531; x=1797157331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
        b=JsQWDHJohnS7ucCk7GVyrEKoxO5uHM0srebUxS4k2cySpvOWWs6aMfAxbsrJz9WAaC
         Vxt+xzBZKkh1E9xoZruGpn0C5Xzo+W52Vki2SVmQmSVSavPsmLUpCOe82OxZgSZBSOzj
         vF3yLa/tZ/ygROc7m5kNXTS7Q+ZJX4n0eqEDJDV80BRW4xbpTGZkUaP7lHSFskGhKMtX
         GO0Dt0CeBEYQaCJ8WBxjhcpx4mnNFBQfuaMyX7adLhhLNVfV82MsxolBPe8gXFmsIIKO
         hx9FJLu4x+Zs2cpQ0ZReX33L+TIA4nCsj2s4N5CWQF+n9fEw97VHxfmOTvuKLzxGeI8E
         pNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552531; x=1797157331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
        b=0254GYq85XovUbPxUg6dfkmA5fXXYRGJTSrZXcPoPvs4l/UnGV6/ipw0mfS39DfcJt
         dbDFyWzEAlym23ohrelH9yozCRt1OYYJthTuhKDtl42OILrh0cacifw1Arwb0NmU/15q
         260Mv1+sSWQN+I/xYuy4QT+Qi+6ghwzdlX4M0vKet8AsrR9i6HSGMsmDCZkhU5Gwa45U
         dYDRBQolOVyAEHt6kkzG+OfUN/ERWjbZzRvuCaIM8xw/TzgYRPZrt26bamyvUdtprxys
         EJUHqUCP3lsKgjK6K0nhyG/YAvruZsFPPRN9sRpWJBM8NpG1FSh9Sqdx1I81ygKTyZCm
         Mt/Q==
X-Forwarded-Encrypted: i=1; AL+hErFAi7YfcoSlWJPjY9hqB/mtZiTLrgk/Sx2HLI+IrFiULTPo0y6VEG6y9PlPF7Wf3G5k0dk9x7BqmqvYpg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9M76slktF/lkOCKhCNfJMZZivB8Qdfgqa/UWALHaBdn5EjZSC
	nxR0Bs3fsVd7iuOsqPFdcVDIgImXgRGPIL91nVDjgY70gRbyk5ejkmZkcTRzEsq1PhozO2drqLV
	JfkdwgrY2vYnNXTZsqtiKOxrJ0jfIR1aZ7BRHycRwkw==
X-Gm-Gg: AZFdTZfjECCu+VhKKp6mhdE31Fam+CAhdyg6n0EiH4teQOL0YDdeTJZ+VKsYrOJcXk2
	BVGMbCYAAxE0KP8CLryyypd7RB3RgdmygowbsLFEzxuXTHtSM/zlroR9zMp254EAVfXWyCIP522
	F7osFdyo0UESOF6BGz9IeNKAsVuRDiux7shL6e0FENQZvtiJAN6ckwVURBEZUswRky+l/e3Qsf6
	M/epPBAoO+9j94h4auPSZdO4uP5AqRlyJGMEleyh5zDoWlb390W1PwtP4fWfjIGL93oevP/6CIB
	oTBpFmgZiO6tM9VAU3bxk326l99VhR/pj5dVO5ceF72WQFEL+eFxPyLVQqN5tRRcwgT75K+Sua9
	6kQOTPK8hxEGLZUEGOGNy6rPV+cRaIOywBNnon1ao7xg61yWvmNhlT5Rab/1Y4eM9rPa+gm7ujx
	/2geExrDHwsX3snyBU/u9fgsjUdSzjsHAkAFtlWjbzPq5vgboipStKdJmDjKJXInhJQzng
X-Received: by 2002:a05:690e:450c:20b0:67d:99fc:2e40 with SMTP id
 956f58d0204a3-67f724ca633mr2256105d50.88.1796552531411; Sun, 06 Dec 2026
 02:22:11 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111135338.27008-1-allan@fatecpompeia.edu.br>
In-Reply-To: <20261111135338.27008-1-allan@fatecpompeia.edu.br>
From: Allan Siriani <allan@fatecpompeia.edu.br>
Date: Sun, 6 Dec 2026 07:21:59 -0300
X-Gm-Features: Aa3M54qvxtTF7_nevR_-FMsGxNkQnLKyRO2eCs4HVbF5sCCADB59XAR_pCsRiOY
Message-ID: <CANOaQO_Z6FKWa6kw_G4ELQZM134CD8nYz5UP45znZHajScLFDQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/4] media: qcom: camss: contiguous buffers, RDI and
 CSID1 streaming fixes
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Todor Tomov <todor.too@gmail.com>, 
	Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bryan,

Thanks for taking 1/4 and 2/4. Any plans for 3/4 and 4/4?

Allan


Em qua., 11 de nov. de 2026 =C3=A0s 10:53, Allan Siriani
<allan@fatecpompeia.edu.br> escreveu:
>
> Fixes found while bringing up the CAMSS on MSM8226 (Moto G 2013). The
> SoC has an IOMMU in front of the CAMSS, but it is not described in the
> upstream DT, so the CAMSS runs without one there today.
>
> 1. Loic's patch: use vb2_dma_contig, the write masters take a single
>    address per plane.
> 2. Program the VFE 4.1 write master buffer size in frame based (RDI)
>    mode.
> 3. Do not abort stop_streaming on -ENOIOCTLCMD from a subdev without
>    .s_stream().
> 4. Do not fail CSID power up when there is no VFE with the same index
>    (CSID1 on MSM8916/MSM8226).
>
> Build tested (W=3D1, LLVM, ARM) on next-20261105, each patch on its own.
> Runtime tested on MSM8226 with the same patches on a 6.16 based kernel.
> Known issue: on the MT9M114 the first frame after STREAMON can still run
> 128 bytes past sizeimage; later frames are exact.
>
> Changes in v3:
> - Patch 2: added Fixes: tag, removed the comments, no clamp on the
>   height (Bryan).
> - Patch 3: removed the comment (Bryan), added Loic's Reviewed-by.
>
> Changes in v2:
> - Patch 1 replaced by Loic's "media: qcom: camss: Use contiguous DMA
>   buffers", with his Signed-off-by fixed and Bryan's Reviewed-by.
> - Reworded the IOMMU statements (Konrad).
> - Patch 3: added Fixes: tag and Bryan's Reviewed-by.
>
> v2: https://lore.kernel.org/all/20261109112611.94010-1-allan@fatecpompeia=
.edu.br/
> v1: https://lore.kernel.org/all/20261104202313.72494-1-allan@fatecpompeia=
.edu.br/
>
> Allan Siriani (3):
>   media: qcom: camss: vfe-4-1: program the RDI write master buffer size
>   media: qcom: camss: always stop the pipeline in stop_streaming
>   media: qcom: camss: do not fail CSID power up without a matching VFE
>
> Loic Poulain (1):
>   media: qcom: camss: Use contiguous DMA buffers
>
>  drivers/media/platform/qcom/camss/Kconfig     |  2 +-
>  .../media/platform/qcom/camss/camss-vfe-4-1.c | 23 +++++++++++++++----
>  .../media/platform/qcom/camss/camss-vfe-4-7.c |  3 ++-
>  .../media/platform/qcom/camss/camss-vfe-4-8.c |  3 ++-
>  .../platform/qcom/camss/camss-vfe-gen1.c      |  5 ++--
>  .../platform/qcom/camss/camss-vfe-gen1.h      |  3 ++-
>  .../media/platform/qcom/camss/camss-video.c   | 22 ++++++------------
>  drivers/media/platform/qcom/camss/camss.c     | 17 +++++++-------
>  8 files changed, 45 insertions(+), 33 deletions(-)
>
>
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> --
> 2.43.0
>

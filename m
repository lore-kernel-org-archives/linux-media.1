Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354667;
	b=35Uhgw7Bfh1ENIEn59M/H8S7XPNkK6gXVOnVVzSI/kZ+Me2pF9qhwdm+WKI0liFwZAHG
	 VLUU4SSRHELK9h2F2Vka86tLJ34I9qqNp/PStt0dBoZQtZXPYSG2xgPnQSqfS5Fs0Kvd4
	 ty8R0FQ9boqu/l+u0NaH9/H4MDDXYwO7cB3ISNp8DQS20sV7RakTjjLcXiT96plhYtSCp
	 fdSsc4jCBMvQT7LiHX+b2SJLmY5cCMNkhkTNj43cJEt3t70jTOuVPP1oYONdK5keZABvf
	 vmRlersF+ZACh/NjkFTol0tHxPbK7ZmnCvlyZBht2QUD6PVmkUEzNNcMPuwc06J0ZOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/tM1R/4NxWHtx5Fm73+sAj28yRc3+V/G7tNM48yJ4hk=;
	b=qtCtcZb2JTvTN91yOagqEMuChuWluMKZeayVPdgwPsmP+r7f1GrV5mvSMaqsaThSXWIh
	 XBxvcNsKtbYUP/mm4fOTsE6w7WEr64An56RW0Ua0Rq+5+xJ/7pW6Il6USY7Hcg2Jap6Rr
	 0SWnAoiStJYXgdherK8HQSMS6FT6f8A2N+vsTu4JSIgndRY6Zwp5MMYUtYoXXZJgoBAEi
	 E5n3N6qtY/x5u9YxnmTsLXEWyPbjEvPxzqvqyoTbte4njJ9Yj6xMSdvJIUI73/Lf8x4qu
	 A505u3CCvzwEV/YxckC/qAVz51NhqKJ8NqAzymKilNPO4w1iJF9VNd72DW2YEgPpcog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foJRIFQT;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2595F606A32E
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 17:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2595F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foJRIFQT
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2248562eec.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 09:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354666; x=1797959466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tM1R/4NxWHtx5Fm73+sAj28yRc3+V/G7tNM48yJ4hk=;
        b=foJRIFQTfV+tYOEXNa+wytO1BfjR8BsQSS9LwSenAdZD4yLZq11GWw2t+zbJvnwOqc
         m7/IrLLUDlfk0y4hnQ+abnFrmO/b7W3VBKvccSmJnTj7Ze/haVMB/v2jyotEEgZDbYtJ
         hGajDeNnHF1cHa4nOA3mGbBp1nWkENP2Zb5JLWW8scRclNyH3l7wc8oFxjPkgmGVuJj7
         mNlsxnEEeENeFjHk115gLMdX9SbeBx7VtDuqUNZo66IQwU5N3LJVnmUTSMm8OTduXVfr
         srqTfAXJe/unKiyLYzAIlZFPEGIZ31SS9mUJisyQ5bC7i391ZyFIKMC9Y1lh8RLZJYuO
         zrIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354666; x=1797959466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/tM1R/4NxWHtx5Fm73+sAj28yRc3+V/G7tNM48yJ4hk=;
        b=B+Ze75Wuu+YFj7gaMHNVJH60DEd7E7RU/QC/RSdZas465Bfg/JkmUd9Di5nBUKdutF
         7UHjo02GJB5pwrBoqHgqq5xl0cGyNR3e3/uxVhtPfSWen4qCdXXGhKJCXWNoSyhxjOBC
         Kp2G1ZMk2zZmNv26/Cba4707JWLLiLTtsTIE5qkD8jHJjFmpUyO5Yd9+3os+kgC1c4Km
         KM1wBstHkti9dYvo4UPjz+EjkcOzA+IlMooSzWc01ez0LXhdnbVCZzWSK5yisd4XzWSz
         1ROmUwW3/4B0yWCOGGbEffboHhgYndb46I5fPEME/BsR1TZO1AdEH4hcIlONsZyKi8AU
         3aTQ==
X-Forwarded-Encrypted: i=1; AL+hErEDQzRzicUgQ4EouHX60C6s9vIjTAS+AHmVcZmZJirTOMPWaDfWia4Za1ZIGrXMsx3L2/cLIGCHJuo6ag==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfLyHcaZgHhlHtIa3ynsAO5UjivBJ9kLDTvw/nEZSfFUcYulzZ
	ilFEwo9qty4ixDDON+NemQBz2iosCBRP5xi3E9uUxpxbpJAxmyNnTr9w
X-Gm-Gg: AZFdTZe0MKV2l4OeryzGQr0iQYMoGsfLL29c4YdW3DeF+mKYVB9DD/44xKpN2zMOzBB
	pJqLqK0fA3BWNmuYRzFkIKdVpt7fLFDf67juo1mfTMWD1/XtVMPXGUqtdTq+pMqMwrdsXAVbPiV
	I1E8+vfeLsvgbRUYvclGQtBMOXRL8SbQd5qkWz+zbJEiYBjSyJQ6ET7ksJnLdVQOl28mEiXxGcB
	546PIaITMMyW3E9UwQFLn18K0e90M8G0HwoZcYAkFoFiZm7itnkKszZtWZdAao49YPU1TcbAf90
	iFmks55IjstDGj7ahFB7OgU/2WoHf4nQX2ptJ8k9MpEmpccmknVymiHdT+vBtkcJwjrqjn0w9eO
	Rj7ISeYGpgxObff8aLE8nwUi4fTeScGusjZEhQkui8i9UxwJ8+dC4di3RGNgSa4+oxsFYtG2zaV
	G4SvdoMmCNXc0VpvuF3j70QQlER8zlrF3jpgcowRUiyHiQpSXpxY6iYjVtQvU8CmRE0GsWLjxIz
	z5GYQ9o9ef2mJtzquJR2ItRjg/q+tvtfnhO7Q1rrg+iCH9jP0Obbf3L11/MV4K2IrzFH5YnuvgN
	vSrnyb20Pn89ZEaD3Nov26YpokGPUozt9RiuXj05n+gxA7S4OJGQbfoF5SnQCioL+M9X+AfHM/k
	=
X-Received: by 2002:a05:7300:2d07:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389fc953553mr12811723eec.27.1797354666242;
        Tue, 15 Dec 2026 09:11:06 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:05 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 3/5] media: verisilicon: Report fixed JPEG colorimetry on the encoder
Date: Tue, 15 Dec 2026 17:10:45 +0000
Message-ID: <20261215171051.2074901-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-3-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-3-07357d84a64b@gmail.com>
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

On Thu, Nov 26, 2026 at 05:00:55PM +0000, Arun Iyengar wrote:
>   fail: v4l2-test-formats.cpp(892): fmt_raw.g_colorspace() != V4L2_COLORSPACE_SRGB

Hi Arun,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, Sergei
Khomenkov's stream-limit v3, then this series): the colorspace failure
is gone. v4l2-compliance was 57 of 58 on stock and 49 of 49 with the
series, no warnings (fewer tests ran; I haven't checked why). Both
queues report sRGB, BT.601, full range. The samples pass through: luma
PSNR against the source, compared without range conversion, is 39.5 dB
at quality 50 and 49.2 dB at 90.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

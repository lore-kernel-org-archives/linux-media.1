Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379129;
	b=iZ1xthhP+7gIEayYH4bF9nY+KRVv8whYJzPQp8nkrWvzV5vIeFJ4zwh5wTBh+UUwntwH
	 E7ZCk4O5PSv20QSXvUJ6S7Sq073/OVlaTaQx8CdbSXwy/auVJt+0aiM6BlPZEYK1pQ+i4
	 PgjlyCf1Qm375bU5y+S7bItKCX+2dClt07Bj1iHCegYHDogvBW0Wtd85HVeswr3UxTUsh
	 itI8hymNRMbtsOBzAsEollF9d8PIrw3l96IuM8D7+j4R6TFACqNk56rf7n8UNCnz49piS
	 MNNvX3nhtPkLYXRR0Q1v3lSKQ91OrHPUrxKdVV/5e3ronKA+A6YejSGCsH9qJ8/rwrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379129;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=psfwdDFFoRbRkmmLGD2KYFXVctneD2dl+D85Q94sG/E=;
	b=M4jzto9Y7p31NP4849zsTsCurPl38Z55cJTPm73wgnfaNP76r9b82fYMSsBo9hzGpmMc
	 xDVznVmthPpa49sTiwDc4ausoP4cWwxBZxY1KcTOMV8oEtUjw034ZowIRyZX7RkQlr2He
	 Rluwx71Q5D4TuAuocdNA9A8Pi5l0Ru7jw7SHjpYUHeNQ1u3W8sYrK9IZLnkcCBDbDxhkJ
	 Sn6elu4f3qf7n+xkSbk5YxfWyWMB49j1bd4IDnXgGmeg9ECGAmV4pJN33T298J126Rg1j
	 N4tNUlxc2yeTm7MmQ6EqTWGU9QqjQkEW8Qw2tKqt/uQnE64E9aFYCS1Rgkcz8D9ab7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRSriRUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12319606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 23:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRSriRUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9291F00936
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 23:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379128;
	bh=psfwdDFFoRbRkmmLGD2KYFXVctneD2dl+D85Q94sG/E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FRSriRUVW2NVJDe1yMz8Zyh1Gf7BOGPwI4Nabwc2IEqKc+xzHAw67mmiM3UBVg8AS
	 63m5FTuoXuFwBPN2CpRsyqHhm3QNQxd4a2hAucZBjsEAvZ95pLyYi90fexxo5g3v86
	 EJ8PMpwdIB4RDWAjU1Y5gNHcdkL4hSW9EtxUNKKWoe2Fsg0/cYh30OIJjdLlSZ555V
	 upskc7baPLPmrSfOEUnVdrISFueDTgoC9RyTbRWMs1Le6VeiXgh7X8yF9XYOkrZC7i
	 +cNrwZ8R9fCjDZPMCAzB3BCr0Cs3IlHeRWTT29ihnx4bMYKopBlgU/q1DrlAfElXmq
	 s9T4DKMYJ1gMQ==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39f43238fso844708e87.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:58:48 -0800 (PST)
X-Gm-Message-State: AB4q+uEGzrUyMeJ2VOkOsJc/XOGBxWTWvivaIGldm3+B04mWMj2bpwv0
	HJSgLnerlnPi/+TnLFgPWsz1lCEGhMTWXjQjg6M4+20BX08Y3CbfJoFvtS+a4d/C+EBf61bPuFZ
	uPczKWj/UpMxog6Nvhn48FTY09gaONeM=
X-Received: by 2002:a05:6512:3d03:b0:5c1:c3b6:49ca with SMTP id
 2adb3069b0e04-5c54bfe9808mr250051e87.42.1797379127434; Tue, 15 Dec 2026
 15:58:47 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-mali-c720-media-controller-fix-v2-1-6df14e2f91e2@arm.com>
In-Reply-To: <20261215-mali-c720-media-controller-fix-v2-1-6df14e2f91e2@arm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 00:58:35 +0100
X-Gmail-Original-Message-ID: <CAD++jLnMY8zcmFt+OJjt2tqzGtVm6u7eMg_qSmO2XRveUjU3aw@mail.gmail.com>
X-Gm-Features: Aa3M54qCBdeUXR3o5qT_0TMUR9kHaRaDTDTjO0hVMyyBbyeMRBvCYgoQhudvKyo
Message-ID: <CAD++jLnMY8zcmFt+OJjt2tqzGtVm6u7eMg_qSmO2XRveUjU3aw@mail.gmail.com>
Subject: Re: [PATCH v2] media: mc: Reject disconnected pads on an active pipeline
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: linux-media@vger.kernel.org, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Nayden Kanchev <nayden.kanchev@arm.com>, Konstantin Babin <konstantin.babin@arm.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	laurent.pinchart@ideasonboard.com, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:33=E2=80=AFPM Anthony McGivern
<anthony.mcgivern@arm.com> wrote:

> From: Anthony McGivern <Anthony.McGivern@arm.com>
>
> When a pipeline is already active, __media_pipeline_start() skips
> graph validation and increments the start count. It assumes that the
> initial graph walk included the origin pad of every subsequent start.
>
> For example, rkisp1 shares a pipeline between its mainpath and selfpath
> capture nodes. If the link from the ISP to the selfpath resizer is
> disabled when mainpath starts, the graph walk skips selfpath. Starting
> selfpath then succeeds and rkisp1 can program the capture hardware
> without validating the formats on either side of the resizer.
>
> The selfpath capture pad still has no pipeline assigned to it. Stopping
> selfpath therefore triggers WARN_ON(!pipe) in __media_pipeline_stop()
> and leaves the start count elevated, preventing the last stop from
> releasing the pipeline.
>
> Return -ENOLINK for a disconnected origin pad before incrementing the
> start count.
>
> Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
> ---
> Changes in v2:

Fix looks good to me!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

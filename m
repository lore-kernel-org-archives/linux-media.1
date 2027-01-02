Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890524;
	b=kHhKbTjO3TQzI76j6mL69v+LvOp2W0fmIIqVivgNIQxfyaCsvO5mXSVpQZZ7sHiVq9Do
	 t9YF8L9mK5wfv6uDBNb8r09YfynKHPz/VRMg52TfA2kvT/A8jFNl/3/68KujkajXOgNl4
	 sDFDExxrqVVH5oDHsCqU21NDxAWMOxza+2X4s+27tWHwjosVCLpJOqXAOLKcld2cTTzaa
	 8AmrG344C9MaWVnVPfHqne+9NQw3HXvksy0G/DX3tyHa++TpYr+3Rszg6bmnISRnkMa9P
	 inilLSxK4ipJkZWaIhJoc+52sSRmnZjUVkQOuQnaFzw8IkKcwyXliOgurK7jGn8ZqtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890524;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Fz91JilBJeN5iAhk8WJ7q0vvzFltJ0xmtCANekBBSQI=;
	b=fkS4S8B/6MeTCP5eniooSDS8H9IYOqVQlRbDh0+OAmgER3WhioVlRmItfRYzt+Zuy2EP
	 dMzh9GfsScomjEHgaytXpp1xTn+8xcXxK/+CQhWxgubIM4SW3KmJlIEeU0pavWPTDYTuT
	 Sfv7NvHJAVvRJ1CS9vna6LQOgViq1+vwcIfcoKO4Ei8dNT2YQnvfOSgxML6bFusqWm9ry
	 ScgP+a+gR6kKx9Pn+qVkCAI75YAS/s87PwBkuzp1LuXzMvPhL4lpSlQkvOX8BMeYNfpGM
	 wNUs6SSzGrp81ccNf8RnJ0S/TZwgJJV/d1y6VDHnEnHLlF+HX2Pa5CGK8AotcwprSzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kn67qJZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AF3606A31F;
	Sat,  2 Jan 2027 11:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kn67qJZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C7D1F000CA;
	Sat,  2 Jan 2027 11:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890524;
	bh=Fz91JilBJeN5iAhk8WJ7q0vvzFltJ0xmtCANekBBSQI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Kn67qJZ5tuKwVdpxE2vFRNLLS2GeN8iapkfqDIUrTdXkyvBLEMwFNsxU3DETeFJwc
	 bGv0DbJvV190GZAie1RGiY1Z6pdXmFOMOGtT+nJkKToTEUourf1qPhZT9dl+nzEqZ4
	 vCaUeogDnMg0P69ThnR/kOvneiJBQq6qFRwzZY8f/Lnf97Fq2kHxC09e2aqFmcOujE
	 PLFHZW/bZBLWMdfRMJyxSFmBP9GlzEuCH2xMwK8fQ2ZVxcsGPIUIbNV1t/YHIA9B56
	 nY5OzHzC5p2A5i600avOGp2+o7u+rIG2UiquaJ2pR9ImprqR8M1xchmYd9wQFd4O4g
	 W14Eke7B0yVLg==
Message-ID: <1ffcb1b6-4e7f-4076-801b-04124d8ed013@kernel.org>
Date: Sat, 2 Jan 2027 11:48:39 +0000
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
Subject: Re: [PATCH v4 3/4] media: venus: keep registeredbufs and re-init
 encoder session on STREAMON
To: edwardjessen@gmail.com, Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Stanimir Varbanov <stanimir.varbanov@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>,
 Alexandre Courbot <acourbot@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
References: <20270101-venus-hfi3xx-v4-0-b5321827f598@gmail.com>
 <7yrYCEduTQDsbdTTWsgC0lxr9zeDyafySwWTtkbQG2n_WkHXRaeNIcUlWM_jgoYmQMJQD6XEU2enNzUVfLm7lg==@protonmail.internalid>
 <20270101-venus-hfi3xx-v4-3-b5321827f598@gmail.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <20270101-venus-hfi3xx-v4-3-b5321827f598@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/01/2027 05:06, Edward Jessen via B4 Relay wrote:
> From: Edward Jessen<edwardjessen@gmail.com>
> 
> venus_helper_vb2_buf_init() adds capture buffers to inst->registeredbufs
> only once when vb2 allocates them. Because venus_helper_unregister_bufs()
> detaches each entry with list_del_init() and
> venus_helper_vb2_stop_streaming() resets inst->registeredbufs, a
> VIDIOC_STREAMON retry after hfi_session_load_res() failure or a
> STREAMOFF/STREAMON restart without re-running REQBUFS registers zero
> capture buffers in static buffer mode and submits unregistered buffers
> to firmware.
> 
> In addition, venus_helper_vb2_stop_streaming() calls
> hfi_session_deinit(), leaving inst->state in INST_UNINIT, while
> venc_start_streaming() relies on venc_queue_setup() having initialized
> the session. A subsequent STREAMON without REQBUFS fails in
> venc_set_properties() with -EINVAL.
> 
> Leave entries on inst->registeredbufs in venus_helper_unregister_bufs(),
> remove the list reset in venus_helper_vb2_stop_streaming(), call
> venc_init_session() in venc_start_streaming() before
> venus_pm_acquire_core() while runtime PM and inst->lock are held (a
> no-op via -EALREADY when already initialized), and release the acquired
> core on subsequent venc_start_streaming() errors.
> 
> Fixes: af2c3834c8ca ("[media] media: venus: adding core part and helper functions")
> Fixes: bbd770aee018 ("media: venus: init registered list on streamoff")
> Fixes: 5f2ca73dcca9 ("media: venus: venc: Init the session only once in queue_setup")
> Signed-off-by: Edward Jessen<edwardjessen@gmail.com>

Check the commit log complexity versus the code.

Its easier to read the code and try to understand it than the reverse, 
which is the inversion of what a commit log should do.

git log == "Executive summary"

git show == "Perhaps complex stuff in code"

This is the opposite. Relatively straight forward code, plus a dense 
dump of the proverbial.

Please God, fix this.

---
bod



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890318;
	b=hBAeQgjFdHBa7KF3JCRU+ueXkL11ZJoMXgbUCcOkD5Dr0PjIAITMBLbsRjbDXOolNrpI
	 BgdY6PVvIGaN6C2REba3pOx1vd+dq2UEcqgNnoeTeDUZzaEHj764sEBRu6QQxqno9ujH4
	 OFbthxkVrihg0+WMyUYLmQL+oGnZIXFDVzEBm+5dC2qSP5mTy8Hxbo0BM7FLSWRrGglQ2
	 AY3UZaOTH5cWGjH0FcJdwRtkrD9Q1UHmQ2KBOgj2gKK9HWbZBcAx0X9nfxr+VkAbNoaWR
	 OLkd0w6ZWe0UrujDOvh5pRIo4hxxp7XFTlYg/2u40PJvBcbH+Ku+qD1giJP6zD+m0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890318;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=fV+HklhfrdEPFhuEJER4hTW+C+x3vlot0Xfd4w2OmQY=;
	b=aB9nYEaATYDfZWXi+/eAioMHtH3XoHUa2h141GF4WvIgPHLcZQbA9u+0sceDcThI65k0
	 hZ2yc1+bQjhO2vFUGl5lhtQ7tcY8nehygFnsXbLLtErimEMMG6rGmjXKnqelRROYFaazf
	 LFH94S/m92/JoEfOFV3WgSOcGIu1he3W6vOHtpnd21rbdBq7J8Wl/ZOksJYR4qOZo6Qg5
	 HbOYn9uEZ/fcLm78tq2PNGPao3OTpNuuHE3hbHqaeaRUgkCoVcb2KUzztLHEl9bNjepGQ
	 dRcqHvcYse7e/ZVYSSSaaycARsed0KsPL5ksD6uIhuGzdKGUrgJjjPxlxmn5sm8DZfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhS1NGRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CA0606A685;
	Sat,  2 Jan 2027 11:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhS1NGRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED17B1F000CA;
	Sat,  2 Jan 2027 11:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890318;
	bh=fV+HklhfrdEPFhuEJER4hTW+C+x3vlot0Xfd4w2OmQY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KhS1NGRq1H+5tBYYcjwk2lkaaZd5DPfzCieb5EJFHGIm6oEDzv78pfSPwn18nBs1a
	 CCYwT/J5E1UxF9y9xJ6QY2bIWSePLEq8a7BqVp8GYFfzp2m6dxSazdNlmnN77NrNT3
	 LqYlSvo9FzaRK7VJQn9tofJJeSik8GA9SmoQU82zd60QlmUxqx009aVr55i7HFikSU
	 VQzcWq8tsFA2I/j27w2nvVlDfAAcLo00DhRwix902vaAxna1xIJyMDjhlN0L8XgidV
	 Nt6oWF90WJUwu9EiH8lZFA1IUeqoz7SwkY9eAj0XbOFjAd1q6oZykK+3pB8lZ3gofV
	 MZ0RFEoYwaaFg==
Message-ID: <0c2fc5ac-88b8-41f6-8e4c-18b30e86b04e@kernel.org>
Date: Sat, 2 Jan 2027 11:45:13 +0000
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
Subject: Re: [PATCH v4 2/4] media: venus: venc: avoid double-submitting
 buffers in m2m device_run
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
 <SYadZFJ3PpzPF9i1VelAiWR3y37cG0vj9PfRNxPon3rjZ9T4Mg1MOs_LrJCBLoCSB9Rb-ISQMNyXqwfcP6e7qg==@protonmail.internalid>
 <20270101-venus-hfi3xx-v4-2-b5321827f598@gmail.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 xsFNBGRJNSgBEADD7Vm2ZFa+v+JGJ2QYTJqQAkqis/uOHkhdFNXqpBarVBd47QU/DMNU5Rxg
 jedMQEmHoeDbJ6UOpjbrUQ63c5sgG1JbroHJJctwsEI75OOlekMuebEbjIJBLfgENGwPBMHv
 piv5TgCWr0VgYaXfp2eh2LINFywzqj823HiDPibQAXDrjzvF1ogksi/6cQZs8d4if8YQkLOr
 YISFouG+eR0nN1I7mUfIddXOWu6lJeTyqbWVurv58k2ekIXKaOC9ixLHFbcfYV0hOgRaTwQC
 B8CYF9nfqZla19iItfsN9QxN+ZdQjcRoYipp6HPCMfJlKH7GfaFcW93LKc4DKJ2lVL+pg/OQ
 lythZbjRPY492NG9kZ65aYstCs90uhMUEVVPuGUw7wBEku+6IEwZfrbMVKeWzLlPyM4Hv9hM
 8ktxSmxWsPTPqpBC8eyeAQLalMELAyVcZlkaCtEcbj7w4l/JkYz+4l37obG8ZD+B34udBUUz
 MsAJ8foDFrBh2MOFA3hxD6G90D23mmWsri7pnKA2tZs92aQX7Ee+FbCyg6g5ln62Sq83ZDbf
 53DdBs55EVpBadeInWmXhzCHPQx06H+CwTEjShTYIaMmBfrewvYUDKvFTC5iKQhAEUgt6i94
 JsbG7NoeqcxkUMcBOEUQ3uCQG1D70ugspgXc0wd3Rimiq6535wARAQABzSFCcnlhbiBPJ0Rv
 bm9naHVlIDxib2RAa2VybmVsLm9yZz7CwZEEEwEIADsWIQTmk/sqq6Nt4Rerb7QicTuzoY3I
 OgUCZ+R+mwIbAwULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgAAKCRAicTuzoY3IOimUD/94
 BwVEJX31JRe2sxbB/e1w2p8x1bxvTw5AeIzpV3ox7coJg1bSU2mnGuj1V4o0Yxf/3zmcJzCN
 VfVjwRF8Ii3GnC7uUXk2t+87piQfKTyJAYQABhZUKgoVJbjJq/S+C3XCKIyBA+EiezoUsgsA
 jTzwU+FzV7zVWIXFPJNtBERLwboE9w9U3KjAExOa1kSY8eLrsg6kOwlOHWy5UsQqYOjrS96M
 mzm2xuc1+RCjrndAyYhCnrOKvJ67HsPnBeJCjw7ImGD/U1GchwYbX8o3DO3JNHm3qfC86ZqX
 2sCouENg4OzgPTtLKUrueM6xsu6KMM7gj17vxsiR3KQEoJnnMB8D1xtBofN3mFZE0wD9M24m
 8yGunZbtntMCUHzIrlJgAPwKWKuGOYtA8UgMTFkccnUJtQrg9KotKtEF/FuftG9zLG9XEkt4
 5ZdNgbSoLWgelu3T47mbOJ8LHhiLaCWP7yrovtVAvLUQ1BsiA42u8ECrFCFvQj9nrejE/ICv
 kP+uqcKtdDvP9HrIGycF1WZyfZLp0RvopKW92FLvI4I1QFWJ+wenk6+LGyJ5bzlrWzevjxmf
 nHcXE6sJBHrE7eijlbbImDAi3uLYN8Nd9Dm11IDAy4GAIQxSiQn0yblDhPiyGtchy80EVkCm
 g9k17Wol+2E2mC4DKgVdCkyUtTRSLgsJCs7BTQRkSTUoARAAuTnmWHBS6izRcEE93ajpzI7h
 dgQO4U3IRvOEsvIKR5NGcNEs0ngGebwsZ/lVULjN4vYU0LleqVhPBidNXUoZCN3A0F0Z2Ov8
 NZdef+2EhQPBVWxFO7JBzhe8Z3ALj+wFtlg8akJjBzU56azW/iJzAobqHVrudzKoO2b1/CMg
 VbiAQ+RXjgfN5kY/HqYDU7mw+hXuUV9PbtX1L8xqQQac95oM9rHzKHHpiVwxTeJnGQsa+THi
 Kze+YET3rCoGHMvOQEJhdrucTv5FpAakKdkOFNel9FFckLRKEuWgCzhpFsjQ7xbirQgFUxG9
 vlk1+q4hMRGNyEqoD6svYEeqbiUSd0oPUJeioiC3rNMRCNHLVrfZ2J6SCPkxfda08uzSdDQU
 1/YPjOh8ZtQDMu7WctZ3XO288Z1gyBR49V7fbFs2w4sQxG+h/enlxqP7fdw1mjUlZjU5huCJ
 ielS0oEaIpmUpkugli7x4WhwLnhK2EbSoz7nLBC0y+ALUOdMlz/Y1l9xRt+bkDhpmf4O4IcI
 MxgZ0QMLq8rHDkGaEbsgZZHQPS58T0XE3IP30Q9SNxsruCMXtd2hYtBssf/wohc6JVsTtMg2
 VYTPDPIFNZFSXupEJB7jlqpDWJ8ooJfJRLBatbjT5+mVQaMYB7Hs/t+zWYWaJKHyc8O6WLEC
 NUV5Tdt5EkkAEQEAAcLBdgQYAQoAIBYhBOaT+yqro23hF6tvtCJxO7Ohjcg6BQJkSTUoAhsM
 AAoJECJxO7Ohjcg6LuIQALnXt36OUuK43wqw6UYt0cnN6EbUqJHApAF5eNFn0jCCB2XELjSz
 JKJwuNAweowBdabiBniJ+501WIW+ewEsz1uby5fUQjZuCEsIkuaIluyfUFPb73qrQyAGuusd
 7teA4WT+/jUku9g7lX5sVoRCrKQPkd16f6Bzfztyqyjcn43/X5yQI+wlboQ6HuKe/3I3yiOx
 OgmCHzOawpC9PvhEcKj79RLM3Zz5Ts5AuHpRX70Jz8Be76LwVFLp5Msx3S24ZTU1lBo2uiJ3
 xSkay2lTpyVWRPx9vgcwzxGguOPJQJwsQeLb7wpoJMPpD3ERoaRii7Q7hvmxklpZjhKYWB3d
 t6nQ497Ek9loCrp3MIjRCSDN5xEGffiHks9yTeGMUQwO4tX8RE04uOJPkUY7uCFzFqN6/qey
 X3oFfPgkULMdiHofPAL1OskZSTzGPSfTYRE46NCJw8yoZBQ/oOyWeqaUQbK0wmW/g81wm8p7
 LKSGEglMpiX07M1AotgvylN5C8fjbouoK+/RAMsXkk8jba6rPfuuXPaDjCyyKn6zSVHETnHW
 3AJbgVY50T8STpnxayBQvWbCvu+6NOEjXCbyaOJig+5l0zlGN9XHjdANXC5HnwmyaGRL9YDq
 Jh2nVXVJDincOdQRdKcJjYLqaOAoWrYWSDi1iZGspHBTDrnOvfMQzzHY
In-Reply-To: <20270101-venus-hfi3xx-v4-2-b5321827f598@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/01/2027 05:06, Edward Jessen via B4 Relay wrote:
> From: Edward Jessen <edwardjessen@gmail.com>
> 
> venus_helper_m2m_device_run() re-submits buffers that were already
> queued to firmware by venus_helper_vb2_buf_queue(), triggering a
> firmware assertion in VBUF_ReleaseByPtrEx (vbuffer.c:1219) on Venus 4.4
> (SDM630).

An example in the log + further analysis is warranted.

> Switch venc_m2m_ops.device_run to a local no-op venc_m2m_device_run()
> (matching vdec.c), submit initial queued capture and output buffers once
> in venc_start_streaming(), and drop the now-unused
> venus_helper_m2m_device_run() helper.

But why.

> Set inst->enc_state = VENUS_ENC_STATE_ENCODING before submitting initial
> buffers so venc_buf_done() cannot clobber a restarted session back to
> VENUS_ENC_STATE_STOPPED. On initial submission failure, signal
> venus_helper_vb2_queue_error() and return 0 so vb2_start_streaming()
> does not see a non-empty done_list and stop_streaming() performs full
> HFI and internal-buffer teardown.

What ? This is not a scrutable description. I'm seeing alot of this 
pattern in submissions - code that is perhaps correct but the commit log 
actually subtracts from the submission instead of enhances it.

This is the machine has a logical state which it then expunges out into 
the commit log - but not its too dense and paradoxically information light.

It should be possible from a commit log to read the patch and its 
description and basically understand what it does. If you have to build 
a complex state in your head to capture that - either the commit log is 
wrong or the patch is wrong.

> Tested on Motorola Moto X4 (XT1900-1, SDM630 / Venus 4.4 /
> VIDEO.VE.4.4-00060).
> 
> Fixes: aaaa93eda64b ("[media] media: venus: venc: add video encoder files")
> Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
> ---
>   drivers/media/platform/qcom/venus/helpers.c | 25 -------------------------
>   drivers/media/platform/qcom/venus/helpers.h |  1 -
>   drivers/media/platform/qcom/venus/venc.c    | 20 +++++++++++++++++++-
>   3 files changed, 19 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
> index 59eee3dd9e06..29eae5673d91 100644
> --- a/drivers/media/platform/qcom/venus/helpers.c
> +++ b/drivers/media/platform/qcom/venus/helpers.c
> @@ -1668,31 +1668,6 @@ int venus_helper_vb2_start_streaming(struct venus_inst *inst)
>   }
>   EXPORT_SYMBOL_GPL(venus_helper_vb2_start_streaming);
> 
> -void venus_helper_m2m_device_run(void *priv)
> -{
> -	struct venus_inst *inst = priv;
> -	struct v4l2_m2m_ctx *m2m_ctx = inst->m2m_ctx;
> -	struct v4l2_m2m_buffer *buf, *n;
> -	int ret;
> -
> -	mutex_lock(&inst->lock);
> -
> -	v4l2_m2m_for_each_dst_buf_safe(m2m_ctx, buf, n) {
> -		ret = session_process_buf(inst, &buf->vb);
> -		if (ret)
> -			return_buf_error(inst, &buf->vb);
> -	}
> -
> -	v4l2_m2m_for_each_src_buf_safe(m2m_ctx, buf, n) {
> -		ret = session_process_buf(inst, &buf->vb);
> -		if (ret)
> -			return_buf_error(inst, &buf->vb);
> -	}
> -
> -	mutex_unlock(&inst->lock);
> -}
> -EXPORT_SYMBOL_GPL(venus_helper_m2m_device_run);
> -
>   void venus_helper_m2m_job_abort(void *priv)
>   {
>   	struct venus_inst *inst = priv;
> diff --git a/drivers/media/platform/qcom/venus/helpers.h b/drivers/media/platform/qcom/venus/helpers.h
> index 358e4f39c9c0..a3fb23b0b1b4 100644
> --- a/drivers/media/platform/qcom/venus/helpers.h
> +++ b/drivers/media/platform/qcom/venus/helpers.h
> @@ -25,7 +25,6 @@ void venus_helper_vb2_buf_queue(struct vb2_buffer *vb);
>   void venus_helper_vb2_stop_streaming(struct vb2_queue *q);
>   int venus_helper_vb2_start_streaming(struct venus_inst *inst);
>   void venus_helper_vb2_queue_error(struct venus_inst *inst);
> -void venus_helper_m2m_device_run(void *priv);
>   void venus_helper_m2m_job_abort(void *priv);
>   int venus_helper_get_bufreq(struct venus_inst *inst, u32 type,
>   			    struct hfi_buffer_requirements *req);
> diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
> index 79acf7c1ec9a..01e3e5ecee9d 100644
> --- a/drivers/media/platform/qcom/venus/venc.c
> +++ b/drivers/media/platform/qcom/venus/venc.c
> @@ -1298,6 +1298,20 @@ static int venc_start_streaming(struct vb2_queue *q, unsigned int count)
> 
>   	inst->enc_state = VENUS_ENC_STATE_ENCODING;
> 
> +	ret = venus_helper_process_initial_cap_bufs(inst);
> +	if (ret) {
> +		venus_helper_vb2_queue_error(inst);
> +		mutex_unlock(&inst->lock);
> +		return 0;
> +	}
> +
> +	ret = venus_helper_process_initial_out_bufs(inst);
> +	if (ret) {
> +		venus_helper_vb2_queue_error(inst);
> +		mutex_unlock(&inst->lock);
> +		return 0;
> +	}
> +
>   	mutex_unlock(&inst->lock);
> 
>   	return 0;
> @@ -1403,8 +1417,12 @@ static const struct hfi_inst_ops venc_hfi_ops = {
>   	.event_notify = venc_event_notify,
>   };
> 
> +static void venc_m2m_device_run(void *priv)
> +{
> +}
> +
>   static const struct v4l2_m2m_ops venc_m2m_ops = {
> -	.device_run = venus_helper_m2m_device_run,
> +	.device_run = venc_m2m_device_run,

Have a fake run, what, why ? For every hardware/firmware version that 
points to this ?

Have to say this looks very suspect to me.

>   	.job_abort = venus_helper_m2m_job_abort,
>   };
> 
> 
> --
> 2.53.0


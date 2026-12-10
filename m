Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941327;
	b=lokPHHqagrbdUkaXwgG1NTY0eyA6IVINFa8npGCM2P8HrjSAhRrIQh8yFjNIYjctp6Ac
	 l3mtpv9v+vkLixqhYbLJhcODHSqpOFE1VZV1NKkYlNtZVqVZF7vXW70yNPCtFYP8dhsJx
	 rL0g26jnlyrHDVP8hXKcClwzwOuKtqQc5nxu2npTXxxdWnW8Es1pxX2bHk9DGF7zZMh/g
	 D3vlWA88gzZBMvLvHA4TSoEmn4aIlWeCx/K4Q9WJDw6jOjHfOaGkWErVTBFXqp9aK3qPm
	 t7sfmZpQQlEySc9zhsEFukW4f8nIGTqX6kpiFvEC7XmaPMp+YgsrQ1pSw98lQS0NkZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=L7phEwZnNuF6+VsKf0wyfuQB7Vx6Dj7Wl/wTsdcwXco=;
	b=EZryMuviRWeKiDmbmZDcSGnQGks6ZriuodUtVJ1+dwX+iThzB4XLZOw/i8dbxi32ZXYL
	 M1Gz9sb3UnOq1l/PDHlJdodiEm1UVwbruqVDbTerljzqVOYuW9Yb1IOAO1JvUX5gqrFLq
	 afDTWalJvnRXlZXlrRASjTmHB6mBkNRx394sL0UJpW10vjd0pCHrBZA1NhhxjInXMrB+C
	 Hkju53yEgi85fFP2dVu6O2doIKAG55eHcfrWwUGxxokTVB8LTnfp46mXqUwvntnaItEgH
	 /tihPXV/zukfW4Ix8ok69SHq6EdglaHGeE4tzOzq2K5ayjUUeJcbcToIjHGkYf6A1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gTa2KNv2;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42610606A325
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 22:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42610606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gTa2KNv2
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so1744415e9.1
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941326; x=1797546126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L7phEwZnNuF6+VsKf0wyfuQB7Vx6Dj7Wl/wTsdcwXco=;
        b=gTa2KNv2i7nIfJbbK6wUU3spmo5Dwkq76YAwvToIqeI0v1JdIjnluw1DfuGbbOISa3
         ORCbTeYaygLNOW+dWDb3BESb2aKH2AeOo97jaz306l9wzC1sKHtezum7+jyTnFP1WCSr
         l1oqN8qKKGXCHnXaP0Z13wrBjYkb5Pk/G4slQDOeBXpJNffyiZC8vUNv3sU5Vv7IM3nY
         j6WxA1tqGy5V97MmyhJDTCW9IK94Dui3VZAjjinE1PVvK3EfadnCyBbV11E2o0ntSHxb
         JMErjJxJXYjyMnk35NtQaCc3sGYf9IYf+uEM0e8UQKr2E+uslpEeAiX4O1DiB+e0KcnV
         qqZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941326; x=1797546126;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7phEwZnNuF6+VsKf0wyfuQB7Vx6Dj7Wl/wTsdcwXco=;
        b=z+UoYLl+LLyduXMBu1v1vmkxFUIa4aW/Zb4ozOszRieZPhSwmlkB3/LlOLtwPcWykb
         /9yBDQVObAk+yWkV8OM4VmslcTYfeKmCTxXJdIo7Ftq5Pe7aoA558cvuBJOUWiVv3DJO
         K9+yAxxr3sHCVEvsr78jnNSF0lkhMBEJ/DJgX2NFOtKNINcKBBqxsCe/qTA9PB7sT02Y
         4ESxMrHIcPhLrWjdU9e6b/uzvKuxMTuWNHl2g3z15aJItOs95IBgz8oi2AneQnt+rWfB
         71CXhzKuh4ICKffo0vUk28P1OmYCV3HbVOxwC9LyeNqU7zlzlXWLojJPVpQppIpM+OO+
         o24g==
X-Gm-Message-State: APuU4Z94k/yN+owqWKM5cdZMN+PhVYfN4+1qxdm8GOa19bc1AswOzB3p
	HpAcJ+0Z0SX/L4KApxti8eBVVJQRYX33aNs+3gjMZ/ICmPGDDoQsj1cysXnIdhI2e68=
X-Gm-Gg: AZFdTZfMJdAdMQ7KmovuC2U8MJhe02hRAJ3mb4/li1WlIXuuNlIHk2oRt4B79BoVLdL
	eG8Q+NoazUK70yO4ayho2sl7dcJaFvOHrPO+Kh9F0taKplZ3I6M8qvlg5+15TObZ5yLhxEc6Qat
	UpMC1E2MShNRbm4O2/v65IW1mBYuYowN1NOeZ9sZgx4LdlLxSIz0/Jg8yeKnabrXEDsx2HpJ1f7
	XZOgOfeXjQboR8Ut5/Ligqz3v8LYCosv2agOK7wDG66/h+Kag2GFmOt7IRV0b8BC/6P1Z43dPq/
	E76UVNvAHNzR30c+QjswL3iCeJlLdu4C7IIIQZ+yC428POJC9a62eX7zgnl3Zk9T9JtrETCKNqG
	TYherADdIoOw4+AU40kgAyEnHh7mghConK5ANM7Hp1bSNkFigm1TPmxkmjMIcE2UjaBR486YTVu
	EjFcDVb15ojiHYYvcHHgLAkqsKaQuc50Yb3aLUtOhvnfT018m0HQzaKZgO0noGI6DmPLN0dcHzN
	i3YNtZs1la1kEemNYFjM0aJXs2KcgD4+Sz6Lo7rZnsKNw4vjt6hpqr71bhDDzKinRouv9Ci40e6
	KZ5ClxcNp97VtZJORk9UMiUSb9/0XzcaYM0RvnSA
X-Received: by 2002:a05:600d:6506:20b0:4bb:6c71:b268 with SMTP id 5b1f17b1804b1-4bc279f91cfmr8897385e9.6.1796941325462;
        Thu, 10 Dec 2026 14:22:05 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774ab3sm677575e9.4.2026.12.10.14.22.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:22:04 -0800 (PST)
Message-ID: <f52fd5c0-1a76-4147-8ba0-e51331c321a3@linaro.org>
Date: Thu, 10 Dec 2026 22:22:03 +0000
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
Subject: Re: [PATCH v4 02/14] media: qcom: camss: csid: Add an operation to
 read the SOF timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-2-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-2-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> Modern CSID revisions latch the global timestamp counter at SOF. That
> counter is the ARM architected counter, so correlating it with
> CLOCK_MONOTONIC through ktime_get_snapshot_id() turns the latched value
> into the time the frame actually started, rather than the time the
> interrupt handler ran.
> 
> Add a hardware operation returning that counter value and do the
> correlation in one place, leaving a CSID revision with nothing to do but
> read its own registers. Keep the result for the frame being captured so
> a consumer can pick it up the same way it already picks up the SOF
> sequence number. Revisions not implementing the operation keep reporting
> the time the SOF interrupt was handled.

Its not amazingly clear to me from the commit log or the code if the 
resultant .ts is consumed in this patch.

> Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/camss/camss-csid.c    | 119 ++++++++++++++++++++--
>   drivers/media/platform/qcom/camss/camss-csid.h    |  27 ++++-
>   drivers/media/platform/qcom/camss/camss-vfe-17x.c |   4 +-
>   drivers/media/platform/qcom/camss/camss-vfe.c     |   6 +-
>   drivers/media/platform/qcom/camss/camss-vfe.h     |   2 +-
>   5 files changed, 142 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
> index 0f819c34e760e2df1aebf2215b8717521f11bb86..fd53e854454a6fc9d7cbe0c946a852a6f009cab3 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> @@ -8,14 +8,17 @@
>    * Copyright (C) 2015-2018 Linaro Ltd.
>    */
>   #include <linux/clk.h>
> +#include <linux/clocksource_ids.h>
>   #include <linux/completion.h>
>   #include <linux/interrupt.h>
>   #include <linux/io.h>
>   #include <linux/kernel.h>
> +#include <linux/math64.h>
>   #include <linux/of.h>
>   #include <linux/platform_device.h>
>   #include <linux/pm_runtime.h>
>   #include <linux/regulator/consumer.h>
> +#include <linux/timekeeping.h>
>   #include <media/media-entity.h>
>   #include <media/mipi-csi2.h>
>   #include <media/v4l2-device.h>
> @@ -37,6 +40,20 @@
>   
>   #define LANE_CFG_BITWIDTH 4
>   
> +/*
> + * The CSID latches the global timestamp counter on SOF. That counter is
> + * the ARM architected counter, 56 bit wide and ticking at 19.2 MHz.
> + *
> + * Every CSID revision implementing this latches that same counter, so the
> + * width and the rate are kept here. A revision latching something else
> + * would have to describe it from its own implementation instead.
> + */
> +#define CSID_TIMESTAMP_WIDTH	56
> +#define CSID_TIMESTAMP_MASK	GENMASK_ULL(CSID_TIMESTAMP_WIDTH - 1, 0)
> +#define CSID_TIMESTAMP_NS_MUL	10000	/* NSEC_PER_SEC / 19.2 MHz, reduced */
> +#define CSID_TIMESTAMP_NS_DIV	192
> +#define CSID_TIMESTAMP_MAX_AGE_NS	(2 * NSEC_PER_MSEC)
> +
>   #define MSM_CSID_NAME "msm_csid"
>   
>   const char * const csid_testgen_modes[] = {
> @@ -779,9 +796,11 @@ static int csid_set_stream(struct v4l2_subdev *sd, int enable)
>   	}
>   
>   	if (csid->phy.need_vc_update) {
> -		/* Set to -1 as we want to do atomic_inc_return to read */
> -		for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS; i++)
> -			atomic_set(&csid->sof_seq[i], -1);
> +		for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS; i++) {
> +			/* Set to -1 as we want to do atomic_inc_return to read */
> +			atomic_set(&csid->sof[i].seq, -1);
> +			atomic64_set(&csid->sof[i].ts, 0);
> +		}
>   
>   		csid->res->hw_ops->configure_stream(csid, enable);
>   		csid->phy.need_vc_update = false;
> @@ -1367,7 +1386,7 @@ static inline unsigned int csid_pad_to_port(u32 pad)
>   	return pad - MSM_CSID_PAD_FIRST_SRC;
>   }
>   
> -atomic_t *csid_get_sof_seq(struct media_pad *pad)
> +struct csid_sof *csid_get_sof(struct media_pad *pad)
>   {
>   	struct csid_device *csid;
>   
> @@ -1378,17 +1397,105 @@ atomic_t *csid_get_sof_seq(struct media_pad *pad)
>   	if (!csid->res->frame_sync_en)
>   		return NULL;
>   
> -	return &csid->sof_seq[csid_pad_to_port(pad->index)];
> +	return &csid->sof[csid_pad_to_port(pad->index)];
> +}
> +
> +static u64 csid_timestamp_to_ns(u64 ticks)
> +{
> +	return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTAMP_NS_DIV);
> +}
> +
> +/*
> + * csid_timestamp_to_monotonic - Turn a latched counter value into a timestamp
> + * @csid: CSID device
> + * @ticks: Counter value the hardware latched
> + *
> + * Return @ticks expressed on CLOCK_MONOTONIC, or simply the CLOCK_MONOTONIC
> + * time of this call if the architected counter isn't what drives timekeeping,
> + * as there is then nothing to correlate the latched value against.
> + */
> +static u64 csid_timestamp_to_monotonic(struct csid_device *csid, u64 ticks)
> +{
> +	struct system_time_snapshot snap;
> +	u64 delta, delta_ns, now;
> +
> +	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap);
> +
> +	if (!snap.valid) {
> +		dev_warn_once(csid->camss->dev,
> +			      "CSID%u: Can't use hardware timestamp, no clock snapshot\n",
> +			      csid->id);
> +		return ktime_get_ns();
> +	}

This type of discovery should happen in a probe() path and be a flag not 
IMO on every timestamp latch.

> +
> +	now = ktime_to_ns(snap.systime);
> +
> +	/*
> +	 * Translating requires reading the counter the CSID latched from.
> +	 * If timekeeping is driven by something else there is nothing to
> +	 * correlate against, so report the time this event was handled.
> +	 * Below CSID means clock-source ID.
> +	 */
> +	if (snap.cs_id != CSID_ARM_ARCH_COUNTER) {
> +		dev_warn_once(csid->camss->dev,
> +			      "CSID%u: Can't use hardware timestamp, invalid clock source (%d)\n",
> +			      csid->id, snap.cs_id);
> +		return now;
> +	}
> +
> +	/* How long ago, in counter ticks, the timestamp was latched */
> +	delta = (snap.cycles - ticks) & CSID_TIMESTAMP_MASK;
> +	delta_ns = csid_timestamp_to_ns(delta);
> +
> +	/* Fall back rather than reporting a nonsensical timestamp */
> +	if (delta_ns > now) {
> +		dev_warn_once(csid->camss->dev,
> +			      "CSID%u: SOF timestamp predates CLOCK_MONOTONIC, ignoring\n",
> +			      csid->id);
> +		return now;
> +	}
> +
> +	if (delta_ns > CSID_TIMESTAMP_MAX_AGE_NS)
> +		dev_warn_ratelimited(csid->camss->dev,
> +				     "CSID%u: Too slow! SOF timestamp is %llu us old\n",
> +				     csid->id, delta_ns / NSEC_PER_USEC);
> +
> +	return now - delta_ns;
> +}
> +
> +static u64 csid_hw_sof_ts(struct csid_device *csid, unsigned int id)
> +{
> +	const struct csid_hw_ops *hw_ops = csid->res->hw_ops;
> +	u64 ticks;
> +
> +	if (!hw_ops->sof_ts)
> +		return ktime_get_ns();
> +
> +	ticks = hw_ops->sof_ts(csid, id);
> +
> +	/*
> +	 * For double-buffered CSID registers, the CSID configuration is
> +	 * only latched on the first SOF, so no timestamp is captured for
> +	 * that first SOF.
> +	 */
> +	if (!ticks && atomic_read(&csid->sof[id].seq) == -1)
> +		return ktime_get_ns();
> +
> +	return csid_timestamp_to_monotonic(csid, ticks);
>   }
>   
>   void csid_sof_event(struct csid_device *csid, unsigned int id)
>   {
> +	/* Read before the sequence number below, which arms the first SOF */
> +	u64 ts = csid_hw_sof_ts(csid, id);
>   	struct v4l2_event event = {
>   		.type = V4L2_EVENT_FRAME_SYNC,
>   		.u.frame_sync.frame_sequence =
> -			atomic_inc_return(&csid->sof_seq[id]),
> +			atomic_inc_return(&csid->sof[id].seq),
>   	};
>   
> +	atomic64_set(&csid->sof[id].ts, ts);
> +
>   	if (atomic_read(&csid->frame_sync_users))
>   		v4l2_event_queue(csid->subdev.devnode, &event);
>   }
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/media/platform/qcom/camss/camss-csid.h
> index ccafdbf3a9fe0c282da68ccdd04661b3fab81ff5..4925ea714aa74081a2b602f08696734b1087babb 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.h
> +++ b/drivers/media/platform/qcom/camss/camss-csid.h
> @@ -111,6 +111,15 @@ struct csid_hw_ops {
>   	 */
>   	int (*reset)(struct csid_device *csid);
>   
> +	/*
> +	 * sof_ts - Read the counter value the hardware latched at SOF
> +	 * @csid: CSID device
> +	 * @id: CSID src-stream ID
> +	 *
> +	 * Return the raw counter value of the most recent SOF
> +	 */
> +	u64 (*sof_ts)(struct csid_device *csid, unsigned int id);
> +
>   	/*
>   	 * src_pad_code - Pick an output/src format based on the input/sink format
>   	 * @csid: CSID device
> @@ -155,6 +164,16 @@ struct csid_subdev_resources {
>   	const struct csid_formats *formats;
>   };
>   
> +/*
> + * struct csid_sof - What the CSID tracks at start of frame, per src stream
> + * @seq: Frame sequence number, -1 until the first SOF of the stream
> + * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
> + */
> +struct csid_sof {
> +	atomic_t seq;
> +	atomic64_t ts;
> +};
> +
>   struct csid_device {
>   	struct camss *camss;
>   	u8 id;
> @@ -178,7 +197,7 @@ struct csid_device {
>   	struct v4l2_ctrl *testgen_mode;
>   	const struct csid_subdev_resources *res;
>   	atomic_t frame_sync_users;
> -	atomic_t sof_seq[MSM_CSID_MAX_SRC_STREAMS];
> +	struct csid_sof sof[MSM_CSID_MAX_SRC_STREAMS];
>   };
>   
>   struct camss_subdev_resources;
> @@ -271,12 +290,12 @@ u32 csid_src_pad_code(struct csid_device *csid, u32 sink_code,
>   void csid_sof_event(struct csid_device *csid, unsigned int id);
>   
>   /*
> - * csid_get_sof_seq - Get a pointer to the SOF frame sequence variable.
> + * csid_get_sof - Get a pointer to the SOF state of a CSID source stream
>    * @pad: Remote pad of a consumer's sink pad
>    *
> - * Return the counter or NULL if @pad isn't a CSID or the CSID doesn't support
> + * Return the state or NULL if @pad isn't a CSID or the CSID doesn't support
>    * SOF tracking.
>    */
> -atomic_t *csid_get_sof_seq(struct media_pad *pad);
> +struct csid_sof *csid_get_sof(struct media_pad *pad);
>   
>   #endif /* QC_MSM_CAMSS_CSID_H */
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> index 4972d3ab65078387735ef2e853bf1c9c3d82baee..75f83601da8ef671d8a9f63e8df264729bf256f2 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> @@ -491,8 +491,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>   	}
>   
>   	ready_buf->vb.vb2_buf.timestamp = ts;

So as I read this code the vb2_buf timestamp remains as is ?

> -	if (line->sof_seq)
> -		ready_buf->vb.sequence = atomic_read(line->sof_seq);
> +	if (line->sof)
> +		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
>   	else
>   		ready_buf->vb.sequence = output->sequence++;
>   
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
> index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..73320bffcd48936372a2b2c4f79b09d3575bdcec 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> @@ -475,8 +475,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>   	}
>   
>   	ready_buf->vb.vb2_buf.timestamp = ts;
> -	if (line->sof_seq)
> -		ready_buf->vb.sequence = atomic_read(line->sof_seq);
> +	if (line->sof)
> +		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
>   	else
>   		ready_buf->vb.sequence = output->sequence++;
>   
> @@ -531,7 +531,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
>   	}
>   
>   	csid_pad = media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_SINK]);
> -	line->sof_seq = csid_get_sof_seq(csid_pad);
> +	line->sof = csid_get_sof(csid_pad);
>   
>   	spin_lock_irqsave(&vfe->output_lock, flags);
>   
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
> index c37526caf9a6fc052c3f4ab4215e635167f6da95..b0921e348f2c73a5533c196400c70da187be2cee 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> @@ -94,7 +94,7 @@ struct vfe_line {
>   	struct vfe_output output;
>   	const struct camss_format_info *formats;
>   	unsigned int nformats;
> -	atomic_t *sof_seq;
> +	struct csid_sof *sof;
>   };
>   
>   struct vfe_device;
> 


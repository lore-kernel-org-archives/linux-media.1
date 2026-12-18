Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578623;
	b=qBY++CLWnmn9H3g7lv+LQwC+C04unbHA247LLwpjY5++J6Ka3UkytmHDjyfV8T6m1tPk
	 XxlumWrNC+NwxR3dpL5kCTDLiacUoE74Xb3yI61J3QPJLWuOLbVC8OYZH1kwKKbTt16ub
	 0rCAofXvgETNE79SRYwOvQctGC7Y98Tq6L/hPa9EpiWm/nGkRzciFTvxBLg4HyDAoZOAp
	 PZBKndFUILdAuNh91p9Xki/1rNUnDu4uxoi0f4KeLY7gmd89u6AiKuGwsvl1IAe8jF864
	 FxE8wbmwppFwCYhjjnoXeGq0QzteNv4XrbDbQt1rX0XWW8zfInpK4XmUH9LduDH64FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=sNk1UvWK86XbBtHj998vD2HbENTvlpQ/tf3Z86wzFYs=;
	b=Nxh41rW0CTO9zSZJTO+wZbbcArGcZnP3MmGze31+nHbWCp8io+Ng7+mTdoJBhRGvPngE
	 D8zzKuhlOl2NjQdk2/6L+ljfm5CJhAwLXGqsVjvKyPdJ0Yk3XUdM3F3ilGNCvePMBNqpK
	 Cf6suy8SWx1u2DluU8ljpjPTbLPPsPWOvvuaeT26Bu8KZN0mp7nck9NvF+6AlaubephD8
	 JRdwKitCOYq9NP/0XV2FYsNWQ2NJUm3v8Gmmc9InmJa7y6BozNwYuw+uRxoNt5tg8+9Yp
	 pNNVj8/FUea007gVdvSZiHJXF+W30xw/swZlkbU9L583i+UBq10Za0eADsZoQPkRp3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gBMTJk/A";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283E0606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 07:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 283E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBMTJk/A
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so1146778b3a.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 23:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578622; x=1798183422; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNk1UvWK86XbBtHj998vD2HbENTvlpQ/tf3Z86wzFYs=;
        b=gBMTJk/A4b7YRm1JMOv2wY4ezB96CjtjipAOWYL6xqlyf7lSFVpj1z8Mqr4ZarJUia
         NA/qlsMQKNu1LvYF7xX9DCsPp88PDf2k85Pu+nmFnwybrRI1iCiHLi0zFor7aF4eTptQ
         g2b00FB6tTmUwDAtiH9Idl3wAL7qKY8j6V7t4ePGkNcM3S2DHlZUbFkDjE0Um9nLO6fE
         ZhxGwE2xCv/+SqwKGHOVrQARYJY3WY1l2dHHNEN1V+qh1A3cWY4HHA5H1jTgLL+Rl+b8
         +2V/pR1zRqHkMh4A/ipM69p3j0PZ16tBH+TV66CWTaGYUCF91NXMk0ShtsbZ4N+K6IBQ
         G/mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578622; x=1798183422;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNk1UvWK86XbBtHj998vD2HbENTvlpQ/tf3Z86wzFYs=;
        b=QjUi5hy/ruJLw2IMsR+d+wLyR35/0ybB7ukdnsSc33jYYz97tMnbQ4Qbhbwt8o7tDB
         tepAVlH3tH/2j5CzI9AmKOPMRnYR3QLy9QrfzYHFxzDOdh2vlh/lh58z+7AHLkSHxAzT
         p5kFALJBHXtqfuiKb6sx7q9kUjAEaw2R/apCi1okbVeYNF+7TaQyzbxg0kTSPTMDe9Fz
         bBnA1J3erCj2t75Y2Bqtf1Bt5z71NF96XwDiRrJjhxaDn82hPLEhmmmB+StNt4GdakKQ
         OucO+icM6M0rYtT43qDawUiKqzBsZ7uLPQSldaTJI1/bY8/y76qpZAzp9JKWeNCWEizV
         4fWQ==
X-Forwarded-Encrypted: i=1; AL+hErH1Ib/WrOY0wV2w50oZpRFY2/bLv+jNySsFr4j7gpk91qUDKBLcFJjhg6rDim1qFDRoAlljg65SpjTyOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFaMhw5j1HUS4m0nKMN+HJfLXMm/Kt3ByJVuKjqY7BFxeG+1oAe
	n/Zv0L+856nYK7vVYl6QQd5W8Sc4gjie7f6eKjIUX/2GqAHZ3w41nesK
X-Gm-Gg: AZFdTZeow4mRTPZDvFuXxftROEQUpOAVfcWmO/tKyia/rNykvENDNoo8+NFf0+TaSRV
	7Jwq5ugSHkmwN7GTDrb3nB/lDKWaxfGaD28DNhW++Szyb+F4bjBQdGmmD7Uh1bvR8L4jnqIBiwW
	gW+BuV9vK9XqeH4wBFoRRhHCD53NYx6lFUEvRK6/55fbRb8vv9MdL0sEQlH8j7PXfquo/aud9Hc
	MxbrNETx53IYAzgtAcLfn27E5EanrrBJpPdmcsTElNN5gJ/hydilnW1tZWHs5174c0Xu8z42wA6
	3UDvIFOstLVvbtYktxJ5YK3ckgGj4S56KIRMyMM0BvPkVHukOk4dVCsFDvK/ERgnUDnLnLm/6an
	8qoaXHJ5ppfKBEzl39jCsjXK71H/5fL221L9To429/l/XKdtiCRmO4H8iMkLF8yPUrCGCHlAp10
	aLcy1Cf9WkAfCNw7IQi6b1q5Y7KtZaYmg24C/MuzNaCAhlL9hV2/47kFByfq4d3TZiafrdIYaXY
	ucJYqBzPIQNkn9g8AgUpKQGZuYWcqm8SQe3/Y16kCvtGT2UytnhBRNrCtHj/aq2iRNnirqUax6L
	71PMnHgLy7RKAlsnF46HRNn3BQMJzsuWMaxbNNjHV/Y3NOccCZ9GLORBDZPNn+w1Gvhb6ypTqCa
	AQvDFc7QyQrHU7+RxhO/x3fmxpBvwA1RwORoT6u3CSQ/QwQ==
X-Received: by 2002:a05:6a00:3496:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8f22c5da38emr1112583b3a.47.1797578622406;
        Thu, 17 Dec 2026 23:23:42 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f227b332fcsm1379591b3a.20.2026.12.17.23.23.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:23:41 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Heiko Stuebner <heiko@sntech.de>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, Jonas Karlman <jonas@kwiboo.se>,
 Sven Pueschel <s.pueschel@pengutronix.de>,
 Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Weihong Guan <weihong.guan@gmail.com>,
 Lukas Splavec <lukas.splavec@puresig.cz>,
 Arun Iyengar <aiyengar1990@gmail.com>, kernel@collabora.com,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 6/6] media: rkvdec: Add multicore support
In-Reply-To: <20261211-rkvdec-multicore-v3-6-4046795546a1@collabora.com>
References: <20261211-rkvdec-multicore-v3-6-4046795546a1@collabora.com>
Date: Fri, 18 Dec 2026 15:23:35 +0800
Message-ID: <179757861528.3168229.10750741338475253340@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Detlev,

On Fri, Dec 11, 2026 at 09:26:11AM -0500, Detlev Casanova wrote:
>  static void rkvdec_unbind(struct device *dev)
>  {
>  	struct rkvdec_dev *rkvdec = dev_get_drvdata(dev);
> +	int i;
>  
> -	cancel_delayed_work_sync(&rkvdec->main_core->watchdog_work);
> +	for (i = 0; i < rkvdec->core_count; i++)
> +		cancel_delayed_work_sync(&rkvdec->cores[i]->watchdog_work);
>  
>  	rkvdec_v4l2_cleanup(rkvdec);
>  
> -	rkvdec_free_rcb(rkvdec, rkvdec->main_core);
> +	for (i = 0; i < rkvdec->core_count; i++)
> +		rkvdec_free_rcb(rkvdec, rkvdec->cores[i]);
>  
>  	component_unbind_all(dev, NULL);
>  }

One teardown ordering question on rkvdec_unbind() (also present in
patch 4/6 for main_core): cancel_delayed_work_sync() runs before
rkvdec_v4l2_cleanup(rkvdec).

Is anything preventing an already queued or newly scheduled m2m job
from running rkvdec_device_run() -> rkvdec_schedule_watchdog() and
re-arming core->watchdog_work after cancel_delayed_work_sync() returns,
before rkvdec_v4l2_cleanup() stops the V4L2/media side?

Francesco Saverio Pavone recently looked at this ordering on the
single-core driver in v6 [1], splitting rkvdec_v4l2_cleanup() so that
new requests and m2m jobs are stopped/suspended (taking
mdev.req_queue_mutex as well, since video_unregister_device() alone may
not stop already-open media requests from being queued) before
cancelling watchdog_work and disabling the IRQ.

For the IRQ side in multicore: as Weihong Guan noted on Hao Jiang's
single-core IRQ patch [2], the multicore rkvdec_irq_handler() reads
core->curr_ctx rather than v4l2_m2m_get_curr_priv(rkvdec->m2m_dev), so
the single-core reproducer does not directly apply here.  Also,
media-next now passes rkvdec rather than ctx into
variant->ops->irq_handler() so hardware IRQ status is handled even when
there is no active context.  When rebasing v4 onto media-next, it may
be worth checking the synchronization between core IRQs, core->curr_ctx
teardown, and rkvdec_v4l2_cleanup() -> v4l2_m2m_release(), since an
in-flight job completion still reaches rkvdec->m2m_dev via
rkvdec_job_finish().

If this needs tightening in v4, a teardown sequence along the lines of:
  1. stop new V4L2/media requests and wait for / suspend active m2m jobs
  2. cancel watchdog_work across all cores
  3. disable/sync core IRQs (aligned with the media-next IRQ handler
     status-ack behavior)
  4. call v4l2_m2m_release(), free RCBs, and component_unbind_all()
would align the multicore unbind path with the single-core discussion.

[1] https://lore.kernel.org/r/20261208095342.67877-2-pavone.lawyer@gmail.com
[2] https://lore.kernel.org/r/20261212092614.2751849-1-haojiang@stu.pku.edu.cn

(Note: based on code reading only; not tested on Rockchip hardware.)

Regards,
Yaohan Li

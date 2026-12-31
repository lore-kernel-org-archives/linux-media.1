Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704597;
	b=UInsAz62hLIusYdRLzafPL5/Nuqsf8lUc2ej2XNR4e6+f/Caf1DewCtQsUEXgMf8cUYX
	 8/39P5HCMtWX5WdPzwE+w37o9tZwQSk4mpBKUUghOlK2ZhubeMmD9u03chTekUO+ag8Da
	 EaoMncP3d7W2JIYyN7JQgBsNM3w7ON6r7op/Vs06OCZRLHtnDQAYZCoMIh0cFgZIdSkKe
	 xl/Tq8vmXtf45xTrNJQ7z2vV5sZJdeMLeEHM49BeGN7TcUGGK7dc0dQ7cA76qR6ij1yNo
	 c21TLdRu0A1Kwn+jUEtCP52yuoZ6BUmWPOG+BE6Xijf4l/G03DC1Y8UvqYZDYJ8BOpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704597;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=YQ7YAAvV6xo7YxO4qz0eeyZ/T7aUV9TtuX49S7oWZdU=;
	b=DYrElJMQLyLRlQ1cQgmaGioqf7pVqpUJ6lerBZLmv10BGIrIbm2kM+79huV20Dq4Q0sQ
	 rT/sxCjOqgD11I6ijxGPWWVm/zhGsBQHmjDdzhZMyUY/68XHK7HvnE84ahr+yMOp1gw+X
	 znJQ4OVdaPvP1vQw4HgKlCBwWX97BTYe3awNTIM4m6cEkE45DXX+UMk12GZg+DVlo/FVC
	 wITFcDso5LxUhmTj3NwmNlaQ7OIb1GwqhuZUR51Yr5PDGJIWd5uvMrQS+9XqtT4MX4USW
	 a04phVnBzj+uM8BWUU6yZ5Hlt79MLxlYmfR0TMPzyqMaO3ojsObLb8Oh/CCogDxRqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="Egoq3/Jj";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (unknown [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB25606A31F
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 08:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Egoq3/Jj
Received: from ideasonboard.com (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 68F75593;
	Thu, 31 Dec 2026 09:06:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798704407;
	bh=v1PKe4RYKfqWbFvoAmsVaEsUi8dP6JSAUP+oN4IUoS8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Egoq3/Jj0LA1kQfVv+cxmWNgSNRZaxCTfl8gbWkbD9oJwmT49MYbH4EImChwI7xaH
	 Jxm3FgMYqbkNBQuGAMBd/3oMdaw0SWQMqfNax2EZGcw7hL7kq/puAxtt57w1rEGapK
	 5rVaE2hHTnAX1Fa1zDevVxYAhw1MKbGWnZHGW8to=
Date: Thu, 31 Dec 2026 09:09:44 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: Tomasz Figa <tfiga@chromium.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Dafna Hirschfeld <dafna@fastmail.com>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Heiko Stuebner <heiko@sntech.de>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 01/16] media: videobuf2: Set start_streaming_called
 after it's called
Message-ID: <azYNTniwz6Cw-RV3@zed>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
 <20261217-rkisp1-suspend-and-resume-v2-1-bcabd822c335@ideasonboard.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-1-bcabd822c335@ideasonboard.com>

Hi Dan

On Thu, Dec 17, 2026 at 09:41:25PM +0000, Daniel Scally wrote:
> Currently videobuf2 sets start_streaming_called immediately before it
> actually calls that operation in the queue's driver. We want to be
> able to check in a runtime_resume callback whether a queue is already
> streaming or not, but most .start_streaming() operations will call
> pm_runtime_resume() themselves to guarantee that the hardware is
> active. Setting start_streaming_called before it is actually called

I'm a bit confused here.

I thought this series is about system suspend/resume handling.
But here you seem to suggest that you're handling system resume
through the runtime_resume handler.

Looking ahead in the series I see

static const struct dev_pm_ops rkisp1_pm_ops = {
	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
	RUNTIME_PM_OPS(rkisp1_runtime_suspend, rkisp1_runtime_resume, NULL)
};

If you need special actions in system_resume, wouldn't it be better to
introduce a system_resume/suspend handler instead of using the
pm_runtime_force_ helpers ?

> therefore means we can't use vb2_start_streaming_called() to make
> that check.
>
> Instead, set start_streaming_called = 1 after actually calling the
> operation, and only if it's successful.
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> Changes in v2:
>
> 	- None
> ---
>  drivers/media/common/videobuf2/videobuf2-core.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
> index b0a6084f175733ddd0d8d399538f949266c8966d..cb4b5e818553a8007d000147843778e72d3753e7 100644
> --- a/drivers/media/common/videobuf2/videobuf2-core.c
> +++ b/drivers/media/common/videobuf2/videobuf2-core.c
> @@ -1779,11 +1779,12 @@ static int vb2_start_streaming(struct vb2_queue *q)
>  		__enqueue_in_driver(vb);
>
>  	/* Tell the driver to start streaming */
> -	q->start_streaming_called = 1;
>  	ret = call_qop(q, start_streaming, q,
>  		       atomic_read(&q->owned_by_drv_count));
> -	if (!ret)
> +	if (!ret) {
> +		q->start_streaming_called = 1;
>  		return 0;
> +	}
>
>  	q->start_streaming_called = 0;
>
>
> --
> 2.43.0
>
>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704860;
	b=2NhsZsqln97iAv1NdETf6aEyJA0OuZVQHmO0HXLT4cQEGM38QjXWVeaNE3yWF7nFXXV8
	 VUPHKfFUg75mSqYwR9GdWlCmezm2hVLt84870R7ns8UHSS9YW+GzHQgYcqJf4EMCnxk9I
	 la/R0+R5tyMGrgdK+p/RalMkKtY7B6eqnwXQCtk/L+vrW6Hu534xn9T82LMq0eGecZZB7
	 3OvW996HupdOw50aC2U6LJwzSEKFa50aRAAebP1UpTC607mkKoFq1OxNO2nMvPjuTg4dF
	 KuD3Vezo9YxWp4lhjBnY3BYuT1wAm7xpBsZZ/6BvM6JPEkzONYr+Bh7cAwYKBWzQBBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704860;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=+EOCE1hwKzD3aYj3oW5/wqDE9IhZg2xZds1sfXmGExg=;
	b=eisqxVSQ4L6rJjIf5pzre5WQTztGQgh8425ZtTdPlBY8Y6A+zTRBOKGER2jOKeeQ3ltZ
	 vf9Pc8/De6Ayxd2FlHFrFONtATKW6ck6bjBbokM+/3tEMWlCQpk6+ahhF6xxrXClxmV7k
	 h2mwzE+7PhzznXtJv4QfGsyXC/zkZbRMxueiBTeHJ/IrtkZNkssFrhot0iWlwzGpcWRdC
	 U+u6BDp7rCb6KcOlbj8YuHIBitROGix6fVKe/TljFRVv4cRx4J1ZDmVwr31LQmRkOu/pC
	 hNQ6icU/ImL9zkhvErhJVHLBFETK4I2TuRr8sxtIfKbOkEd2DhQr/BtlwXi8SUy73lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=jB+wWGW5;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (unknown [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3356606A6A1
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 08:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3356606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=jB+wWGW5
Received: from ideasonboard.com (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id C31C9E91;
	Thu, 31 Dec 2026 09:11:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798704675;
	bh=uFCOJbzVk68/oXIfsad8UH0Qe9dHNAa8FlU3UrhvQk4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jB+wWGW5g+9wApmlu5VKgHMGqNEfXSRWGQ3cdZUkYgfeWFBHwCuDErZtghIMfKmLu
	 oV5B1EfLKovZG00BIYXqF/m7+VdNshSS8Kzd6bEEAbZhJZI1UkjWEtYUyDR2+HEnKF
	 Ss0VBQs2piTixs0cLPe7IDxIWqtAOHLMhh4ND07c=
Date: Thu, 31 Dec 2026 09:14:12 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: Tomasz Figa <tfiga@chromium.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Dafna Hirschfeld <dafna@fastmail.com>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Heiko Stuebner <heiko@sntech.de>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 02/16] media: v4l2-device: Add struct v4l2_device.flags
Message-ID: <azYOYIwLkPR4mpvm@zed>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
 <20261217-rkisp1-suspend-and-resume-v2-2-bcabd822c335@ideasonboard.com>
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
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-2-bcabd822c335@ideasonboard.com>

Hi Dan

On Thu, Dec 17, 2026 at 09:41:26PM +0000, Daniel Scally wrote:
> Add a flags field to struct v4l2_device, along with a single flag

Why on the v4l2_device ? A single v4l2_device might be the parent of
multiple video_devices and subdevices, doesn't it ? They're not
guaranteed to have the same "direction".

What have I missed ?

> value that is designed to tell v4l2-async in which direction data
> flows for this v4l2 device so that it knows how to set up device
> links between subdevices connected using the async APIs.
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> Changes in v2:
>
> 	- Substituted "OUTPUT" for "PRODUCER" and "INPUT" for
> 	  "CONSUMER"
> ---
>  include/media/v4l2-device.h | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/include/media/v4l2-device.h b/include/media/v4l2-device.h
> index 25f69b1b8db03d077f7570471d5c6910fcafe110..a8873ecd90ad5ddc1134fcfedee543d6b19f4698 100644
> --- a/include/media/v4l2-device.h
> +++ b/include/media/v4l2-device.h
> @@ -15,6 +15,12 @@
>
>  struct v4l2_ctrl_handler;
>
> +/*
> + * Set this flag if this V4L2 device is primarily a consumer rather than a
> + * producer of data.
> + */
> +#define V4L2_DEVICE_FL_IS_CONSUMER			BIT(0)
> +
>  /**
>   * struct v4l2_device - main struct to for V4L2 device drivers
>   *
> @@ -30,6 +36,9 @@ struct v4l2_ctrl_handler;
>   * @ref: Keep track of the references to this struct.
>   * @release: Release function that is called when the ref count
>   *	goes to 0.
> + * @flags: device flags. Can be:
> + *   %V4L2_DEVICE_FL_IS_CONSUMER - Set this flag if this V4L2 device is mainly
> + *   a consumer rather than producer of data.
>   *
>   * Each instance of a V4L2 device should create the v4l2_device struct,
>   * either stand-alone or embedded in a larger struct.
> @@ -54,6 +63,7 @@ struct v4l2_device {
>  	struct v4l2_prio_state prio;
>  	struct kref ref;
>  	void (*release)(struct v4l2_device *v4l2_dev);
> +	u32 flags;
>  };
>
>  /**
>
> --
> 2.43.0
>
>

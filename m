Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796050988;
	b=snPMsxXWHQZLwnTXJLIArpcR/sx57n54w0f7ycPNAqjigLVB3lBSQhsm+40iGjYalaFO
	 3rC28h9wYdpXD+S98l3Qf+E2Mze5t/jOFpaMjOQUeHRTsanSX0NGYWwDQMtKbIKWHny/L
	 Or01q/Ewf6LH4jGreiKNB6tW4X3wEbSnkLurqzACKxSPCIw7NIQfB00X3y1k9dAwZ1a2B
	 UtKMLXbell5d8CfxhhVX4dCdmGQkWLJsdic54qX4jhUANZjyhSxl4jPzUTW3b84itPoGM
	 dV9edQLfxu1IGU4q2W8v1XJ/OY1byCHKPQ1h4pgPhHqVWZANIiarSDFerGryqaOV3fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
	b=niEcstejYmPLAiC6P+vUe6J38MbaotrGb7A4zb1EP94nTxsnYNwdVhFG4aSGE09lMrLQ
	 rBr3aV0C3DYkCEntpWSLtrH0E7bbWX/hJ6R3s9ssbJrPVmyYbIRBfTO+1DQJtI9boxJj2
	 laL25DLGMyfZ2HizoB5tDdJJ99F0/tvirQQ5SkNUvfF8ZbON5Kf/c4/8R9xLEI9FmOQPN
	 xIPd0u/fMunK6i+C/gzSZ/fqx+CrjEgiE+5NEIQPFJMfqlKUOFK2lUOQ/v0j998sj5F6D
	 WSsVAAOmZvMUpQiN9INtlu8ZUAadB9JnddGFAZdIsBr4xWrTDCL00msB/c7OiAl/WLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nlc312wu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F44606A333
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 15:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F44606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nlc312wu
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-483a66818edso5390838fac.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 07:03:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050986; cv=none;
        d=google.com; s=arc-20260327;
        b=f+fihW6XM7YFp6cXUvKa7+7XBqSb9GstdFnEigI//a8tXuM1w92sAaVVLS2aMqHcVo
         jnRb0wAevCpQoe/Ba4F4Bv2Ge2U8Y43EWSI/ETScyCHdOdEwWopGtFbwR2pyc1YGJz4N
         2d5n6KBP+NBpACRdx30pmNV1tWF3MKmFS9Ku7VH9uipW58jNiGAVHV5W4I/1cXa7sOGv
         MK8VCIEf7cVNHSrO5PcefP1Aj1wyvGG3+gdD8DydV6gNp5ObDgSEOj+awbhA8cn9eBT9
         6hlYLGKhIl0T7hzYFP24IHn9qnM6otSGvgKE7wUJsB574Amyw87iaw7ZbA4b2IpBV3Ex
         hUGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
        fh=FDWZc08y6mi3N/lj7hAd+x2K8IfjDIolh9z2hXIrOSQ=;
        b=ZwaqrJ9Ur9JOlN6/2L/t736lKL0VPIpB0rVBHBwqTcSyPbCSQYpBf3vWy93ma9J0Mu
         1E/a8eHy03gE8J/SBxzbfB1vC5aUgq6rcVIzOg4HwDevANjicqtmiVQxaRkVRIQY5l/J
         mKYGmLUbrS/5YATy+7O0+Z0LpExEWBoQz4gFMdOpL2QXv4ibNP8l4ahaszXElQa+HUCo
         OI4NqrpxoywVtaWnl+9ikiutqarZXS+D0I4uCvcFJY9mvnN1vXpP7SMz3jDZPS7Bnlyw
         sOB7aAWPjF7gV+ZxRQEcF7LMFususKq/gvsSJ5xiuGnmXtP8yKI0GS4/WMgVbwon3RRJ
         5zbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050986; x=1796655786; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
        b=Nlc312wu1tOzJKkNC3EsLIAt5OGKRmjL8s8ZGi1TZ/fagoTg640Wodjw2/UPD8fkPt
         WyeX4ax7H5cKxVB7PrlQz0ql6HFT1yOds1JFUuSVrPMOMlAk6IvgcPi9YuVk+F76DQgJ
         hS3Zxn2il1b68sauClOubPuzvmd2I8efP0CEp+xizEggb9hUr8KR2aW2Ghwp2mBt+X+k
         VQflSrYX6AMsGWsWD7GnkEpwwgksfkgMdcZERnIllF78qhIl81sSJNuqVuJq1i22mJ1a
         /hSaqSqo9VrsYftXtIQDWyu2BVJVqFfxahfFYXvZthID9XQkraVp5fairWPPqr/pHni1
         qbTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050986; x=1796655786;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
        b=PV9b8oqIQsnRS/lr+i0YEDtu7X/6plElDYR4NqL0hC68XHzrsj4kM+MYWkhsqZ4Ux3
         9bT+tC0Dqppyao4pYiNFQnAsl4RmRBKDj+VACp9eZ+3ilJ8DcF43TfkckrNrLOs0mvK6
         +1IJ8zhP8jmFRdMmLNPNuigiCFsEKRAwFK8kHY4KJCLm+j+RqN50MxL70ESkUYeItfaC
         MPhb3fLEKBrBdhpBJCZ+3sC3ZImuHkKkSAJ9I5HciRB+Y9upPBo36/ZB4vPjGrdCQq3A
         2L8SsOjPI3fSaLyuKekLiEzHqv1Yq8QYR3zfJDkFZ7JStQJOq+nM3Qkln/fLZvZhERhV
         F22w==
X-Gm-Message-State: APuU4Z+FGDE9+sgO8pLKKZGCEDmZHnQZkxPYk1ExGozQq13kjaun2QcS
	fFEtpx7V5nHEQlkas4k60WZHazmuCWuJuhBSlr40bF5sErVtXsauuF3ETu44LFVsF9gGIy7Ycg9
	pv8/1jBwJm22zLdUDWYTmDRLTD32+1uk=
X-Gm-Gg: AZFdTZceYpdDJw2KzenAiBQP2g+e0Rp6jFLWg2nlWopRNL9h0IYaOs2Q1GtFjAH38rX
	emJwPIddOGO/SpOzABURp4EvKok7Y5g09TrKh73zJclV3Zpfh+kT8ZQb3hIYC2m3L0bSJKwpVFt
	JZGP3W8Wke5OKkGi4coarDos6sxINBwjDS8XCVRFzS2Iu2CTlPrMfvOwvQYbk2zlpYGhdegh8I8
	rPhhDzhC99I1loTrMAeWP6OqiKFn+wIhyTZsStzI/c5FwpZ8Psyn99JV3ACSp1F6u/L0pnRb/RR
	ZSwrsH42Pz1JguNXTEanLkaDEdbUFt8Yt4YV8EOFMRUDGAwlD1TjaVA7KxsI+0QwE829B21juyX
	1D1eqd+Qftph/XtqTK+AnfC+K7h+/T91tYpJrg9gCmOKZw71EPzSV8kdjsL86gnWDfsuu/5IMBT
	a2a6xNhkehFVPnG/0MThSWOpLN2lzPc50=
X-Received: by 2002:a05:6870:b0d6:b0:4ad:8667:442f with SMTP id
 586e51a60fabf-4bc8289cfebmr30060725fac.25.1796050973892; Mon, 30 Nov 2026
 07:02:53 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1785338381.git.sean@mess.org> <1178dae8744431b7adf8cc92dfb42270cd56b700.1785338381.git.sean@mess.org>
In-Reply-To: <1178dae8744431b7adf8cc92dfb42270cd56b700.1785338381.git.sean@mess.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 23:02:17 +0800
X-Gm-Features: Aa3M54ootCAeSJnU0NulYHssNP60mMH64qynfWU-oum9kjNiOT0lK71LsNSVq2U
Message-ID: <CABOQOSWde4BJ4std=4ULmOwOPoDnGLrCHE=-_6=67c8J7pj4nw@mail.gmail.com>
Subject: Re: [PATCH v5 13/15] media: rc: Fix race condition during rc_register_device()
To: Sean Young <sean@mess.org>
Cc: linux-media@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

I had realised I did not include a good explanation for my other patch
at https://lore.kernel.org/linux-media/20261130145937.933260-1-hjf3108@gmail.com/,
so here it is:

On Tue, 24 Nov 2026 at 19:46, Sean Young <sean@mess.org> wrote:
>
> Device drivers can call ir_raw_event_store() or ir_raw_event_handle()
> right after rc_allocate_device(). This means that while
> rc_register_device() is being called, those functions can be called
> from e.g. interrupt handlers.
>
> Currently dev->raw is being allocated and populated by
> ir_raw_event_prepare() which is called from rc_register_device(). This
> is not done in a safe way, e.g. dev->raw is being set before the
> raw members are populated.
>
> Call ir_raw_event_prepare() from rc_allocate_device() instead.
>
> Fixes: a3572c34da8d ("V4L/DVB: ir-core: Add logic to decode IR protocols at the IR core")
> Signed-off-by: Sean Young <sean@mess.org>
> Cc: stable@vger.kernel.org
> ---
>  drivers/media/rc/rc-ir-raw.c | 20 +-------------------
>  drivers/media/rc/rc-main.c   | 19 +++++++++++--------
>  2 files changed, 12 insertions(+), 27 deletions(-)
>
> diff --git a/drivers/media/rc/rc-ir-raw.c b/drivers/media/rc/rc-ir-raw.c
> index ba24c2f22d39..46c50f423798 100644
> --- a/drivers/media/rc/rc-ir-raw.c
> +++ b/drivers/media/rc/rc-ir-raw.c
> @@ -71,9 +71,6 @@ static int ir_raw_event_thread(void *data)
>   */
>  int ir_raw_event_store(struct rc_dev *dev, struct ir_raw_event *ev)
>  {
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         dev_dbg(&dev->dev, "sample: (%05dus %s)\n",
>                 ev->duration, TO_STR(ev->pulse));
>
> @@ -102,9 +99,6 @@ int ir_raw_event_store_edge(struct rc_dev *dev, bool pulse)
>         ktime_t                 now;
>         struct ir_raw_event     ev = {};
>
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         now = ktime_get();
>         ev.duration = ktime_to_us(ktime_sub(now, dev->raw->last_event));
>         ev.pulse = !pulse;
> @@ -129,9 +123,6 @@ int ir_raw_event_store_with_timeout(struct rc_dev *dev, struct ir_raw_event *ev)
>         ktime_t         now;
>         int             rc = 0;
>
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         now = ktime_get();
>
>         spin_lock(&dev->raw->edge_spinlock);
> @@ -166,9 +157,6 @@ EXPORT_SYMBOL_GPL(ir_raw_event_store_with_timeout);
>   */
>  int ir_raw_event_store_with_filter(struct rc_dev *dev, struct ir_raw_event *ev)
>  {
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         /* Ignore spaces in idle mode */
>         if (dev->idle && !ev->pulse)
>                 return 0;
> @@ -200,9 +188,6 @@ EXPORT_SYMBOL_GPL(ir_raw_event_store_with_filter);
>   */
>  void ir_raw_event_set_idle(struct rc_dev *dev, bool idle)
>  {
> -       if (!dev->raw)
> -               return;
> -
>         dev_dbg(&dev->dev, "%s idle mode\n", idle ? "enter" : "leave");
>
>         if (idle) {
> @@ -226,7 +211,7 @@ EXPORT_SYMBOL_GPL(ir_raw_event_set_idle);
>   */
>  void ir_raw_event_handle(struct rc_dev *dev)
>  {
> -       if (!dev->raw || !dev->raw->thread)
> +       if (!dev->raw->thread)
>                 return;
>
>         wake_up_process(dev->raw->thread);
> @@ -612,9 +597,6 @@ EXPORT_SYMBOL(ir_raw_encode_carrier);
>   */
>  int ir_raw_event_prepare(struct rc_dev *dev)
>  {
> -       if (!dev)
> -               return -EINVAL;
> -
>         dev->raw = kzalloc_obj(*dev->raw);
>         if (!dev->raw)
>                 return -ENOMEM;
> diff --git a/drivers/media/rc/rc-main.c b/drivers/media/rc/rc-main.c
> index dda3479ea3ad..d93e98189c1a 100644
> --- a/drivers/media/rc/rc-main.c
> +++ b/drivers/media/rc/rc-main.c
> @@ -1701,14 +1701,24 @@ static const struct device_type rc_dev_type = {
>  struct rc_dev *rc_allocate_device(enum rc_driver_type type)
>  {
>         struct rc_dev *dev;
> +       int ret;
>
>         dev = kzalloc_obj(*dev);
>         if (!dev)
>                 return NULL;
>
> +       if (type == RC_DRIVER_IR_RAW) {
> +               ret = ir_raw_event_prepare(dev);
> +               if (ret < 0) {
> +                       kfree(dev);
> +                       return NULL;
> +               }
> +       }
> +
This breaks dvb-usb rc handling, mainly around how
dev->change_protocol is written.
For example, in rtl2832u_get_rc_config, it does not set
change_protocol, so d->rc.change_protocol is NULL

Before:
- rc_allocate_device(): does not change dev->change_protocol
- dvb-usb setup: sets it to d->rc.change_protocol (which is NULL)
- rc_register_device(): calls ir_raw_event_prepare() which sets it

After:
- rc_allocate_device(): calls ir_raw_event_prepare() which sets it
- dvb-usb setup: sets it to d->rc.change_protocol (which is NULL)
- rc_register_device(): does not change dev->change_protocol
the result is that dev->change_protocol is NULL and no IR protocols work.


>         if (type != RC_DRIVER_IR_RAW_TX) {
>                 dev->input_dev = input_allocate_device();
>                 if (!dev->input_dev) {
> +                       ir_raw_event_free(dev);
>                         kfree(dev);
>                         return NULL;
>                 }
> @@ -1724,6 +1734,7 @@ struct rc_dev *rc_allocate_device(enum rc_driver_type type)
>                 spin_lock_init(&dev->rc_map.lock);
>                 spin_lock_init(&dev->keylock);
>         }
> +
>         mutex_init(&dev->lock);
>
>         dev->dev.type = &rc_dev_type;
> @@ -1917,12 +1928,6 @@ int rc_register_device(struct rc_dev *dev)
>                 dev->sysfs_groups[attr++] = &rc_dev_wakeup_filter_attr_grp;
>         dev->sysfs_groups[attr++] = NULL;
>
> -       if (dev->driver_type == RC_DRIVER_IR_RAW) {
> -               rc = ir_raw_event_prepare(dev);
> -               if (rc < 0)
> -                       goto out_minor;
> -       }
> -
>         if (dev->driver_type != RC_DRIVER_IR_RAW_TX) {
>                 rc = rc_prepare_rx_device(dev);
>                 if (rc)
> @@ -1979,8 +1984,6 @@ int rc_register_device(struct rc_dev *dev)
>  out_rx_free:
>         ir_free_table(&dev->rc_map);
>  out_raw:
> -       ir_raw_event_free(dev);
> -out_minor:
>         ida_free(&rc_ida, minor);
>         return rc;
>  }
> --
> 2.55.0
>
>

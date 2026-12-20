Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764910;
	b=B+UV/Qt0wSVish0A20ZsZ6NLBBckSax6lEjj8RWVDu/iNmM85Ms4XyoMaiu71PhnXXd8
	 8cM1/Jyn82NMORZ98b/62epq3yAkpL+EP4t9gmuVKoDhd/gBvVt08+eZZZqNncydV833p
	 w6gmmmFaYFmkxLpSyBRAN2d3GPhzOwefz9jj1L4ORHx/JrXgeILKeYFwg3MESt6vVvyT/
	 plgNBtcS3MjNSl6+i85gXEgKKIXEYuznSqpSoVri2kmlgOJQ72BaGfaZcg6C3SGE2Bokq
	 4JCiouByuUYGS6uSTtfEK7QOGAXWH3wx0pWeySy9uyjspLlXhqN3h/zchIhOMh1sM2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=;
	b=cEUNNIBrG7wsIUYgMT9x+IFm/3x2wuoNCyHvm4x8Ro19YOV/N8YpT5zAPJyQHlfJHVer
	 HhMVFU3LQhZbn/759w/TksWgtYKJlZDf8Vonu/MDnka8/FuXlQ+rpyFmP7ZyQ3SexhcAJ
	 oe9xktrb+arSUeOGMRotCpdnY2nYN9jBgrqAcVjDO9QDfIqJuSHZ08rGVpfBvg0VfBvAY
	 xJrc5KiMK+XNJtg6zObCwcVXm0+HliAhiqua1oV1fWeCUad3/2HIOTvvKAiN+Qz2pufIL
	 APSL4pUUL9Jbbt56N8EZqnIWFbqxQB+g21w1UAag139xmIRZMTGad4f0IcAHRmuDsNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ik3oHmnu;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4785E606A31A
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 11:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4785E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ik3oHmnu
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1738139a12.2
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 03:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764908; x=1798369708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=;
        b=Ik3oHmnu8LLdbmFBakbSa+Q5MKnr4SXVfoKR2I8gcYNsvpPLTsjD6Q6FqECbWFBN/S
         iwr+qCTaZshlVR8NKxKoXpDw4yz2PZ9aOx8YAq5FrJNYOzQ4IQV0PpeqI7Sml8yXOj5k
         43yeQYr26BjIJ+g5+sY1fCiAkoAHlKA2T1Hbr7xPcswlNr3Jc2Lu50/vRo4IoeoFG41O
         zAxcnrT4ottvCH8cKhhp3SsYEv84cxYmp8DJJnjtIbq9vjOiVh143itbSxJjAII2SG2K
         DTFrIY4W4ialpV+trRelx81Fq+FxZK8Ns70GYj/lAk8Yb9677Sq/QgF2Y9fZroqkd75d
         NuaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764908; x=1798369708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=;
        b=mm83kaKdFgykPB18tRKiDnkoyFUCh5DmPLT6VrPPTt1g4MSNcyGI096r5PjTaW0M2H
         0hljRflFUCuQzJdj5ZCpgJcfzujKNUQ8Pn71X1B59NX6iBRc99AzvL0eu9G+tU8XV8CW
         tPWfyNeybf6JSFinkFKUwetqHTA3WcCC5SrUdOJ8jtZ3KMLPqXyY7CrJ4pL6JQVJpf9E
         QoHjbuI47LGIBdbJT6MgzXepJCegO+E2T2WjbWcD9YRFx/qUmaSUQdOOYGgmjFqy+Vrt
         9aHcuD7U6waGNuvLVJtCfJL9ftM+o4AHmq+RpQ0RdP8XSCazuspRuCWUSydmTU+aB6/r
         3L7w==
X-Forwarded-Encrypted: i=1; AL+hErEpLpGNy1T1WsrTK2+9NgKcOyoJkiHQbQBAHHXDECfAU4hpI6/bHzJOmRqWwGTtSdw2n51zTq/o+rxlzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4GUam+qvdqS7MeISLyKCDFbYD5HcQXXOFG1kLBtxmUxcnqmxE
	F3eMYWeKU+PLzo1OIvdqZT6RVbJt2ZBMstdlmzuvXkv/kWyvRcc9N9or
X-Gm-Gg: AZFdTZdKwMbA6ebkOuoL0z1Lb3NOUYbcvTNroGDRqRLu/H2MI47BJo9N68yV55jYKAL
	kMyqRrCj+JtX/hzttbzHLnBgroz3UiCkVaYzHqvCGM656fMKrH2HaWN6caRPnHV+6xol8plgS1C
	63N9t83YPgxkfTOIpgO8XTkXN6D7xNIpw6JVPOq6MMf4eNWMOX0+Tht0Vk+yG2D6sRQI8j6PV6c
	14d6AWDb8Tlmum6BZVp0lFi5xderxRSfkX7MpOhsLJSsmItrDlxPBUoxa1EoJT45ZC7L+rgKhtu
	pMd1hlLBsQOznZsfnh8S7HVO8svL6gQSEFe7ycZlVQT4O3Z0YORGiK2dRDPuIjP755hykxARrhW
	rbrWZ6QmWhLy3daAxpcxJPrQIB83DjBo1+0nEMl1w1KHA1IMR4Howc4Ne1LTZoueDzPM2C3YO/s
	0YnxQCXdO7SzQo+TmywYDFtoC7SMyTgXAKr7F6H5cNsJc5yhjkNrTkBO4e3bSdhVaFVv1ewGIqc
	ZM2wFD1jV5H6HUMMsIEUgzBv1fupWdXRyQ7k2TTSnO/6KOAoZVW2s8ykmNwp50nWyCjVgsaI7Sm
	8Sbd7hObkeSM9Lh2TCBoIKGCQfuHjuRQDQ6L9g3wDM+QRs2KfYsH3tvfgo7kS4Q=
X-Received: by 2002:a17:90a:2cf:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3b9b78bd12dmr2096696a91.0.1797764908563;
        Sun, 20 Dec 2026 03:08:28 -0800 (PST)
Received: from localhost ([47.82.67.168])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm3710154a91.10.2026.12.20.03.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:08:27 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: nicolas.dufresne@collabora.com
Cc: tiffany.lin@mediatek.com,
	andrew-ct.chen@mediatek.com,
	yunfei.dong@mediatek.com,
	mchehab@kernel.org,
	hverkuil+cisco@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] media: mediatek: vcodec: fix decoder child device leaks
Date: Sun, 20 Dec 2026 19:08:18 +0800
Message-ID: <20261220110818.47820-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <90a604622a614a2de95820bdc73372a3e1d7fb41.camel@collabora.com>
References: <20260921090808.336112-1-lgs201920130244@gmail.com> <90a604622a614a2de95820bdc73372a3e1d7fb41.camel@collabora.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Nicolas,

On Tue, Sep 29, 2026 at 04:26:54PM -0400, Nicolas Dufresne wrote:
> > @@ -569,6 +571,9 @@ static void mtk_vcodec_dec_remove(struct platform_device *pdev)
> >  {
> >  	struct mtk_vcodec_dec_dev *dev = platform_get_drvdata(pdev);
> >  
> > +	if (dev->vdec_pdata->is_subdev_supported)
> > +		of_platform_depopulate(&pdev->dev);
> > +
> >  	destroy_workqueue(dev->decode_workqueue);
> 
> This was first for a reason, please keep first.

Good point -- queued decode work can still access the child hardware
subdevices until decode_workqueue and core_workqueue are drained.

I have sent a v2 rebased onto current mainline (after commit
ceb6e96122e1) that keeps the destroy_workqueue() calls first:
- in mtk_vcodec_dec_remove(), of_platform_depopulate() now runs after
  the workqueues are destroyed and v4l2_device_unregister() completes,
  paired as the subdev branch alongside pm_runtime_disable();
- in err_reg_cont, of_platform_depopulate() now runs after
  destroy_workqueue(dev->decode_workqueue) as well.

Thanks for the review,
Guangshuo

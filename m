Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507404;
	b=VE6ijqp/9Z7yVDNLhuchdw7SHnfcKauAsZy+Cg7g01PKe7NGtDelRU1DsYsjnQMoh+j3
	 vCJd2X+EzEtIjX99ODcmqNIHJ/lB1l53GFwiNjhRbVq2yCi2fNHAtsVQ0IEAYPspEQJy5
	 XMQeNwEUTyYQO5VtJrwpntNcw6OCqaO5j7HBeDYQpIDS7PqTgwF3NgzwrShX5FRfzKXPC
	 RvSWCdvStjQYYUUFfT8aNDOd40JeIrvcJubqJ4hh3lvmKI2zD1r+3tOd+4Hdi32uv990V
	 y8gSovzPlFuPvqH81am21dg/g8nbYqXCpm9C5cLFPs+I3nFM+GdrJYxo42rAv2yrX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fhqfbKzO1+v3AhPGylMFC65t2xWn0Qr4wvqaeiPpZlY=;
	b=XPgC9vhfXjy0/tm8IXsxQnruakLjwydVSotjDpMY0pfd+pk3+MpM7nHHJutaI5YeTawl
	 djze+d6u0RUE9aJgF9wyQoU+ke7kikce/JJN2pD2Bn+1e0q603v/fmR3x4R8JIYHUGeW4
	 ExfRt7Gm2XgMtG6EC9T8PK2jz3MXYHYDfEJI5hhN69BMTYTTaLRI1QSQ16QuNuM/5p87P
	 /j69dU2QvtxObmeHsH8kx90J+aSeF4O8qyY9HaLjtUjDwMXrAP2182SDxQ8DaQau5jA1m
	 zipRhAAWi7Jl267IMa/MMSB3NYmao+lnxnqNAGrFptwDzjfJKpH4FxoKG2cdv93ozUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwDqXMAJ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A6E606A329
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 11:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A6E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwDqXMAJ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso377440f8f.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 03:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507402; x=1798112202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fhqfbKzO1+v3AhPGylMFC65t2xWn0Qr4wvqaeiPpZlY=;
        b=NwDqXMAJ+FqjedH/KZZXqHMsnCgfavEAvgIqxDiDIMFdB5SZDaqtIZGM/kb0LKjx4H
         EZrKaPpHYW0quYhXqh+SfY89kPIdgfKIHeVrGY77KstnkaZog5IrEFh07b51m5snmaup
         ZIOwAMPmFeJA/tdN5E1BRDrWaIvuV5yax11EKHEpvd9LqLLNoOpnvzKcCyyZgG6mWTcK
         Fqgn1ICT2tjnK2bczZFBxPQgHCKvIshQSl6vT9cKfP7k4JkzeGzxzafU0O5roSXWA8PG
         PYpEHaSLiyLvcvkWFuhdcm3kmBK24Bpumoqnj6fVZQVgMq4WEnQWppT+nMyF5/Q8Xch6
         lkjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507402; x=1798112202;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhqfbKzO1+v3AhPGylMFC65t2xWn0Qr4wvqaeiPpZlY=;
        b=AelJmyU+Occ/Y9JuGrx7Q0Cl9Mp3XLr8aBdU7DeonWkasF6VBytx+WX53SjQgKzShQ
         N3sV7mqc7p+KgNPMLx+vh7skbygCRpLWZ8vEzfiBYm/YJ+4yZ5iHI15Xvv3wifDzrdhO
         jp3nUkVWO5/e2pmyA949vBhtN+o9p+ESeuqtcwy0NaIblIetC3eE++bFHkGq6ZrQaZdp
         PWAOYVdVV9CF5KdhAQXQAwDUC82HRwIoHrbhmMBG/OkK96O2HDzdDUcRC3CzxxqZ3/51
         qB1YZZSWWswDOf2qlynamqbVNGWDn8VAkAwxli7Fy3OL4DajwfN17iVAaEJ1TaglOcBt
         f67A==
X-Forwarded-Encrypted: i=1; AL+hErHtsrlDE+nKdyYK/qVL6HwDosZ2O8yk1BD78p6473uIs7jeCNI+quWek801XGBjgajE62qcNvjeB9KIbg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHu3nmXvv4SJlF5YmwPQH44B7dMbeDZ37l1D6WKFleXiQZYmuKg
	7Oby2BXZ2VRn0CUHbdrcoiWeqSlNBDX6YzZ6XiP4eJNVemzlbAsJQPNC
X-Gm-Gg: AZFdTZeruKrTr+1PZsuFjfcvYHlbqL34fwbFHmWsQ5GmPTWLUw5wGh29chL/upIr2yh
	Vm7wtrAppwQmfxgVnNROuBU9Q6XMPaRrKXkBqJE+G7JqbF66bHDbh8CkGdrRpVcJXZPW2cJ7/4C
	K+gGpDzjb6GPTtyojLB9MexpKhl8wlLWq0kzkQJ//mMdPLOxvFACcBuKO3zy5zSFKYZuOYd/xsw
	ZEQtpK5EO58kfb0o1UlVGVbBXPwp48bp5PwdckaDJ9iTp+fyP17DRaadQvit6koDRpqYb8RlmuW
	drG8pqRwt5iGskHuw/cYnoa6ZxGSeCYT2dA924kcoLMvHruaYZkEZ5KUL4QEW352v9NNJrikURL
	bGN369esevRndpFJZR0Da5LfWKIY8obcs6tCBaO2fkluo7tRM4Y1UJ0OFuQNkmhgzkkzEVVCoXS
	IDRqqG8UiQivgkd9r1ijYPEspQaYbHZeStjzDYX/v7hw6VW1CKJC4qNhcEnTyONS044UI/K+0cg
	TeRlvyU9MNqAIGPVQIpgENKKqJp8NZspWG9YN3Xz2RVzBFoNSpixX6GVngQKlj3ewRhrzp6r6u4
	y0jytB0/0f02ifOlT+Xts2uat9GC5THI3TWEJ9DDTXp92BRDAuieGXUeVRnJfg==
X-Received: by 2002:a05:6000:1788:b0:4e5:1d33:66b9 with SMTP id ffacd0b85a97d-4ec1eec4c6fmr3145623f8f.57.1797507402481;
        Thu, 17 Dec 2026 03:36:42 -0800 (PST)
Received: from foxbook (bfj127.neoplus.adsl.tpnet.pl. [83.28.47.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm14672853f8f.29.2026.12.17.03.36.41
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 17 Dec 2026 03:36:42 -0800 (PST)
Date: Thu, 17 Dec 2026 12:36:51 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: hi@yasunobu.dev
Cc: Ricardo Ribalda <ribalda@chromium.org>, linux-media@vger.kernel.org,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Hans de Goede
 <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Mathias
 Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH] media: uvcvideo: Batch StreamCam unlinks on ASUS
 ASM2142
Message-ID: <20261217123651.4e17f168.michal.pecio@gmail.com>
In-Reply-To: <179750643983.7.12888382025470596695.1869163977@yasunobu.dev>
References: <20261119-streamcam-batched-unlink-v1-1-076bc02866c1@yasunobu.dev>
	<CANiDSCsdaokL_2u_74b3ADT+U8TXskK53+k+hVA8D+PtttYEZQ@mail.gmail.com>
	<20261119141956.2f320b1e.michal.pecio@gmail.com>
	<8OGwIX2InBIZLL0RsWH226msVLPVT_WeZX97FkNQlcT6-tIFRIfbaRk3oz3T6HL94zMzJN8SPqRaL7tlQdpunveTxdM32YD1sNjzena0cO4=@proton.me>
	<20261122235325.3526f7bb.michal.pecio@gmail.com>
	<179743844206.7.17114872811555218692.1866939845@yasunobu.dev>
	<20261217105429.0507d8b1.michal.pecio@gmail.com>
	<179750643983.7.12888382025470596695.1869163977@yasunobu.dev>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 11:20:34 +0000, hi@yasunobu.dev wrote:
> Hi Michal,
> 
> The hang still occurs on Linux 7.3.5.
> My November test did not reach the affected stop path: 720p30 MJPEG
> worked, but the 1080p30 modes produced no frames.
> 
> After applying the last-burst split, stopping 1080p30 YUYV with
> unmodified uvcvideo hung the controller and timed out in xhci_halt().
> The same test completed without a hang after batching the URB unlinks.

What about the Event Data patch, would that still hang?

Timing out in xhci_halt() looks like a new problem; normally I was able
to unbind xhci-hcd and bind again to restore operation. Are you forced
to reboot to recover from this?

What are the altsettings which work and hang?
(modprobe uvcvideo trace=0x400)

Regards,
Michal

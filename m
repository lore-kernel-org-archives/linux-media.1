Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526986;
	b=JVMG/b1l8SZp+/uyd30JeVGSWb7TUounbUxMNJzK1pXjSSjNZFps1RYUCJ2ZTJ8wIYEY
	 Y0Xp8H/5UDTqy+iOGU1xltqf/aksYR/A7vYRuViHaLofeWvm7FjTmuFhSzKpN0PboHZy1
	 webJ2NB4CU7TEKavfjj1o+28/ou7k2NnY188p3t/1T/FdmQRpymF4rVSTlk3SgKwCgVS9
	 MVLdQyIUd2LrtNk6hnM71WNZZB3AlpLNI0Bk6cHrlZqSIkG17g3nwxBcWqolWqJMtK5cK
	 NGbjRfMC2fCWARloFJO/ZEs4AGr5RlQdNGi42NGLR2ugnUTQSd4RkcfzH5pqEDp9RBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526986;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/m40OnPdayPndpvQoJcLPjGcIfqc3d7MuKGowFt+iz0=;
	b=cZJsBJwdnye+q2jVBvnrdpVPW0H0NfGk0Am9Ri+/gfGYDx2XTN8/eemfbp1SgnbCukZO
	 O1zzFjg8uwbclL9Bpo585agzjAt1yYQSzNvf/JpDvvhOoqx/EBdYpv3mEgnrY+6Ud8UFW
	 vcuk/WlIG6BYfFtFiRG6IdgjUk0KeuZmj+KlafhcwmUvjx8x12mWTf+39cF95rX/IfR2m
	 uGFVMO9SZzB4JCGmrkvGLVgIyRy6+yrEJ9Azy4gusmou5BERvQcBrhVN3ymZ7llj+QBHR
	 wsFJ7vhXJ3z7lct7hzFIzgpr460ZFb3oOnTAYSCbX9dxLIywD18oS1KHlLc9WPfz2FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=HIuQ9VPs;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDA7606A31F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 03:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=HIuQ9VPs
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E492AC43;
	Sun,  6 Dec 2026 04:13:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796526814;
	bh=GWQfUo+uo5tAmWKsH6t/Rqd9VEFB/Q0YK7bbyXth1uA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=HIuQ9VPsPTQoVcC4gtwtxAuwGk8fr3Zom8q5efLD+d/mlFVLmnoqk/S1CnH9rWUsl
	 CIMMp1HGnl+qUzoeJh1wdjeHNkXQWjAan5NEt+AdraGU7Ub66Vf8+ZyC4DCn5OWP5H
	 d28eVhMrYzeTf7xPTinQ3ldNiowNl1oTqeGPCuHo=
Date: Sun, 6 Dec 2026 12:16:08 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Ihor Matushchak <ihor.matushchak@foobox.net>
Cc: mchehab@kernel.org, linux-media@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, Frank.Li@nxp.com,
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com
Subject: Re: [PATCH] media: nxp: imx8-isi: avoid duplicate media device on
 rebind
Message-ID: <20261206031608.GA933703@killaraus.ideasonboard.com>
References: <20261204224502.16170-1-ihor.matushchak@foobox.net>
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
In-Reply-To: <20261204224502.16170-1-ihor.matushchak@foobox.net>

On Fri, Dec 04, 2026 at 11:45:02PM +0100, Ihor Matushchak wrote:
> The async notifier completes every time when a remote subdev is unbound and
> bound back.

That's not something we support in the media subsystem at the moment.
There are plenty of object lifetime management issues, workarounds in
drivers is not the way to go.

> Skip media device registration if it's already registered to
> avoid creating an additional /dev/media* node on each rebind.
> 
> Signed-off-by: Ihor Matushchak <ihor.matushchak@foobox.net>
> ---
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> index 2005584a1215..7c22413b1be7 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> @@ -90,6 +90,9 @@ static int mxc_isi_async_notifier_complete(struct v4l2_async_notifier *notifier)
>  		return ret;
>  	}
>  
> +	if (media_devnode_is_registered(isi->media_dev.devnode))
> +		return 0;
> +
>  	return media_device_register(&isi->media_dev);
>  }
>  

-- 
Regards,

Laurent Pinchart

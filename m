Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970692;
	b=mTgyjv3Mg6CvQIiz8ao0XsXDg/GshgYFrqJ2sXcEe3pk6tHQc/zWzL8Wjw27X3ZPc79w
	 zkBcF6gSoy3EuB56q/V7cdyc1B04VfacQ2RlYJZ6kxVsybs/zaLDTqaYcbZDIXA+wI/ID
	 7lL0JnfyQcH2OjLddWLKP5UvgvxKxZ3YuQLtjejuKam8aQMWVoG2Yk7A2xS+GaimXt0Yp
	 lz8BLa7h8hcTCbGScL6HTdZ8nwpIeiBJEG4ZAHEJy6/wCjFKaKvhVEFAZyy3hRCpXCXTY
	 PTsVChX/UphSZJWNxnj7dJLQSKoIswZImDotDFsK8hB58ZF0v3avIAdvn6GXvOKzdOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970692;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=u5YDTDVHguwqzeURDELlZWIwDbThXHvYDn5GL+K7e5I=;
	b=V42xEZWJk+UmHj29ky2BfLIYR8306PqiihrbWbij32Oa3N0nT/6NUtbn1AFDy8OzklaO
	 T8e1x/pogeuAOOlu8rZaQVDe+shVdtqk8PYcEj3vmflVv2VM/6qAqhnZlKLbjtZkrAQvn
	 Ff8ALWTRoxSEUJDddcO4puMJa8gLmuQiaJ6R2snQrkeWLwBopTT/Z7OHrXlQDYa6DSzWM
	 Y3NX9osldIPWH9SPPRO4xezh8MVMzfYbZT3HNAuRUkSKzfMpJop/AQho7zFIDaoMJ1Fr2
	 a2f3F/Rro8oDHxXp6iDKKx38Qn0gsxTG4ZGIKzctIf3rVUSAiHpMabW53Ry1b0ePUXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=tD1Fz0Ld;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1A0606A33A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 06:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1A0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=tD1Fz0Ld
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 8E5EFC14;
	Fri, 11 Dec 2026 07:28:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796970522;
	bh=1zaQaJuiZrs3qrKmkYnHt9QmzGvd+gpzpWPjGh6xZSU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tD1Fz0Ldtk/H6g5KFRgYqPk/hWofQd/hTtuFoprHmq4V9o2ONRoMuWE1kEpKLsvA6
	 kGJeSQKfvB6sWrVuWMY61cFTH/3R4ACanvzRWmasOX8YZP+QaXpfBeMKvdgRtZpvOB
	 4av7gk+uAEIALOzYZf/anEYNxzhQQpZqCMji81jQ=
Date: Fri, 11 Dec 2026 15:31:23 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Paul Elder <paul.elder@ideasonboard.com>
Cc: linux-media@vger.kernel.org, sakari.ailus@iki.fi,
	niklas.soderlund@ragnatech.se,
	giulio.benetti@benettiengineering.com
Subject: Re: [raw2rgbpnm] [PATCH v2] Fix sign compare error when checking
 file size
Message-ID: <20261211063123.GA2180460@killaraus.ideasonboard.com>
References: <20261211020134.1164453-1-paul.elder@ideasonboard.com>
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
In-Reply-To: <20261211020134.1164453-1-paul.elder@ideasonboard.com>

On Fri, Dec 11, 2026 at 11:01:08AM +0900, Paul Elder wrote:
> Fix the sign compare error when checking file size by casting the file
> size returned by ftell to unsigned int, as it is a signed long being
> compared against UINT_MAX.
> 
> This fixes the following compiler error:
> 
> FAILED: [code=1] raw2rgbpnm.p/raw2rgbpnm.c.o
> /home/autobuild/autobuild/instance-5/output-1/host/bin/arm-buildroot-linux-gnueabi-gcc -Iraw2rgbpnm.p -I. -I.. -I../include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Werror -O3 -Wno-missing-field-initializers -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -Os -g0 -D_FORTIFY_SOURCE=1 -MD -MQ raw2rgbpnm.p/raw2rgbpnm.c.o -MF raw2rgbpnm.p/raw2rgbpnm.c.o.d -o raw2rgbpnm.p/raw2rgbpnm.c.o -c ../raw2rgbpnm.c
> ../raw2rgbpnm.c: In function 'get_file_size':
> ../raw2rgbpnm.c:78:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]
>   185 |         if (file_size > UINT_MAX)
>       |                       ^
> 
> Signed-off-by: Paul Elder <paul.elder@ideasonboard.com>
> 
> ---
> v2 is rebased on Niklas's series that got merged recently.
> ---
>  raw2rgbpnm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
> index d90d4b5ccc91..e1d31711f41e 100644
> --- a/raw2rgbpnm.c
> +++ b/raw2rgbpnm.c
> @@ -78,7 +78,7 @@ static unsigned int get_file_size(FILE *f)
>  	if (fseek(f, 0, SEEK_SET))
>  		error("fseek");
>  
> -	if (file_size > UINT_MAX)
> +	if ((unsigned long)file_size > UINT_MAX)

Looks fine. One day all of this should be rewritten. For now,

Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

>  		error("too large file");
>  
>  	return file_size;

-- 
Regards,

Laurent Pinchart

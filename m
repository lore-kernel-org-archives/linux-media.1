Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719733;
	b=R2D7qq8VMRIECkGL5kJAmxAYOqIgp2IjRB/sCzUjAMexbwgL1I7HciDR/bNak1R4fVPG
	 RqZd5Vc9C5rqIKBFKDVDBvY1RfY5WnsFveaKmo6M2+Vu6FOnqDMZ0hl5Dc4NoRmJNvcIC
	 9C3BFbLpXH6T/T1vNnRMFioyXDiSgP522RGY87b1kNFf+hFQccFzjyb1c6Czq/E1I9v/F
	 3Kg+ohXuBZyGerfLVwuTB9jw/XrWJe1lSipQd9l04O8eP8JjpQDeAo/C6jdRJ4R/9pzd5
	 reh/4G30YM6JwTD04nWAyYU/81gi9JtvgMTmcI7rQWCdKyWBHsX+aECsbtEF+P/8zyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jU/twRM4maJpD2GSINWufLxArHqU33V90VBezZVFTZQ=;
	b=YY2gqSLCGeVCNxYnGM22kTKbJN/GZ2cmWQ3GV5/lM6nRPikguadXk+6NpMe37RNVJpuZ
	 YOefMQ9NA/9Rd+mIWaLVHGnamoueAW0m0kXGT7MDD1jEGeComRF69cx8Tr9ncktw+S2GB
	 9ydhKx17uw+NYsUDzeWazsNdryrjW9MiR7mYqZ0uvlnjYFo+RUAoM2/oILIamMkBJCLyr
	 Kjv/oNZINoVTzq1wWG6VM6D76G82mr+3iUX+DL3hGWdPWVQNRhNWDQACIwBVlDWBzKD2d
	 fpbBKaeG+rE8DDhxReSl8b+qtPXIcp+FE1IgpXSjbHx5IwPP020cipoIECvqziZKRZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIbXkdrD;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC6B606A31F
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 12:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIbXkdrD
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so18832649eec.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 04:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719732; x=1799324532; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jU/twRM4maJpD2GSINWufLxArHqU33V90VBezZVFTZQ=;
        b=RIbXkdrDsjGbKFfKb9TQ+v6qacX6TMewsXIviFRJYQlUCQYp1Q6ELq2LeT/MEFRFt8
         h35mSKFLAPILTvx4NIlqNViviXiCaDegwsS/utuifeNS1LqfVqFTT3lrRp6hulnqrbQj
         nC8TumhwMq+qLVtDUBebF2gK+U1f4W63DCIkwYDfDLBvdNGrDbcV4ePh2XqeLBlNasnY
         ZidsV30ORAtOviz7waNPXAz99Nd7XgLci8/6sdoadwoQ6VmAZG3RKAuPNgNmckANpjt6
         RnE08k2Yy0D4OYwSo36voaL+ZXwZ8GhUdvPln067sp3Bno6rW8RSuUG2uNuw85BC6bKQ
         7JYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719732; x=1799324532;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jU/twRM4maJpD2GSINWufLxArHqU33V90VBezZVFTZQ=;
        b=Gsk+tNj845QOFDW0NOiUBorg4hqteKcorikWy6sA/bLbqQERviIL0hBq5wxNCouUQ5
         MOtGwoDHkabfvIqs9SXjCnrIc8m5yEjzNSC2ysUo7phod5rh9IqFPDZLFFsEezzzBvPy
         ibwGslvFrjK51j3haSM96v3XTuK6wUWOouO5VjsZxVeFPFXX/n/aIX+eIt6nBZOwr5mo
         9H1DZqaXtkFmWnJo3/b9qMtpMsQ0ScaEZ+w5JwqRG7PlH/P4FEzjV8A07qTK4ug4ANAx
         O6W4xve6BUuLyG4hcTVUWLWgRLdwgOXu0Am1q/nIIH44kG2eS0C9tRlSWS5XqsA1Sgjf
         bwQA==
X-Forwarded-Encrypted: i=1; AL+hErF6YZUP9sn+6utL4KCcKX6562qgKax5NzSQradxL2AB+DCNKHLU6rfEV95RqK/pxKpHTexgPMjd4Qp9xQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHovqu0Ra2cjHQ5+gyYRvGV3DtXFNdXPwJSr9kf5t22TYetMYw4
	4c6vfy9KJpWR67fkCxoICL+TICaZAvdoaakvixkoMMK8nBZsdvWrddsciwq4JOc0wfK40g==
X-Gm-Gg: AZFdTZerdqN1roQlAi3kb4ifTryTxvxgq7UKK49hZ+tACeZdV9bt354twF8xwhaPx00
	ND2qD8Idti11eIYC0tGINtcktEv+YxujIJRsOxc/51Bicp2Yb6JGumZuqPviCoQe6+Y9Ycsh2gh
	jlUws9avHe/fVE2uPIYDuWgA+Hi5QzQxMqqSVFNpe86WDOrv34rHJfM5awfmqUuJxcetFksznM1
	xRWaXes8BSuqX2uJbGHD0KSlJnfMA0Qq9jolIBFpLlT6cz791rQS9QlXGNu6uzeYNE8+4bIZXsp
	qwcPlMrKlHMeNFwZYhNN5crbbDtCJUB6cXeMVGOw3zJNNlj8mnFZv2VNPnLQQ9a+jBMLdLnRwSm
	PC2t3y9FHI3GdC7ZU1/NoLuEalMlHTvz+ErVN4IiooKN3s7fzHzrz17kRLjq4kqSixad7vEUGuw
	5RgX2TIvNz88xAHyvn6PXVISC1yOFHI2PuOiCMtEXtORbYA4/u8cUjZGDy4tY2oZajGpL/Tv+Wb
	Nwx3mCAE33yku4VxQrDVg9/2Xf69BGLSvYEoZAmE8ckNoCsUTt3L5IrmwLuE4UjQpJlEmoaX0pl
	C+HrIBsXAvBpuzYyWqEiQh2JOGPu+7FJkYQ27sSBBEo1PwiDJWcX+tf0tVoQrcdYwOhkf508o4W
	HAUnwz6+QpRqLAu4fHuK4OnIPOIfb1sPrB3gYxoGqXT0N3R/NzS6/siUEfzUu/rVC5et1ugW35l
	holg3pD4OpDsM=
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr41737845eec.29.1798719732202;
        Thu, 31 Dec 2026 04:22:12 -0800 (PST)
Received: from [192.168.8.172] ([115.57.194.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm82213064eec.11.2026.12.31.04.22.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:22:11 -0800 (PST)
Message-ID: <5d4cefaf-bcbc-43be-a073-610bf8383559@gmail.com>
Date: Thu, 31 Dec 2026 20:22:07 +0800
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
From: dsstao <dsstao@gmail.com>
Subject: Re: [PATCH 2/2] media: i2c: ov08x40: Do not expose the broken
 1928x1088 binned mode
To: Pierre Pinon <pierre@pinon1.fr>, Jason Chen <jason.z.chen@intel.com>,
 Jimmy Su <jimmy.su@intel.com>, Sakari Ailus <sakari.ailus@linux.intel.com>,
 linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans de Goede <hansg@kernel.org>, linux-kernel@vger.kernel.org
References: <20260904134604.595685-1-pierre@pinon1.fr>
Content-Language: en-US
In-Reply-To: <20260904134604.595685-1-pierre@pinon1.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

tested this on one more CVS machine.

For 2/2 as posted, rebased onto v7.3.11: same entry removed, comment text
unchanged. The only difference from your tree is the .crop block your 1/2
adds, which v7.3.11 doesn't have. Rebuilt unmodified v7.3.11 is identical
to the stock Fedora 7.3.11 module apart from this entry.

Tested-by: dsstao <dsstao@gmail.com>

Dell XPS 14 DA14260, OV08X40 behind CVS (ACPI INTC10E1, USB 06cb:0701), 2
data lanes, Fedora 45 kernel 7.3.11, in-tree ipu7/ov08x40.

Without the patch, libcamera selects 1928x1088 for every request up to
1080p and the frames are garbage. The kernel logs "error group 3 code
18" roughly 36 times during 3 minutes of streaming in that mode.

With the patch, libcamera configures 3856x2176 for 640x480 and 1280x720
requests, ~30 fps through the software ISP, and the code 18 errors are
gone from dmesg.

This mode is also what crashes my userspace: the libcamera camera node
is hosted by WirePlumber, and libcamera 0.7.2's SwStatsCpu indexes past
its tables on the unwritten 0xffff samples, so on Fedora (built with
assertions) wireplumber aborts within seconds of any sub-1080p capture.
With the patched module the same capture runs as long as I let it. The
libcamera bug is still there in general, but this mode is the only
trigger I can produce.

I can also test the CVS-side size restriction if you post it.

dsstao

On 9/4/26 9:46 PM, Pierre Pinon wrote:
> On IPU7 platforms the 1928x1088 2x2-binned mode does not deliver usable
> frames: the sensor emits only the first and the last line of each frame,
> and the rest of the capture buffer is never written.
>
> Measured on a Dell Pro 14 Premium PA14260 (IPU7 + Intel CVS, 2 MIPI
> lanes at 1500 Mbps) by instrumenting libcamera's software ISP to count,
> for each line of the incoming buffer, how many samples were left at
> 0xffff:
>
>    3856x2176 mode : 2177 of 2177 lines carry data
>    1928x1088 mode :    2 of 1089 lines carry data (the first and the last)
>
> The raw samples confirm it. In the working mode they sit in the expected
> 10-bit range; in the binned mode everything outside those two lines is
> 0xffff:
>
>    3856x2176 : min=59  max=81
>    1928x1088 : min=261 max=65535
>
> The consequence is not cosmetic. libcamera's simple pipeline handler
> selects the smallest sensor mode that can satisfy the requested output,
> so every capture at or below 1928x1088 -- which includes every resolution
> a browser asks for over WebRTC -- is routed to this mode and produces a
> uniformly saturated image. Requests above that size use the 3856x2176
> mode and work correctly.
>
> I could not determine whether the fault lies in the mode's register list
> or in how the IPU7 CSI-2 receiver handles it; the register programming is
> unchanged since before commit ff1f5010a96a ("media: ov08x40: Remove
> common register settings from resolution-specific table"), which I
> verified does not drop or alter any register for this mode. The 4-lane
> binned mode (1928x1208) could not be exercised on this hardware.
>
> Until the cause is understood, stop advertising the mode so that
> userspace falls back to the full resolution mode, which works. With this
> change a 640x480 capture on the affected machine goes from a uniform
> saturated frame to a correctly exposed image.
>
> Signed-off-by: Pierre Pinon <pierre@pinon1.fr>
> ---
>   drivers/media/i2c/ov08x40.c | 28 +++++++---------------------
>   1 file changed, 7 insertions(+), 21 deletions(-)
>
> diff --git a/drivers/media/i2c/ov08x40.c b/drivers/media/i2c/ov08x40.c
> index 3de06e19803c..7b10780f25eb 100644
> --- a/drivers/media/i2c/ov08x40.c
> +++ b/drivers/media/i2c/ov08x40.c
> @@ -1318,27 +1318,13 @@ static const struct ov08x40_mode supported_modes[] = {
>   		.exposure_shift = 1,
>   		.exposure_margin = OV08X40_EXPOSURE_MAX_MARGIN,
>   	},
> -	{
> -		.width = 1928,
> -		.height = 1088,
> -		.vts_def = OV08X40_VTS_BIN_30FPS,
> -		.vts_min = OV08X40_VTS_BIN_30FPS,
> -		.llp = 0x960,
> -		.lanes = 2,
> -		.reg_list = {
> -			.num_of_regs = ARRAY_SIZE(mode_1928x1088_regs_1500mbps),
> -			.regs = mode_1928x1088_regs_1500mbps,
> -		},
> -		.crop = {
> -			.left = 0,
> -			.top = 120,
> -			.width = 3872,
> -			.height = 2192,
> -		},
> -		.link_freq_index = OV08X40_LINK_FREQ_749MHZ_INDEX,
> -		.exposure_shift = 0,
> -		.exposure_margin = OV08X40_EXPOSURE_MAX_MARGIN,
> -	},
> +	/*
> +	 * The 1928x1088 binned mode is not exposed: on IPU7 platforms the
> +	 * sensor delivers only the first and last line of each frame in
> +	 * this mode, the rest of the buffer is never written. Measured on a
> +	 * Dell Pro 14 Premium PA14260: 2 valid lines out of 1088, against
> +	 * 2176/2176 in the 3856x2176 mode.
> +	 */
>   };
>   
>   static const char * const ov08x40_supply_names[] = {

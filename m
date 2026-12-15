Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343756;
	b=5WglgwMn+5LwsQLJ9pzN0JKg9eGjbVXnT53diGCL4lFNrOJuIpXUQ8lZUKfWfomQNqvv
	 VLLNkHvSQnW1zlPDl95QtG/sJVqpit+Q1xzGM9qPc1aMmaeHDOqYt0njOEMb45NEe+onl
	 Tiac3Vqzr2sNM4AXM+zYshlBQMaYOBeguDJ6QerJz7ERpX3P4zZYLGHZytb6WpAuK1tRZ
	 GjdpWdBJNKOxJkgQ8DbtNuyAPuI9+e9FqGKvR10H1kztcVWYbfqAATTQFGOJ3yL4+/gII
	 frOWZkIxgksHsD+eETMSgEQTy9afCWM5vKl9ifzcQtkVjrMFlTkpjqzx4cGp3z0XbiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343756;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Aqn383lgYs8y/wpS6gTVb7wkl/r5q1fgNFkKFCPHJ1g=;
	b=zK/ymAS29tjWBf0qie7MDyispVesEjfo7dH0l/fXvHaYVXKWCCwIXaaQz/hcVxvkKxI0
	 htE8HEjX3487lLjOqcMFIwghyrVNj5rOKEjrMldsR5KsN1wiqXTqOfGwqq0W+Djd7ISU/
	 uNBEnp25LqAMCDiWuMyksANt5v96tqxUdh1TNZFIBsnRK4UvCpEKixhY46kZ+j5LLeNXQ
	 GkEzDznIiiBYDl7Z09pawU/lGA14CyZwBUBjVbB+jMrstfmPprDCGS93LMNyU2iETc59O
	 ubDiTHavvP3IYLfZhg1LL8lATsb0SaP2e6CmAfhLDeUVH0oo9zVknBWoVa1DFUdU/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="FLzEN/ef";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0743B606A31D;
	Tue, 15 Dec 2026 14:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0743B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=FLzEN/ef
Received: from ideasonboard.com (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 38E145E;
	Tue, 15 Dec 2026 15:06:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797343578;
	bh=BRvinvLuV1899JaVAR7f9fA1OF0tOzRBQ5rSZuPhsEQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FLzEN/efihwKhViwij+a1lj42jBmz9HDdPXjPGOm8nUx59EjyyjhnqZSqHQ7nrEnB
	 nJ3FMvP4TXDVl/8kad2V6ZOZA3zXaIsI8S7tpXnxWrT8K++l3FqLX4QUM+xwag3kB1
	 omdXwRctpaV9s+MBKuOFcHI4Wff0HQDOk+/HxGsQ=
Date: Tue, 15 Dec 2026 15:09:03 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>, 
	Konstantin Babin <konstantin.babin@arm.com>, Linus Walleij <linusw@kernel.org>, jacopo.mondi@ideasonboard.com, 
	kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, dan.scally@ideasonboard.com, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	niklas soderlund <niklas.soderlund@ragnatech.se>
Subject: Re: [PATCH v2 01/23] media: uapi: Add 24-bit Bayer media bus formats
Message-ID: <ayFJvaXll5Kt2D2r@zed>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-1-b8bde344bd84@arm.com>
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
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-1-b8bde344bd84@arm.com>

Hi Anthony

On Tue, Dec 15, 2026 at 01:26:09PM +0000, Anthony McGivern wrote:
> From: Anthony McGivern <Anthony.McGivern@arm.com>
>
> The Mali-C720 ISP processes Bayer data on a 24-bit internal bus. Add
> media bus format codes for all four Bayer orders and document their
> data layout.
>
> Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>

Could you check if these patches already posted from Niklas might help
you ?

https://patchwork.linuxtv.org/user/todo/linux-media/?series=30088

These are the corresponding pixel formats
https://patchwork.linuxtv.org/project/linux-media/list/?series=35737

Cc Niklas

> ---
>  .../userspace-api/media/v4l/subdev-formats.rst     | 289 ++++++++++++++++++++-
>  include/uapi/linux/media-bus-format.h              |   6 +-
>  2 files changed, 291 insertions(+), 4 deletions(-)
>
> diff --git a/Documentation/userspace-api/media/v4l/subdev-formats.rst b/Documentation/userspace-api/media/v4l/subdev-formats.rst
> index c9999b929773b244290b16280b180a9d4f0ff609..6190a1381a4807a7d81d7a9900ea2831606aef30 100644
> --- a/Documentation/userspace-api/media/v4l/subdev-formats.rst
> +++ b/Documentation/userspace-api/media/v4l/subdev-formats.rst
> @@ -2821,11 +2821,11 @@ organization is given as an example for the first pixel only.
>      \tiny
>      \setlength{\tabcolsep}{2pt}
>
> -.. tabularcolumns:: |p{6.0cm}|p{0.7cm}|p{0.3cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|
> +.. tabularcolumns:: |p{6.0cm}|p{0.7cm}|p{0.3cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|p{0.22cm}|
>
>  .. _v4l2-mbus-pixelcode-bayer:
>
> -.. cssclass: longtable
> +.. cssclass:: longtable
>
>  .. flat-table:: Bayer Formats
>      :header-rows:  2
> @@ -2834,10 +2834,14 @@ organization is given as an example for the first pixel only.
>      * - Identifier
>        - Code
>        -
> -      - :cspan:`19` Data organization
> +      - :cspan:`23` Data organization
>      * -
>        -
>        - Bit
> +      - 23
> +      - 22
> +      - 21
> +      - 20
>        - 19
>        - 18
>        - 17
> @@ -2875,6 +2879,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`7`
>        - b\ :sub:`6`
>        - b\ :sub:`5`
> @@ -2900,6 +2908,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`7`
>        - g\ :sub:`6`
>        - g\ :sub:`5`
> @@ -2925,6 +2937,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`7`
>        - g\ :sub:`6`
>        - g\ :sub:`5`
> @@ -2950,6 +2966,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - r\ :sub:`7`
>        - r\ :sub:`6`
>        - r\ :sub:`5`
> @@ -2975,6 +2995,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`7`
>        - b\ :sub:`6`
>        - b\ :sub:`5`
> @@ -3000,6 +3024,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`7`
>        - g\ :sub:`6`
>        - g\ :sub:`5`
> @@ -3025,6 +3053,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`7`
>        - g\ :sub:`6`
>        - g\ :sub:`5`
> @@ -3050,6 +3082,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - r\ :sub:`7`
>        - r\ :sub:`6`
>        - r\ :sub:`5`
> @@ -3075,6 +3111,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`7`
>        - b\ :sub:`6`
>        - b\ :sub:`5`
> @@ -3100,6 +3140,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`7`
>        - g\ :sub:`6`
>        - g\ :sub:`5`
> @@ -3125,6 +3169,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`7`
>        - g\ :sub:`6`
>        - g\ :sub:`5`
> @@ -3150,6 +3198,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - r\ :sub:`7`
>        - r\ :sub:`6`
>        - r\ :sub:`5`
> @@ -3175,6 +3227,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - 0
>        - 0
>        - 0
> @@ -3198,6 +3254,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`7`
>        - b\ :sub:`6`
>        - b\ :sub:`5`
> @@ -3223,6 +3283,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`7`
>        - b\ :sub:`6`
>        - b\ :sub:`5`
> @@ -3246,6 +3310,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - 0
>        - 0
>        - 0
> @@ -3271,6 +3339,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`9`
>        - b\ :sub:`8`
>        - b\ :sub:`7`
> @@ -3294,6 +3366,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`1`
>        - b\ :sub:`0`
>        - 0
> @@ -3319,6 +3395,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`1`
>        - b\ :sub:`0`
>        - 0
> @@ -3342,6 +3422,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`9`
>        - b\ :sub:`8`
>        - b\ :sub:`7`
> @@ -3365,6 +3449,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`9`
>        - b\ :sub:`8`
>        - b\ :sub:`7`
> @@ -3390,6 +3478,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`9`
>        - g\ :sub:`8`
>        - g\ :sub:`7`
> @@ -3415,6 +3507,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`9`
>        - g\ :sub:`8`
>        - g\ :sub:`7`
> @@ -3440,6 +3536,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - r\ :sub:`9`
>        - r\ :sub:`8`
>        - r\ :sub:`7`
> @@ -3463,6 +3563,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`11`
>        - b\ :sub:`10`
>        - b\ :sub:`9`
> @@ -3488,6 +3592,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`11`
>        - g\ :sub:`10`
>        - g\ :sub:`9`
> @@ -3513,6 +3621,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`11`
>        - g\ :sub:`10`
>        - g\ :sub:`9`
> @@ -3538,6 +3650,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - r\ :sub:`11`
>        - r\ :sub:`10`
>        - r\ :sub:`9`
> @@ -3561,6 +3677,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`13`
>        - b\ :sub:`12`
>        - b\ :sub:`11`
> @@ -3586,6 +3706,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`13`
>        - g\ :sub:`12`
>        - g\ :sub:`11`
> @@ -3611,6 +3735,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`13`
>        - g\ :sub:`12`
>        - g\ :sub:`11`
> @@ -3636,6 +3764,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - r\ :sub:`13`
>        - r\ :sub:`12`
>        - r\ :sub:`11`
> @@ -3659,6 +3791,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`15`
>        - b\ :sub:`14`
>        - b\ :sub:`13`
> @@ -3684,6 +3820,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`15`
>        - g\ :sub:`14`
>        - g\ :sub:`13`
> @@ -3709,6 +3849,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`15`
>        - g\ :sub:`14`
>        - g\ :sub:`13`
> @@ -3734,6 +3878,10 @@ organization is given as an example for the first pixel only.
>        -
>        -
>        -
> +      -
> +      -
> +      -
> +      -
>        - r\ :sub:`15`
>        - r\ :sub:`14`
>        - r\ :sub:`13`
> @@ -3755,6 +3903,10 @@ organization is given as an example for the first pixel only.
>        - MEDIA_BUS_FMT_SBGGR20_1X20
>        - 0x3021
>        -
> +      -
> +      -
> +      -
> +      -
>        - b\ :sub:`19`
>        - b\ :sub:`18`
>        - b\ :sub:`17`
> @@ -3780,6 +3932,10 @@ organization is given as an example for the first pixel only.
>        - MEDIA_BUS_FMT_SGBRG20_1X20
>        - 0x3022
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`19`
>        - g\ :sub:`18`
>        - g\ :sub:`17`
> @@ -3805,6 +3961,10 @@ organization is given as an example for the first pixel only.
>        - MEDIA_BUS_FMT_SGRBG20_1X20
>        - 0x3023
>        -
> +      -
> +      -
> +      -
> +      -
>        - g\ :sub:`19`
>        - g\ :sub:`18`
>        - g\ :sub:`17`
> @@ -3830,6 +3990,129 @@ organization is given as an example for the first pixel only.
>        - MEDIA_BUS_FMT_SRGGB20_1X20
>        - 0x3024
>        -
> +      -
> +      -
> +      -
> +      -
> +      - r\ :sub:`19`
> +      - r\ :sub:`18`
> +      - r\ :sub:`17`
> +      - r\ :sub:`16`
> +      - r\ :sub:`15`
> +      - r\ :sub:`14`
> +      - r\ :sub:`13`
> +      - r\ :sub:`12`
> +      - r\ :sub:`11`
> +      - r\ :sub:`10`
> +      - r\ :sub:`9`
> +      - r\ :sub:`8`
> +      - r\ :sub:`7`
> +      - r\ :sub:`6`
> +      - r\ :sub:`5`
> +      - r\ :sub:`4`
> +      - r\ :sub:`3`
> +      - r\ :sub:`2`
> +      - r\ :sub:`1`
> +      - r\ :sub:`0`
> +    * .. _MEDIA-BUS-FMT-SBGGR24-1X24:
> +
> +      - MEDIA_BUS_FMT_SBGGR24_1X24
> +      - 0x3025
> +      -
> +      - b\ :sub:`23`
> +      - b\ :sub:`22`
> +      - b\ :sub:`21`
> +      - b\ :sub:`20`
> +      - b\ :sub:`19`
> +      - b\ :sub:`18`
> +      - b\ :sub:`17`
> +      - b\ :sub:`16`
> +      - b\ :sub:`15`
> +      - b\ :sub:`14`
> +      - b\ :sub:`13`
> +      - b\ :sub:`12`
> +      - b\ :sub:`11`
> +      - b\ :sub:`10`
> +      - b\ :sub:`9`
> +      - b\ :sub:`8`
> +      - b\ :sub:`7`
> +      - b\ :sub:`6`
> +      - b\ :sub:`5`
> +      - b\ :sub:`4`
> +      - b\ :sub:`3`
> +      - b\ :sub:`2`
> +      - b\ :sub:`1`
> +      - b\ :sub:`0`
> +
> +    * .. _MEDIA-BUS-FMT-SGBRG24-1X24:
> +
> +      - MEDIA_BUS_FMT_SGBRG24_1X24
> +      - 0x3026
> +      -
> +      - g\ :sub:`23`
> +      - g\ :sub:`22`
> +      - g\ :sub:`21`
> +      - g\ :sub:`20`
> +      - g\ :sub:`19`
> +      - g\ :sub:`18`
> +      - g\ :sub:`17`
> +      - g\ :sub:`16`
> +      - g\ :sub:`15`
> +      - g\ :sub:`14`
> +      - g\ :sub:`13`
> +      - g\ :sub:`12`
> +      - g\ :sub:`11`
> +      - g\ :sub:`10`
> +      - g\ :sub:`9`
> +      - g\ :sub:`8`
> +      - g\ :sub:`7`
> +      - g\ :sub:`6`
> +      - g\ :sub:`5`
> +      - g\ :sub:`4`
> +      - g\ :sub:`3`
> +      - g\ :sub:`2`
> +      - g\ :sub:`1`
> +      - g\ :sub:`0`
> +
> +    * .. _MEDIA-BUS-FMT-SGRBG24-1X24:
> +
> +      - MEDIA_BUS_FMT_SGRBG24_1X24
> +      - 0x3027
> +      -
> +      - g\ :sub:`23`
> +      - g\ :sub:`22`
> +      - g\ :sub:`21`
> +      - g\ :sub:`20`
> +      - g\ :sub:`19`
> +      - g\ :sub:`18`
> +      - g\ :sub:`17`
> +      - g\ :sub:`16`
> +      - g\ :sub:`15`
> +      - g\ :sub:`14`
> +      - g\ :sub:`13`
> +      - g\ :sub:`12`
> +      - g\ :sub:`11`
> +      - g\ :sub:`10`
> +      - g\ :sub:`9`
> +      - g\ :sub:`8`
> +      - g\ :sub:`7`
> +      - g\ :sub:`6`
> +      - g\ :sub:`5`
> +      - g\ :sub:`4`
> +      - g\ :sub:`3`
> +      - g\ :sub:`2`
> +      - g\ :sub:`1`
> +      - g\ :sub:`0`
> +
> +    * .. _MEDIA-BUS-FMT-SRGGB24-1X24:
> +
> +      - MEDIA_BUS_FMT_SRGGB24_1X24
> +      - 0x3028
> +      -
> +      - r\ :sub:`23`
> +      - r\ :sub:`22`
> +      - r\ :sub:`21`
> +      - r\ :sub:`20`
>        - r\ :sub:`19`
>        - r\ :sub:`18`
>        - r\ :sub:`17`
> diff --git a/include/uapi/linux/media-bus-format.h b/include/uapi/linux/media-bus-format.h
> index 6005f033e62c04bdd3dff7ac905f5b921341cd47..892b8c0a945e416c242d97962b99c5673eaa3a50 100644
> --- a/include/uapi/linux/media-bus-format.h
> +++ b/include/uapi/linux/media-bus-format.h
> @@ -124,7 +124,7 @@
>  #define MEDIA_BUS_FMT_YUV16_1X48		0x202a
>  #define MEDIA_BUS_FMT_UYYVYY16_0_5X48		0x202b
>
> -/* Bayer - next is	0x3025 */
> +/* Bayer - next is	0x3029 */
>  #define MEDIA_BUS_FMT_SBGGR8_1X8		0x3001
>  #define MEDIA_BUS_FMT_SGBRG8_1X8		0x3013
>  #define MEDIA_BUS_FMT_SGRBG8_1X8		0x3002
> @@ -161,6 +161,10 @@
>  #define MEDIA_BUS_FMT_SGBRG20_1X20		0x3022
>  #define MEDIA_BUS_FMT_SGRBG20_1X20		0x3023
>  #define MEDIA_BUS_FMT_SRGGB20_1X20		0x3024
> +#define MEDIA_BUS_FMT_SBGGR24_1X24		0x3025
> +#define MEDIA_BUS_FMT_SGBRG24_1X24		0x3026
> +#define MEDIA_BUS_FMT_SGRBG24_1X24		0x3027
> +#define MEDIA_BUS_FMT_SRGGB24_1X24		0x3028
>
>  /* JPEG compressed formats - next is	0x4002 */
>  #define MEDIA_BUS_FMT_JPEG_1X8			0x4001
>
> --
> 2.55.0
>

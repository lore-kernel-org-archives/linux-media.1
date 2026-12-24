Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116629;
	b=klDJUfj1rStGA8WfIi73AwVg5cpTnUAygKxzFueabxOaKu5yDU11T85ySZJ6GV21G+I5
	 hi9bIce9cgwltFgsEgeBgdv2xlJnBOypVBgSCUe59eTlUyfD/Q/JsfCyVT8Il/T6oIuh1
	 K4Oeenwj/nuStzfFD96vYn2ykYG/ukl158QKeUiZ2DxWg0qye7qUTAWRROen13vJzuQIn
	 x+7b5XnTBu8wvePnzLoTs7h2eSJ8uHnF6DKyQip5gWjyxuMYC+o26UQf8r3J24/AJcOb+
	 x046/Gdip0e2Uguqbp8YMhWZXfJjxy9MXOIsdWZ4Db9OtR67tKD2bHChV2gW3G3emnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116629;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1IaQXnTchiFpQk/ReS4MDKNj8dnIfHQfC/7o5ZfX4Dc=;
	b=ubnbdAtCtF0rDbw+3OKbF9Gu5DCQJBBCzIcrlrEDoHpHec0s5/iGvRDrC2gy4prBAOHJ
	 lJN7iZn3n25OQgRM1Unduy49BtMU6m4mybaYflejPXNRbIoVm4UMJ82+4gDU4WFXKxVRT
	 CxbJbxBVgwaY/3MtHaVTfjHTsNtEO0g8rNVBhoJXQVmZKWcPvVkIihZxFfLgtu10oNSop
	 PQP+lruTE2uduksu0ZQT20Xorv/PRZxli2KaV1tXJYj30Kreh/MqcVMpWC7Wf8oJrlhj1
	 mSx37d4MlCzsW/RftMS4JwVFz+75RtUIhyqcRnnhXe2KnRWgaSvWDFCKV45E6ZNwXYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVDzaWsh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B61606A31A;
	Thu, 24 Dec 2026 12:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVDzaWsh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE431F000D9;
	Thu, 24 Dec 2026 12:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116629;
	bh=1IaQXnTchiFpQk/ReS4MDKNj8dnIfHQfC/7o5ZfX4Dc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oVDzaWsh0gijvS+ROkH8pAksBW8nbScbWAJJ7eTqw2YJwfiRB9j6E7EFrL71OFcHl
	 V+yR5rOZ3BURC76oJ4Ak+iLrFH3/4HemJrf8y688CcZaqVBKKPASo0aUajE2gr/Y5C
	 0OHsiJ4DKLXw//jdrnY3U7ebV+WzO9AeU12ZG5pqhOICXTJbFAzkIsHmFhKhKpI6Br
	 /uWzNN6saPQ9NFX1an8DqIbO8F5/n9hcuidoFC9phhs2lyYJ6nKasYX81O7R4+ahLG
	 C8irxAE5iBnVd1pnyliHhe5KP3vgAPA9VqOKcDmAFNa8ndbWQsXj5XQJpDJGDoIpVy
	 Tgb/TdhroUfeg==
Message-ID: <9318c3fd-fa8e-4b37-bcc2-4dda66fbeb16@kernel.org>
Date: Thu, 24 Dec 2026 14:50:23 +0200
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
Subject: Re: [PATCH] media: microchip-isc: fix default gamma row for SAMA7G5
To: Balakrishnan Sambath <balakrishnan.s@microchip.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261202-isc-gamma-fix-v1-v1-1-3862e1f60842@microchip.com>
Content-Language: en-US
From: Eugen Hristev <ehristev@kernel.org>
In-Reply-To: <20261202-isc-gamma-fix-v1-v1-1-3862e1f60842@microchip.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 09:02, Balakrishnan Sambath wrote:
> The default row of isc_sama7g5_gamma_table is labelled 1/2.2 but its
> 64 words encode the 1/2.4 curve. The output is brighter than the label
> says. Regenerate the row for 1/2.2 with the same bipartite encoding,
> so the default matches its label.
> 
> Fixes: 91b4e487b0c6 ("media: microchip: add ISC driver as Microchip ISC")
> Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
> ---
>  .../platform/microchip/microchip-sama7g5-isc.c     | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> index 9e78ea07b013..f5968e3b388d 100644
> --- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> +++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> @@ -321,17 +321,17 @@ static void isc_sama7g5_adapt_pipeline(struct isc_device *isc)
>  static const u32 isc_sama7g5_gamma_table[][GAMMA_ENTRIES] = {
>  	/* index 0 --> gamma bipartite */
>  	{
> -	      0x980,  0x4c0320,  0x650260,  0x7801e0,  0x8701a0,  0x940180,
> -	   0xa00160,  0xab0120,  0xb40120,  0xbd0120,  0xc60100,  0xce0100,
> -	   0xd600e0,  0xdd00e0,  0xe400e0,  0xeb00c0,  0xf100c0,  0xf700c0,
> -	   0xfd00c0, 0x10300a0, 0x10800c0, 0x10e00a0, 0x11300a0, 0x11800a0,
> -	  0x11d00a0, 0x12200a0, 0x12700a0, 0x12c0080, 0x13000a0, 0x1350080,
> -	  0x13900a0, 0x13e0080, 0x1420076, 0x17d0062, 0x1ae0054, 0x1d8004a,
> -	  0x1fd0044, 0x21f003e, 0x23e003a, 0x25b0036, 0x2760032, 0x28f0030,
> -	  0x2a7002e, 0x2be002c, 0x2d4002c, 0x2ea0028, 0x2fe0028, 0x3120026,
> -	  0x3250024, 0x3370024, 0x3490022, 0x35a0022, 0x36b0020, 0x37b0020,
> -	  0x38b0020, 0x39b001e, 0x3aa001e, 0x3b9001c, 0x3c7001c, 0x3d5001c,
> -	  0x3e3001c, 0x3f1001c, 0x3ff001a, 0x40c001a },
> +	      0x780,  0x3c02c0,  0x520200,  0x6201c0,  0x700180,  0x7c0160,
> +	   0x870140,  0x910120,  0x9a0100,  0xa20100,  0xaa0100,  0xb200e0,
> +	   0xb900e0,  0xc000e0,  0xc700c0,  0xcd00c0,  0xd300c0,  0xd900c0,
> +	   0xdf00a0,  0xe400c0,  0xea00a0,  0xef00a0,  0xf400a0,  0xf900a0,
> +	   0xfe00a0, 0x10300a0, 0x1080080, 0x10c00a0, 0x1110080, 0x1150080,
> +	  0x1190080, 0x11d00a0, 0x1220074, 0x15c0062, 0x18d0056, 0x1b8004c,
> +	  0x1de0044, 0x2000040, 0x220003c, 0x23e0038, 0x25a0036, 0x2750034,
> +	  0x28f0030, 0x2a7002e, 0x2be002e, 0x2d5002a, 0x2ea002a, 0x2ff0028,
> +	  0x3130028, 0x3270026, 0x33a0024, 0x34c0024, 0x35e0024, 0x3700022,
> +	  0x3810022, 0x3920020, 0x3a20022, 0x3b3001e, 0x3c20020, 0x3d2001e,
> +	  0x3e1001e, 0x3f0001e, 0x3ff001c, 0x40d001c },
>  };
>  
>  static int xisc_parse_dt(struct device *dev, struct isc_device *isc)
> 
> ---
> base-commit: 0b19af378cd5004bdf6bfaf7b3809fbbb0711a9b
> change-id: 20261202-isc-gamma-fix-v1-3b1868e615f8
> 
> Best regards,


Reviewed-by: Eugen Hristev <ehristev@kernel.org>


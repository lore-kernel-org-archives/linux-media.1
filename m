Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.90.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318123;
	b=h7tz3CUzekP1jHcgz2b+Gsy3SolUl7wQ1NLVanY4kalrX6+Zp59bPWZxNCq1oCRjBMAP
	 t0UKCRuy97jXp6PUc9Q6ICkfBp6X8FBk3zBhO9ao/EFJFM4dpBBPeKQZ4Sj/rr9r+Rzy4
	 iFrzw9pd7oNuahswzRO34izG0oNsda6w7A/amXcifdiztV1cX3oL8CfMokTSl3u/A8dUZ
	 2QtF0UYIKECOpQl53PKlRh699yhIkqeKKAbAXHLEUuqMM8LpUvWMulmCPjGQAb+o3yOVc
	 QsG5oA5heHyLffcelnRk0NGovc1cmrL4byyZRnDZO2SIZ5VAKDKJ+4HFc5W4j1OjS3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318123;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-JNJ;
	bh=zfzeFCfV8HC+LIZrly410psL/h5OnJxSpl+VTc5bpRc=;
	b=h2yu1IZbYGtfv5ftaCI3OVSCEDkUcRQzPZAQImisJd0vuXOcYKFDSKMCAE3FZgx4IuQ3
	 EBjR5H533oyiiF34O3/jAVroSbMKNbCL32yY2s3GNlkJYzHFkBUMAh93iluWea3kjRa+L
	 LdM3x5kuHKB8LgnzPF+fpoEmhicAqqQ0Y+ofeZEwzY8/nMQdwzPpePfhLXFwKI805CczT
	 0lnTtESZtyo6rAIrEyq2T3yt1Fs/Oq/mQeatpis7QfFlio0EMMHSnOB6AZCJ2XeFZO+x/
	 iIaPBs/aXEi7YOnqmToIE6MYDXiKH3XOk2GeAqyFcSMFA9WUbv+NoIAaqTadoljxPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dxdmail.cc;
	spf=pass smtp.mailfrom=dxdmail.cc;
	dkim=pass header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=dsC3bHF+;
	arc=none smtp.remote-ip=57.103.90.201
Received: from outbound.ci.icloud.com (ci-2006g-snip4-11.eps.apple.com [57.103.90.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C2C606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 20:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=dsC3bHF+
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-10 (Postfix) with ESMTPS id B87C418001BC;
	Sat, 26 Dec 2026 20:48:40 +0000 (UTC)
X-ICL-RepId: 01a2b41c-dee2-74c2-9e7b-55f66aad7484
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dxdmail.cc; s=sig1; t=1798318121; x=1829854121; bh=zfzeFCfV8HC+LIZrly410psL/h5OnJxSpl+VTc5bpRc=; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:x-icloud-hme; b=dsC3bHF+n/UoNS5rqW4vnqq2NiWQ1ciF4mmrsuKHCSiaEtm+Mk3F1OJ+KGkKI7zVYyyoI/dvpOp2eJrziAbcc0GhuUrK2lYcypCAev2EJaa9beAyW0bEeI9PEA9hZdpH8pGubyTIaRiswCI38IkytQfgqV08uxUwCK1YxTbtOfi/wi0lmmsKje0mNZsS2YgRe93Df14JXXAdwSzVKeV6zq8mzM3jNB0uhrrEzM2nTFPz+5tQsjXQcKXGq810AvNksOEqpUJlTLAF9fGDpiPy1Jl2iRGHXhqwL6BOkP1DVtoMjNucJZP03HFYot/u/uUkSbVAAjDZzbafRG4omJqjpA==
mail-alias-created-date: 1790174225171
Received: from [192.168.178.181] (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-10 (Postfix) with ESMTPSA id F3CCF18000A1;
	Sat, 26 Dec 2026 20:48:38 +0000 (UTC)
Message-ID: <3e0da81c-2a4a-4047-bba8-15b872370d77@dxdmail.cc>
Date: Sat, 26 Dec 2026 21:48:37 +0100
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
Subject: Re: [PATCH 2/2] media: i2c: Add SK Hynix Hi-1337 image sensor driver
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Venkat Yadlapati <venkat.yadlapati@yahoo.com>,
 linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261226-hi1337-v1-0-0304832682ab@dxdmail.cc>
 <20261226-hi1337-v1-2-0304832682ab@dxdmail.cc>
 <1cec0ad1-db97-4a86-bace-82edd9031608@oss.qualcomm.com>
Content-Language: en-US
From: Nizat Mikayilli <nacht@dxdmail.cc>
In-Reply-To: <1cec0ad1-db97-4a86-bace-82edd9031608@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 6O5QszfakWWkUcSnCx4mALSxzUV8ZOm6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA4MiBTYWx0ZWRfX1djsMGuyMs0y
 vSTMkgL1vMyoinUEPf20KiAqkegROKuJYBN0NEnpRCZexuaGgp6oNOQKo3XHQu5yXnQEGR00xq0
 /l1nkAmUJLZVWxeVNVX4g05zJCI4zaQ2RPx1LhtfNyL1PVSmWKbHG3qkXRRTCAT0U/OXYh/NBWr
 KczfqeWHQZgtmA6NY4qMCzP1Q31E7IyX3/B5T+cnUviXOn/TqIzIqRxrUtQxB0du/z/IStvBjeq
 ynxHtz2j77FebjHkenQHr0AOEkMaa/GKfCgPSqWlTlIhjr0WwB+4/gQZQV87tSa6xqCJsodB8uB
 G3TIJbpQNHwzWq6+BEUn2OLWCrB3DKQvuTcRd0SJXBZrks9ecsVzUOv3xhH4Y8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA4MiBTYWx0ZWRfX6Yp5zPetTwUL
 Dgi097zUMZKVdzs+vzkOTVqf1zROcT2tY+3xHM2hl6Z9Uk4D3KOm4FvkbH53/dVZPvTStISq+g8
 0Hle/0haxEcyM6wORVtcEYzbM5yiIqU=
X-Authority-Info-Out: v=2.4 cv=Cv8q4X4D c=1 sm=1 tr=0 ts=6b302829
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Lz8lNifEoAKVmCoaIBl5:22 a=BNv5N7yem5ZazZjAFbAa:22 a=b8iX37R2JA2j8srVOXgA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 6O5QszfakWWkUcSnCx4mALSxzUV8ZOm6
X-JNJ: AAAAAAABai/jBBVsqlgflxgHNsvfdXBp8U5X81ab3BhgqT0zZ3pDL0vwPuBuUYR5QY5yGx
 2YpWkTy0eYU37TUHNJmI8w9oAr7m8qWVmNMNSA/T6mPL/uE4S9N0n9Kat++7dLIfHv0vkt
 PYoZ3pYxe25h0hBWCgyS2AAxB/3Q7vPexN1UxE3dhT8/SaXigFIuCKYpRVfJA2Ec++wuKI
 DyoPaxsAUj7+yKjT9pE4h0B6J1Tfsg3ecwX15XFB3n8SIO7YzkIhftQ8TV3b4Mu0Yk/iC+
 T63kNa5XKxVLlf4FWZP5VFGqjD7cj6Sm7Xpt0fuAigOaCDu3Ppl/3/5hm4gCSsu3L1otEE
 Tz3zKEcXqFUZK5JjZM1SIa5wdJGU3YNImHrqKsBMzfDSBSl4b7snhvCJoc/yeO6f++c0tK
 QPmM03jXinJPOZP2OOcar5qZzXKKLBz2yB+2rFC22+HtHo1kKmNPeTFgGS1KqxWox9W5Wa
 VFBaOyfYzYd40nZg5C2ZkR9AfWN/YZGsXc0wXfL6VuWXKcPYg0W73YZ7BGorh3sFqTlPmS
 0LIKJjKdUmG/aqlqe4vwhQSLH7pTJWKXX+374s3wh8SMNqc+/T+Rt5XV9WW3HgFvFdX8hs
 QCsevbvIV1RI5LDOcalsuNRdFeC3M/g0mR5v+1EMboD+7hldf2b+VNQ4Rq0rXjRnZ6paAr
 /UxDTjUJ+QXVR+BrYx7PpnlgHXz9XHYdy0DDqEKVqUcFAi+x+z8ev/Y2OVvPAhX9tFiVgB
 2Lf/T8MLMzg9hqNmNuc4iziUfgAr99W8GwwLZKVfSQuspnmHBJAGYgjZgwtNe+03XHPHfP
 X2vYRFQAb6OFBUkMuHhEZV+iwk8xtBvtfgIpsampS5hXhUGtN4f3HLivgGA/15ALZCNy7z
 GJc3PVhKttpX3rUbX2H8LQxh96tiZ/m35aRvf4FxmAZUnrzwz+xyKNX5hiR6OG7rfoRQww
 sT8diTdIiWaBRgaDFW7P36hM7a4ld8PUFvelst9OrbyAw7XVqEqKvEuWPWGZgLEIDiXgfi
 oReqj0ih/acSTH/bT5QZztaJWJZo2zBshyknYtTTt/HkJnUOJ3NKptS9KSACkcs4mBl+9A
 enWJ4kd8A3z1rp4btUZQZwu1TnT6HzsuPQuYeH21dpmGMG/f5bjdwb6fbi+89sqxHVG3Rt
 bPJUH1pJE/nL3u+st+ZsQaFNRGODZ4EhmYwEkHndm9uODHT+A8Ygv9roXymjrf1jjXDP7+
 qgzs1b1ppYG9Lsg5aNp164fV/L34p1379X3dQh8NetHh4uoWwJemdwAm24y46d+2jN6o+R
 waVfmRB4Y+RfjEfiU3t6NPvwqNPbl+WeqGOwhjEjFnPH1DXgg=

> So despite the merging of the v4l2-ml-sensor helpers not being a done
> deal yet, I hope you can give converting your driver on top a try.

Hi Hans,

Thanks for the quick look. Sure, I'll convert it and test it on the tablet.
If something doesn't fit or breaks, I'll write it in your thread.

Best regards,
Nizat

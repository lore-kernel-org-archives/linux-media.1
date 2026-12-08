Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739176;
	b=UT2/iYd5ACEy9GIWRSZdJhJfUu+wFSyUVcaUWeIUMR76R00NCYuHLLudEj9yzzEwQcJG
	 jiyF6UKu55DF72LvnDoMcrauXQ2pxPP1gBAY4wwjkT0HgpjBRySNKqGEuQMw370jHdSGH
	 zPGH9UD4Xj5ATfcqE9yCJRtRyaE4awZ5o14gJ0dMMwgYtDUpHNQS20vZkhy81UQs5BFUZ
	 kF5HxJk5oUdhCHT8ApQBd4BRKtxYvrpgu7cGqnli2IVlZrVH8F+A9Lm4h7DlAP5Nt5O1z
	 nvMwgGBFFopfhq/3luEP3pDNrbhQ9gaSe5A+hLBJVB9wChKrZeRp6tGC64vwx6cn3Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739176;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=6bJ1d2v/gGDeIICvoQQuAmuiqVakixG+pMOoDOm2m8s=;
	b=R+LDf6bF3tMXjMm24pGCKCUDQqQmVhM66tLEzdGdD7uYfEqqJ1lDl4FmJ0KZXhbbJRBG
	 IZadRz8FANbSvpDDxZvgloxqfN1owPzA430uhd+jpH7R/t2MCdlDAzTOemDg8gYp5uZZE
	 odYcRu23p/TfOlpVBNFJYbcCNSPo3Z8M7O3iGhZmHfAlsTpJlxrjWvbqwBTq9c+VACpA/
	 YUsmmOmFfVzppdIYu1xTWRuaIemi4AgRFS0QTUvpPN/CfdxVROsoLbQ0iMOFDtb+E4D29
	 9f27VqgFLZGSE8gnZ/qoN5Ce08Bui4755/JH9CHtRFqsrXACaduorhBiFob236wrm0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Qe6bb3g2;
	arc=none smtp.remote-ip=62.149.156.101
Received: from smtpcmd10101.aruba.it (smtpcmd10101.aruba.it [62.149.156.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C0E606A687
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 14:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C0E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Qe6bb3g2
Received: from [192.168.50.196] ([82.90.245.77])
	by Aruba SMTP with ESMTPSA
	id avvxxTz7rW41bavvxxF7r7; Tue, 08 Dec 2026 15:12:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1796739165; bh=/9AxuM3g2k17Ae6JHv3F97Il663JdguvxpDM2DzGUj8=;
	h=Date:MIME-Version:Subject:From:To:Content-Type;
	b=Qe6bb3g2/vKklpu7yvpVSRPxUL82EsLe5M/BJydcsmlV1HIAjeAioNjhIcMXSjXdN
	 eK0OLskp0M5NxM7XfSG98aBbuiLl3jh2QIzdHvyX01wpIDlnxzU/atFL9V82eSRqt7
	 MRSM0wTVgH4mbbljGqnpOga/D9RF0Hgk3pX1QSSQfgux5G5LXaVEkXnLQ1x6gNh3hv
	 NxL3FYYP1L11jb0xixooqV1WnkNjoY657rxVCtPnZr4YQVFCsJ/BeVYZBHRcMdTd32
	 wId1KC5T3PYUepgaKraDoq/PvDu/G4k+vPuPjUqBLCzQ5Ljy46bCnAj3AsyH5TGqmV
	 0CymoELaiV64w==
Message-ID: <b5c0aea9-6c55-44da-9c35-d39cd578d97e@benettiengineering.com>
Date: Tue, 8 Dec 2026 15:12:45 +0100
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
Subject: Re: [PATCH raw2rgbpnm v2] Fix sign-compare warnings on 32-bit
 platforms
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Cc: linux-media@vger.kernel.org, Sakari Ailus <sakari.ailus@linux.intel.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Paul Elder <paul.elder@ideasonboard.com>
References: <20261206154500.187343-1-giulio.benetti@benettiengineering.com>
 <20261206164303.1570127-1-giulio.benetti@benettiengineering.com>
 <20261206174822.GA1344126@ragnatech.se>
 <008cdb02-c41c-44d8-ae8a-4a6a6ec9b43b@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <008cdb02-c41c-44d8-ae8a-4a6a6ec9b43b@benettiengineering.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfCTNsjKtibvzQD6gtI7CBenfpvDu69hkOUaMCZtGehEz/W+QNIAQtA+/1U9L76v8+tTUpjow0mP7SpPuvs/OyDttpxtKbwFgkO46w3XZQtmdktcwyzki
 W/lN/iFBKPkwd9zuRfRErEZnKislgOq0/SVqwBLBptAeodEAHx1Dpf8KFAJnN4qIgZce3gXwcmpfhAWKMw2MTEKhmSp9lajYzd8Gb72S1yLVF0+Jtve+tn1N
 7tWSYiZNAvXceWrohgYiyn8lByRDnZ05JYRUn8FoSohKHkdGuAa/+OvFm9z10QZQMYhEWW0jyP5b1qhvyJzfN6Fd+7IXIVItbaIO+xtgywXWEqdgj9yyvZb0
 3wGcGVP0P1l9z6FuOgz0yG8WIlv16eqnf3U2tqrq5QJtc9i+BfxBcHWm/sWfjg7CPB/NXLxC

On 12/8/26 3:02 PM, Giulio Benetti wrote:
> Hi Niklas,
> 
> On 12/6/26 6:48 PM, Niklas Söderlund wrote:
>> Hi Giulio,
>>
>> On 2026-12-06 17:43:03 +0100, Giulio Benetti wrote:
>>> On 32-bit platforms long and unsigned int have the same size, so
>>> comparing the long file_size with an unsigned int value triggers
>>> -Wsign-compare, which breaks the build as werror is enabled by default:
>>>
>>> raw2rgbpnm.c:173:36: error: comparison of integer expressions of 
>>> different signedness: 'unsigned int' and 'long int' [-Werror=sign- 
>>> compare]
>>> raw2rgbpnm.c:185:23: error: comparison of integer expressions of 
>>> different signedness: 'long int' and 'unsigned int' [-Werror=sign- 
>>> compare]
>>>
>>> Check the value returned by ftell() against UINT_MAX right after
>>> getting it, and store it in an unsigned int variable, so that the later
>>> comparisons are between unsigned values and the casts can be dropped.
>>
>> This is reworked, and also addressed, in a series fixing NV formats [1].
> 
> I've completely missed it. Thanks a lot, going to use that one and send
> a new iteration to Buildroot.
NAK: The series drops one of the two original errors, but 
get_file_size() still declares long file_size and keeps the > UINT_MAX 
check, so the other one now lives in the helper. So I'm going to keep
my patch as is and once you release a new version of raw2rgbpnm I will
rebase.

Problem is that you still need:
```
--- a/raw2rgbpnm.c
+++ b/raw2rgbpnm.c
@@ -78,7 +78,7 @@ static unsigned int get_file_size(FILE *f)
  	if (fseek(f, 0, SEEK_SET))
  		error("fseek");

-	if (file_size > UINT_MAX)
+	if ((unsigned long)file_size > UINT_MAX)
  		error("too large file");

  	return file_size;
```
so I suggest you to rework your actual patch and send a V2.

Best regards
Giulio

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738591;
	b=qNJp36zeW1zzgyibhVPPPDNXnKCMIpNZmgZwclSu6Qvud+AdseNY+37GuDV0NEYB5Gcv
	 fclf4cI1+dnRB6kLC11EF57pVNZ6q8LDE7UHmZG0eU/OwegH7kezXOj6zxzyqrxAkjNFM
	 hsiqAltQqw56c6dP91lpqaRH0/EbiccUKQkZiY4VVgQCxwvW9h0/ACvIiUzQzO+O0TYTa
	 wIilVyw8hnH/gXTnpbRKzA6Exn4S2zR+86Pmg8enEIb+AucMZVH4CjPE5dM5j1MWrINH/
	 5secTdQQwN52ANVlwD4sGOryjMkGOd4OurHpFxkCAiNkGCo1YzrIGPk+ImsUVIQldfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738591;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=eM/KvNOwG1ArZA1Uiu39y6njtcLW7IF+X/ljeN6rOlI=;
	b=C7ue3tG939LMXcjOSli2yDSnQONotOuXEdall5uQJeat+Q4D5+QC3y0gLKaUERS3pDtj
	 zF1KH58v9Jn54RCM7sQHcEKzTuKZjTDlhnANut8lzoj+u6uH1ycpI1JTjYjcpHtmXpgk9
	 N1h04n/klUX8Zhzt3gLN+ALNr6J3p1EXB92lOZNmRsHFJNCT4waQb5c4gvRi564yNK4NX
	 eVvrMTZr+aTAzBPwjV9VLPeYkLFkeJuiYH2oJlgSGeZcqIdki4Y53lc3XscZk7AF3uQGZ
	 Udpf5rSI/NrYHe9uvo2FVRR5Nak+cHOwzfM0rmq4bHgqAU31pKs4MYi0eMoiouJRy3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZZDEOz8o;
	arc=none smtp.remote-ip=62.149.156.102
Received: from smtpcmd10102.aruba.it (smtpcmd10102.aruba.it [62.149.156.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3552B606A32D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 14:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3552B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZZDEOz8o
Received: from [192.168.50.196] ([82.90.245.77])
	by Aruba SMTP with ESMTPSA
	id avmWxTsK2W41bavmWxF6cg; Tue, 08 Dec 2026 15:03:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1796738580; bh=16B9jS1so/elV87G1+J7vRpEnxxJ7Jk8VgV5N5RwXoE=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=ZZDEOz8oAygytLMeQHB2vHSEuuD9pYVpPw98kF/lj/ui5blkOvxiOCBB4hIorJDSf
	 QHEU7ruSkiyh0pFZREmHpBGyZ4yDuR0rMWv4zNptomEk3wT/qW/g8mENY1EYs8jzGS
	 4WEUZUVeumBLMq0Z6OJ1omhHkzeYG8x3BUDjSt3oeuPGjUtH71a2xugDQLi7Te2rf2
	 qTunGHvt0jf7pvgfy/n2JxJ2x78aQYa/iqKK/S+x/4PVfE3qMOoc/+47jiTQr9PDlk
	 c37xsxxE5Hd+TiGUtOW+ttOjVJ4S+/cHfSOi2fiUrPX4s315B/1QIjJIpGFb6GcZwV
	 Jc9bYxDYui5ag==
Message-ID: <008cdb02-c41c-44d8-ae8a-4a6a6ec9b43b@benettiengineering.com>
Date: Tue, 8 Dec 2026 15:02:59 +0100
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
To: =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Cc: linux-media@vger.kernel.org, Sakari Ailus <sakari.ailus@linux.intel.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Paul Elder <paul.elder@ideasonboard.com>
References: <20261206154500.187343-1-giulio.benetti@benettiengineering.com>
 <20261206164303.1570127-1-giulio.benetti@benettiengineering.com>
 <20261206174822.GA1344126@ragnatech.se>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <20261206174822.GA1344126@ragnatech.se>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfGO0IKKa92ElVt6L6LVGmPGX/L0rA+K0f/OM6V0xhB53kb1z3geoPqt5MYhLZ4TD9Q5K5pmXaL+ofkcLmTlOqyveScOoP8iGnYsjOHUfey2MHqEFo9XZ
 AkM432OjXZzlGU+cocUWw86BdzHOH1TydtgpHw8z+p/GzKAt6AEr9ygpYBNuZYSlUj+FH9UculQ6QZQqMXuGbkIHRqk2YxS0+1PtQofjDkuX7gQmbEijTmuI
 cs1hwI6ukmurN7bPCp9A59iVJhLOx4eFhZRLyrGYUHFCFjuJ0InvVWr3B0va0ElDukC1EUtEmiDDABcL59eev7G8/Ed6XfHrBBfDQQcbEKixLBcuaNa5Ozxt
 uCKFqdBY1rIgU+6qBcrFgd/bILcuY4VOi84yj9GyArpnYA1Hnay8/JKXqqadkgyx5vEZiENo

Hi Niklas,

On 12/6/26 6:48 PM, Niklas Söderlund wrote:
> Hi Giulio,
> 
> On 2026-12-06 17:43:03 +0100, Giulio Benetti wrote:
>> On 32-bit platforms long and unsigned int have the same size, so
>> comparing the long file_size with an unsigned int value triggers
>> -Wsign-compare, which breaks the build as werror is enabled by default:
>>
>> raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
>> raw2rgbpnm.c:185:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]
>>
>> Check the value returned by ftell() against UINT_MAX right after
>> getting it, and store it in an unsigned int variable, so that the later
>> comparisons are between unsigned values and the casts can be dropped.
> 
> This is reworked, and also addressed, in a series fixing NV formats [1].

I've completely missed it. Thanks a lot, going to use that one and send
a new iteration to Buildroot.

Best regards
Giulio

> 1.  https://lore.kernel.org/all/20261021191551.2975000-4-niklas.soderlund%2Brenesas@ragnatech.se/
> 
>>
>> Assisted-By: Claude Opus 5.5
>> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
>> ---
>> Changes in v2:
>> - check file_size against UINT_MAX right after ftell() and store it in
>>    an unsigned int, dropping the casts, as suggested by Sakari and Laurent
>>    on Paul's earlier patch for the same warnings, which I missed:
>>    https://lore.kernel.org/linux-media/20261111012621.1701729-1-paul.elder@ideasonboard.com/
>>
>>   raw2rgbpnm.c | 13 +++++++------
>>   1 file changed, 7 insertions(+), 6 deletions(-)
>>
>> diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
>> index 0c71be3..fcff6a0 100644
>> --- a/raw2rgbpnm.c
>> +++ b/raw2rgbpnm.c
>> @@ -159,8 +159,11 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
>>   	if (!f) error("fopen failed");
>>   	int r = fseek(f, 0, SEEK_END);
>>   	if (r!=0) error("fseek");
>> -	long file_size = ftell(f);
>> -	if (file_size==-1) error("ftell");
>> +	long size = ftell(f);
>> +	if (size==-1) error("ftell");
>> +	if ((unsigned long)size > UINT_MAX)
>> +		error("too large file");
>> +	unsigned int file_size = size;
>>   	r = fseek(f, 0, SEEK_SET);
>>   	if (r!=0) error("fseek");
>>   
>> @@ -182,11 +185,9 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
>>   	if (!line_length || UINT_MAX / line_length < *height ||
>>   	    line_length < *width * bpp / 8)
>>   		error("stride %u is bad", line_length);
>> -	if (file_size > UINT_MAX)
>> -		error("too large file");
>> -	if ((unsigned int)file_size < line_length * *height)
>> +	if (file_size < line_length * *height)
>>   		error("out of input data");
>> -	if ((unsigned int)file_size > line_length * *height)
>> +	if (file_size > line_length * *height)
>>   		printf("warning: too large image file\n");
>>   	if (file_size % *height == 0) {
>>   		padding = file_size / *height - line_length;
>> -- 
>> 2.47.3
>>
> 


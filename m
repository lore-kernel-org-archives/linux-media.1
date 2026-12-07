Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630851;
	b=G/cZivJ5WbfcsLHVy6090xDnITrfG346v/A46BBvrgIu+yBGuzjt9mvAaAlFdY+ELSHO
	 Gef/TDD1ObMmN2Pj/Au7pn1AD4Ibspb/D/oaeAoMN4FFAVYaBZO/y+PCwjSd2qEgiMvMr
	 On1tiVvAGO9e6Df5f3hkufiarUyazXXABrro+ZjKhGBFUWUODgDZ2e4agagfpLSBiuuBm
	 i1MRfQnc2h7anZUeI14x8FjmWYuYf4NYFeHOPEo+0l9SeSz1qq9wUQg9JHDU/mRhosAZ0
	 dyVJWXjkzPWNtHdxfxcjYUaFTFxqDbpUsbb6g+j/TqIhAPN6UGwTv9Ab6wb05rDmu+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630851;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=8hlddBsH0ZSbf1VkrXWG3GOMkuK70QX88wqi5DOwHGw=;
	b=xIYxCI3ycOdsIU8BlltJi+iMAGPPYBzi0KnGdSk+8SkVByGwSOgwrMUAyhTTsshkjNga
	 zmYglP/jtqWUzpTON00E7L8cP6TECu7f5wuVDLTnWSr5PtLRiudhah2mtgN2hYQ/NdYuP
	 sxm9OBZAld+YXFLijr5/2TZt5hE7s2wXZlVzmANggngZvuyPOHSu72VLkts6Xp42DCnSr
	 f/l9VraCZd0qt7SSnX8dcKtxW4VaCIvi0c98lVX1fnm3+KxrTjuQ255o3mvUNhofDl1uz
	 Kg/b+9shLHc/FQW+W8gA1I+T7mUspu9OfUt5KM2240CpF/iw7c3FREAau2NFOzPnNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=XQRFIIpA;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA33606A32F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 08:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA33606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=XQRFIIpA
DKIM2-Signature:  i=1; m=1; t=1796630849;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:BOrXFmp+mNl2F8yV6hFY8twFSGqy
   ZBjAnY2JCoDWxEt7KkbRQd2NF7dIxynaXm8UC5XvqeXMHLw2vwA26ngxLoPB8/8bHfNMpqMP9bT
   zjbMRFA61HoWP2UIF0BXaIbTAZ2rr2V7PuKgQyOiIQAFYteHZvQBOgVVDNIv2/+WX5zfeUNxvnV
   bmobB3v30Q2bj3vmB4S2ZKVASetiA3ky9NiUrhVm+Q/B4qwyDtnryk0ZMeC0wT0a4N3Fx+cWrtw
   KurlzJEeEh3jFTvfwJv0Xb7ZkH/zckR6BFBoO1jLYk9HDpmMT5loozKpGKQ4rmlVQrhd3rGMQ5z
   zVrIo1lkiue9qg==;
Message-Instance:  m=1;
 h=sha256:
   6MbcfS+2m8HFJINFOM8XgcgqU6aCK7mBr4U1owqd2ek=:
   /vqJo/U6VDrq0oAOK1q04CZrT2jJ37/FUi2qp/EoGSk=,
  sha512:
   IHUnS4qwIrdIsoTZdRdK35KiYRHqJwrlrMhO7j5pxDbf/IGt2W2h2HSBQ0UAQlXT99t3MSfck0XnaDUkkwHT3Q==:
   ybBFwl2Q9F53ezbkkwY7bFQLQFBORdEZCHQ1q3ladk98t8i8dtefV0T42WV5lPpt0h2+JswV+JHPULwLq6edyg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796630828; x=1797235628; i=markus.elfring@web.de;
	bh=8hlddBsH0ZSbf1VkrXWG3GOMkuK70QX88wqi5DOwHGw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=XQRFIIpAyhpj4ZsKgR0VxG4cRBBFH3Vt3NgjHzogU7QsyxKHdY0OVwBUBFMLrf0B
	 KgcjzslAJwCsaHQVqER3rqWQbbui9gdZHXZb0Pbv2tWoDFBfLP4mHuBQKaG5T2lVu
	 SaWpXvp6NYuhZhaO6AXEyI01A62yrrz+HKMS8nSeLExLuiFz8XSHjfvociv6c8myK
	 TwbCX2v+YVd0MtmPSLR7zOCiCmfHygT0gt+laoc5HYt92NTjHoyRRdSdoJuCzuWf8
	 9NPTukpjQNv+cEQQaT3y9mE6aogS8pqdNZyjLj4P6jOZcg2YFWWHThQNl4QJ4I6s/
	 mteLGLs2lPxtOXa0sA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MV2Oi-1xz8AM0ZzK-00NbDu; Mon, 07
 Dec 2026 09:07:08 +0100
Message-ID: <d3915228-c9b5-4fc5-9a8f-0424c90b1020@web.de>
Date: Mon, 7 Dec 2026 09:07:06 +0100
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
To: Yaohan Li <shunsheng1218@gmail.com>, linux-media@vger.kernel.org,
 Jackson Lee <jackson.lee@chipsnmedia.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Nas Chung <nas.chung@chipsnmedia.com>
Cc: LKML <linux-kernel@vger.kernel.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>
References: <20261207070100.2593211-1-shunsheng1218@gmail.com>
Subject: Re: [PATCH] media: chips-media: wave5: protect instances insertion
 with irq locks
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261207070100.2593211-1-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Mmw2O0TFwB3ZEA0EqZAtH2niD8c3O4CwCMb+WTw5apVqYfi/R+m
 N5r94zx0RAc3RTce5qErdrUidpovvjRrZWaRP4CMc/8AXce4SfC3vN0IhTQrZxSLIP4hTCl
 IP+3bvpXmww8GUwChegFjWT0F7nhq5lTMrNUfwK3iblSjdr1xMS/9pde47N8EkX8WBMhGaR
 5VGbZRrhGgoTAV3EgvsCw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:/v7ZUqvhg74=;gVcFqHlfof/cV1R04Q19VVLbrEh
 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
 mbs=

=E2=80=A6
> +++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
=E2=80=A6
> @@ -1987,13 +1988,14 @@ static int wave5_vpu_open_dec(struct file *filp)
>  	if (inst->dev->product_code !=3D WAVE515_CODE)
>  		wave5_vdi_allocate_sram(inst->dev);
> =20
> -	ret =3D mutex_lock_interruptible(&dev->dev_lock);
> +	ret =3D mutex_lock_interruptible(&dev->irq_lock);
>  	if (ret)
>  		goto cleanup_inst;
> =20
> +	spin_lock_irqsave(&dev->irq_spinlock, flags);
>  	list_add_tail(&inst->list, &dev->instances);
> -
> -	mutex_unlock(&dev->dev_lock);
> +	spin_unlock_irqrestore(&dev->irq_spinlock, flags);
> +	mutex_unlock(&dev->irq_lock);
> =20
>  	return 0;
=E2=80=A6

Under which circumstances would you become interested to apply a macro cal=
l
like =E2=80=9Cscoped_guard(spinlock_irqsave, &dev->irq_spinlock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/cleanup.h#L=
325-L328

Regards,
Markus

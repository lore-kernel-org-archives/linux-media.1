Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586185;
	b=AtuP/SpK80oM8dJLtzeEG8zrLFKsxMQov2lSOP2MAaRFEzV6s4y+bWta4zy1syv4H2IY
	 yYy5hTkgrTfuq2PPaye2O9+uRImr+8iO0c381qbFzSWZ6B9eVxWCXMUC7MvX7/u43q7dX
	 aashf+CY8R81B6e7SUJSayqZJBB8klN6F+GKleCtdU0miZSRrobfn+YSMa5azp9ydRC8v
	 gtF0oWouXc+0xoaFSOk81fFJXLHrnVjgYrIzQS3/dJ+Wj3w925v75Sf4DxrhM6nbUPhZr
	 xrtQeS3tZ+9tjltYeifHiOqJx32np7AkTLbRJJ8myk4DhhFkDBQYsGlwJU40Njw9j1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586185;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:Subject:To:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SinxKWCSZmy6Hxtr2MySWWubRIc2WoBQeAoab6l78SM=;
	b=EEeAi8VKWoR8RUOP7qMZMwHBFwOSJrJsbKldAIVeZrclTO9oMAQRUyGO3roCgMdMTPzO
	 9npIrNl2zILAe8yRlnfgv2Yfq6VQBGGg9r+JrxyV6fH1yNn6Plr+iuNYtXCVS+QlW+S/1
	 YUSg58ZjLGGMuX+uH3sdc1+LE1tBAH660vfYnkt08CcaXw//ftt6cqOS0eZKX6MKZNd4E
	 hxv37N9MTR0dApwbTU3c88Udy/UxcRFXDAFaOWIMRdUKRNOsXubfmJho3voH3s5HIssV9
	 7OG8Lh9ysH9OqHHz+N/DDz7PWj1vvikNIeqkcg0sShnbmumU0xcuC/xo6A2HB4P5HLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.net;
	spf=pass smtp.mailfrom=posteo.net;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=egKj3514;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857CB606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857CB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=egKj3514
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 6516C240101
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 10:29:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1797586182;
	bh=SinxKWCSZmy6Hxtr2MySWWubRIc2WoBQeAoab6l78SM=;
	h=Message-ID:Date:MIME-Version:Subject:To:From:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:From;
	b=egKj3514nIVy7b55tXHbrzApxHgMsnKgWwXJzNUs1AOSdKe1ItU4aA+ItB+gybtiS
	 0ySpehhUlrCgk17BFxWPdEjyas/f5bgsuBkb/RYnNskZxIWQ5LN1V/1ujLego7l2hT
	 wt//cJNtUYrLzYC5ZCcgQ18O0Ty7W0dhmaR2/VCqm8FPtuGWIKJaLSnllTKImGu9vE
	 +JXUm6hScjqGti15/KjDZ9Szeja85E+GkORkNQmyupptg+ICy7bEjemSVSuGxUx0Vr
	 uDLhJujaKvYoulo/trCuHBw/SzM5kgnZhYB5aw7A7Zsj4TjrDsCHvwj0IN4H8Ihm/H
	 yZPpXGhdvNxfA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jrMlc5YV0z9rxs
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 10:28:28 +0100 (CET)
Message-ID: <477dd76d-a702-4e76-bca0-927d2505dfb5@posteo.net>
Date: Fri, 18 Dec 2026 09:29:42 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: bttv and saa6588 module fixes Author: Sam Harry Tzavaras
 <fantomsam@posteo.net>
To: linux-media@vger.kernel.org
References: <0df96e27-1c96-4297-9e8e-bfbd7a126b5f@posteo.net>
 <6b24db7f.29ad0bcc.1299d4.b77d@mx.google.com>
Content-Language: en-US
From: Sam Harry Tzavaras <fantomsam@posteo.net>
Autocrypt: addr=fantomsam@posteo.net; keydata=
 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
In-Reply-To: <6b24db7f.29ad0bcc.1299d4.b77d@mx.google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, what I have to do? I compile the modules with my changes on my 
computer and the compile fine, also I test them with my HW, and they work.
I don't know why the integration tool was not able to test them.

-- 
BR
Sam Harry Tzavaras


On 12/18/26 9:06 AM, Patchwork Integration wrote:
> Dear Sam Harry Tzavaras:
>
> Thanks for your patches! Unfortunately the Media CI robot has not been
> able to test them.
>
> Make sure that the whole series 0df96e27-1c96-4297-9e8e-bfbd7a126b5f@posteo.net is
> available at lore. And that it can be cherry-picked on top the "next"
> branch of "https://gitlab.freedesktop.org/linux-media/media-committers.git".
>
> You can try something like this:
>      git fetch https://gitlab.freedesktop.org/linux-media/media-committers.git next
>      git checkout FETCH_HEAD
>      b4 shazam 0df96e27-1c96-4297-9e8e-bfbd7a126b5f@posteo.net
>
>
> Best regards, and Happy Hacking!
> Media CI robot on behalf of the linux-media community.
>
> ---
> Check the latest rules for contributing your patches at:
> https://docs.kernel.org/driver-api/media/maintainer-entry-profile.html
>
> If you believe that the CI is wrong, kindly open an issue at
> https://gitlab.freedesktop.org/linux-media/media-ci/-/issues or reply-all
> to this message.
>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357093;
	b=wKxpgweSLbEQd1+ZHTrI5VEwvgLH0fmX4rLQLt5v0LTyGSVzVaeewAnUM69eCmkKKvHz
	 I5+3o9aZMP0m+u1eZ056twyJmrn/0mRFGP2qRLoV8G7EamT+iUT4HamyAMO8DvJciiJ1O
	 FbzoqzaQacSri3ev5/rTw7MD/XtUswHuFc4IPGuyqqgGyFxW9UPnHEr9S8GwXUwFVirbK
	 obJ+IS0btkPFSC41hDGGk8OzAid4HQZ+r3JH7JN6PGqPyqb7Ebg9R+lpmSRDfefVWxvmv
	 jlLdUAOV/EJRuX3v9K88ehuT4eCyayopWBcf05IOw0U+4AtMZeZHMUn5AhLk5l6b/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357093;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=3Luz4i0qiDRDiNvs7k5WMyz+c6IddIguYwb9uIWGPJw=;
	b=NKySeOyxqLDviFTHRFD4E30REOf9ePeh8xxCTE9KaZPBvMzwRcgstvZTKGNoVtKOsrFI
	 9sn0U7kxY9QYKEHOFjz99Z7vCm7bUR++n9sEvPX3mTsZgKQ2swXNqPSiS8q9i9IeIG2Lc
	 hhCKT54XeSHCTlOOlgA4K5ptFyEqPiKiP0ImVpN7Q11UZR/7u8SlVKlvn1ydTMKHS6GWK
	 7o7OnLFgRWWcxwaZLeGjbnTqYmDPLJ5sIXXdOhYb8nebJL9ayI4UGn2UcHA8o9qc59w14
	 /PmnrcTC4ShCz29fFeh1+aoYNkags4sXxR/Nryfo6xaSgDVc5XWK3ylz7aS3Zuy0f3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=SvSymLEx;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7AD606A321
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 17:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF7AD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=SvSymLEx
DKIM2-Signature:  i=1; m=1; t=1797357091;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:nJkJISTy4vNzt0CaluSbGLQEGo5h
   v6kVTn52jOJldAfQpusNRXrhwhpZ1WNshPapEvmfd06QSafY1csR5KT99D27afj2arvrSna1ua/
   kbcqpyfA0PFAVES1tPFo5VdZdxxjik1wtppx5CPv/7GSR1+cf6+U/mwn/hJKW3rP/BuoXT+yuBX
   OOU6NGfn9HYU4hf/DZKXspkL/GlcMgyFP+5E/B5ETDDY4ffw0m3eiyELvMNJJnLgSPMq8F10SmD
   2Yr5WCyMkajm7tRpgEg5KjF9Q9+VTMYkmYje8Rl+EVClU+h5NlgiPISo/mTugqO9L0JV/GMi4Wc
   MqwOoWaQDKayUg==;
Message-Instance:  m=1;
 h=sha256:
   aUuHSKbrp3LJZBDGuZe5kCIyur+AibdI3yA10W2tyeg=:
   QEZ+yYTWqUS0k6GSHGhQ6WmjfBj4uunPZjctAqHBCLM=,
  sha512:
   6qJVkkq1f13mI9BsChYu+xQQx9S4KLuKYtQuMHeJPA2KB9+lOZ0XlXpaCTQP4+bl+5yFQ1R5bZv/4gzDjHZ5dQ==:
   mWpRWFw5PcekY1T6LmoUvExaSp3Qy7EU/H8DHKMlXU0j2atmeo7thUkoy83m9ylYsW2chvU+p1ahwUngQnm7tg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797357079; x=1797961879; i=markus.elfring@web.de;
	bh=3Luz4i0qiDRDiNvs7k5WMyz+c6IddIguYwb9uIWGPJw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=SvSymLExz2GBU8GDEO6BsAzh8RfcG2lDwdqJOU+s07/XOhNPqo+/XjxLk+6e9oXK
	 mrNp3U9sTipq4MNmNcMeNY8I0ytHggHBOsfO+FwKCUfbzG02IzLEOxewGeSk8m4wt
	 ne4koQKdDnotByKh064Ol0foQ4sfbwjfZEZdpPqUhHV/EbpVztoJwmPKfq5tMFazf
	 2zes4VJgihHX0URix8N2BmThKDOZ7TIzvRZeuI/Vv7WYHxazcKNCOaYM3Rdg48gWw
	 t/V/+/naCcGCBtO01bqKrp9M4+5MOrkgLpRlBHGkNTqsjAy+x0Vms/mr6WrrxHS+O
	 0Ss9hWNiieX+q6bX1g==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1Mo6Nt-1yAsMn3UM7-00j5lg; Tue, 15
 Dec 2026 18:51:18 +0100
Message-ID: <343e8f3d-3cf4-40ed-865c-7d74bb12af76@web.de>
Date: Tue, 15 Dec 2026 18:51:15 +0100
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
To: Shuai Liu <shuailiu.dev@gmail.com>, linux-media@vger.kernel.org,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org,
 syzbot+df088ca5706662932a26@syzkaller.appspotmail.com
References: <20261215153440.82301-1-shuailiu.dev@gmail.com>
Subject: Re: [PATCH] media: mc/v4l2-ctrls: serialize request unbind with
 handler teardown
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261215153440.82301-1-shuailiu.dev@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:rKgcIE2+zzm4DcOGflrWERZUzdumovZWdUQQ8Ub4sS7u//SoRDI
 Z4/8cT9lOZYVrigUovuJJeT98jy9JhSxlTpgsC+Rx/z8xL06J34ZMR969kRThgdSJpoj6tV
 NpoxmAAnQPVsg7ERQK+h4ITIY8GMk+D4l6dIVy8NSR0QxwENFOdnTPS9Y96rtBeTIB95+Nm
 GN5Ns3/aakvbWXxtqq2YQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:HwXbFQwxlME=;3XZVJs9rt5hdR14lsKw/XIB03XT
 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
 nIwQacXqwtZAVZxg6xv4BtqNPrR8nJqd8

=E2=80=A6
> +++ b/drivers/media/mc/mc-request.c
=E2=80=A6
>  static void media_request_clean(struct media_request *req)
>  {
=E2=80=A6
> +	spin_lock_irqsave(&req->lock, flags);
>  	/* Just a sanity check. No other code path is allowed to change this. =
*/
=E2=80=A6
>  	req->manual_completion =3D false;
> +	spin_unlock_irqrestore(&req->lock, flags);
=E2=80=A6

Under which circumstances would you become interested to apply a macro cal=
l
like =E2=80=9Cscoped_guard(spinlock_irqsave, &req->lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/cleanup.h#L=
325-L328

Regards,
Markus

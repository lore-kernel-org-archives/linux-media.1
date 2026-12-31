Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736455;
	b=12BZnfMEyU3iBQeMvqKBAfQluaPMdmija9Gl/Ek+RIxw0wXcFbAPrzhHGOHPaWV7f11g
	 9XEOZxrGSboVg4nznNB/ZyC4Dr+jv3IXjuhIZM0OG7Z6nqsBWZW6Belqya4K7nFJaCpIv
	 7DwlY9kXRis76vu5UG63TBMVskafNcaqzC95bQCvheYampLOpfoFULWrLxBxPQZkCVJMC
	 V1zo3wi18QBpxfcrgXee19x1QYSqFZwfJZxnvFHGw5GNeoUkU33E9o9S0imX7bij4Q37z
	 Ggr8eOrczh+SALbcQb/GGM/j0yQ7pzEQsJBqqpy4iJT779OPQB6WNSPPmZ3G/cn9qsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
	b=ck0eBPYYgrIag0PQDMyp5eldHf5hpY+bUpnzGL7s+Y3Ll8Ms6ZG5CoayXAO5tnvCSX3c
	 4qajvmrAVa9y5GO6Qa3OijhHd66JJkVzNPiRXiFM+HnLMmzyiUTddrYkgGWE+dpfRDm8q
	 CaXX7jZGympnC8U3yiNE5mb3uAZ5KEoz+jNEsJBVbvNWu8dAda9ycY/bUzpmIm/DULKmT
	 9ehaADg4Y9O5FGsZx8WvaoLRS+m+RpY3VAEH5nbDTcpz+1a7FwVoGVpaoBTXO1Jf8K8j4
	 +xGFjUiiRroOFL9n3S6jycgtwH4gZWTBpz500elPLYrlkLYpftcQtNIiHSieKnWRXOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMRQQDsm;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A898C606A686
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 17:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A898C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMRQQDsm
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2884616f8f.1
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 09:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736453; x=1799341253; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
        b=WMRQQDsmXGMwUBEnzm67WByrSfRZk50pdvk4Ip8htBDZ8UnvVtZvga+uvPHVf0QT10
         px0G8lL+XNI9kAJyN5tuRFZQdu/ibXDNhMoSX9ap35hr6xMzI6l23HLRrOSc9jpxvuz3
         hKD1yuNxo5A/IkkJEdP3GLRRIAMEc7J904tAgDCbNCqnIgb2czV57gyGZlv390wbI/B1
         27/auk8NDfHG2IgKmQGSvXlAc7w8QE/MUbjhGa6YGJsx80rP7OyDzT1muuCMmvnr8smI
         +PFiTkCiqYL0ajs8VoRUPi2ZyP3dLfcWIcpNPtwrbhGd53gYTnKh7dB2/eCeMDOAv+uL
         RTwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736453; x=1799341253;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
        b=BmZdbBs/zq73euYECr1CTiTXnuiHaZWEXDIFAymvaqKtRFJZk07sEaIYem0E46eHkB
         Ux4js2eAgltTtjOlt1Wl+4SjZZXMLvWECkOpqnQ9xdqAvR2bp0SxDsnfhrbsvOEJjyEp
         WUFHcf9Ym7WXFM7dxYGrpuGIbj+nVerSP6OUZmCF6NRwFWPhaepSKBIAEPex6G7KwoP/
         HB1Th7mX39J/BkCu5RSDna4PdWRaRmwb2KKyotj2usQY3f5a5U6K03zuRLWUpvPwedSO
         FuzsNaEafrvCXsLd0C0l7Sp3/jk6vXM3NDKblxxEVkl878BBOzQKb0FVUHiUXq7SdrgX
         C/dQ==
X-Forwarded-Encrypted: i=1; AL+hErH+Ql52U47VyVfmgTeDIpyQYVmnJlglyxsUYjUhu3/ixcnMCVodc8KW+jzJPHLnp3p8oxM89DBEix1VVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFs/vslrx9yDNrAhM7FVf0c/HizCOrauoxXSgvhT6sPfp4dcyXC
	i5lInzOLkfCeq/QmLRk/tsjGHGCprtZp2aOl55YA2kDXiaWYtWyyMjo=
X-Gm-Gg: AZFdTZf70/TVSEIqyAWQ0o4ryzcjCc3ArQcN7vK13hTy8kmi4ofUTlkgJS0glRAQWAL
	u9jvpdtUzzE/iO0sPu3rfes0w7a9hXA9hHONrZ0dfNV5Q75qzcuD8XPH3w7w+WUKbpLxnYK2sBZ
	IQ91C4O/q2K5HitzqhP8CYbMPrCLzJWUkTJcBV50WSscl4lTzJutfgdddG5c04UpnTB4HXao4xI
	7+jeghQOFws1JYytFFhrOKcEr/ux31IJiKTjJray25Sp+1X7cY1A1rnyQhS7W8iv/PivDXuamhB
	ZZzUP6gHwqPlH8Get3FXBxP+ieOOzYvqJ9nZK/CMA8p0+4oAcVWoSeDyph1EVHO5yWCZ4cBOPbc
	0Ql1HqINusp63Q0JlBUcUBfPUq3zLwTF1rKEhf28mtcXJdJuoJGm67Ppb6PKLyf8J+s2MosXbeB
	LHY9eoJkCixZbZwKSj/VRQe5eGM5eFadFTQBuDx8emfifYOCq+3DiDqjbUq3JOtvbrnbK+BobiV
	1AzXun8L+C1eJQ1q7H/r8b5tsff1suF26z7UjTjaSU21bJj+oQK9ppVl6Zt4hVWghbuNET0QZef
	9zFYL+y5c376RO1sJh8aEnod8H+inkdYTIHqDbNCTTiG/Ry4gt98tiyQkUcJ5fZYGo6OrCt7TWZ
	XPiQdYiDJxTmBMQV9WOwy9vXYlQF6A68=
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr496935795e9.20.1798736452759;
        Thu, 31 Dec 2026 09:00:52 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm57236723f8f.51.2026.12.31.09.00.50
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:00:52 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from
 probe
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20261230-062009-re-ef6aebf6@iav.lv>
Date: Thu, 31 Dec 2026 18:00:39 +0100
Cc: Jiaxing Hu <gahing@gahingwoo.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Diederik de Haas <diederik@cknow-tech.com>,
 Jonas Karlman <jonas@kwiboo.se>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
 <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
 <20261230041724.3140293-1-gahing@gahingwoo.com>
 <20261230-062009-re-ef6aebf6@iav.lv>
To: Igor Velkov <iav@iav.lv>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

You're right, I missed that path. If the committed state has scrambling =
or FRL, the reconnect already does the modeset, so my hunk isn't needed =
for the case I described.
The only gap I still see is a mode that runs on TMDS at 340 MHz or less, =
without scrambling. drm_connector_hdmi_sync_scdc() returns early there. =
If the new sink supports FRL and its max TMDS clock is below that rate, =
the next commit with the same mode switches the config to FRL without a =
modeset. This is again from reading the code, and I don't know of a =
display like that, so it probably belongs with your theoretical cases.
I can test the next version on my ROCK 5B+ with an LG C1.

Happy new year!

Sav

> Il giorno 30 dic 2026, alle ore 05:26, Igor Velkov <iav@iav.lv> ha =
scritto:
>=20
> On Wed, Dec 30, 2026 at 17:17 +1300, Jiaxing Hu wrote:
>> The patch itself is fine, but it uncovers a missing clock: vdec_mmu =
in
>> rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.
>=20
> Thanks for tracking this down. Please send the DTS and binding change, =
and
> mark the DTS part for stable too.
>=20
>> Since this is marked for stable,
>> could you hold it until that is in, or keep the clocks on from probe =
for
>> the RK3576?
>=20
> Holding it is fine with me: it should not reach a release or stable =
before
> the DTS change.
>=20
> Igor


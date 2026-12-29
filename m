Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.67.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547318;
	b=M+UnEbvrSl45kTiURTniHeooGu0dEtASswIdY7ZKhkHtIUmLywxBUbxSQH/FfR9EIXom
	 KmoXqJ4k2GOFcaUzhy2PWNM4q6F/a2h2pA7SYMU4vL6HZ88Es8qSyZ9iE3M186RVa40XT
	 7bORVxWvdZKE4/AEUh5gi4dxtLv1iuw3knEZzaBk+SJd4XVCDWdPnwg6NjviEm+AfcogQ
	 VLhn03K/ZTw+yfJt1V8CPxfvNMq2RKwk9sxNj2fwfVBv5MDJsrVTOcFql2Ghm6nvfW7V/
	 j6AK4bXQIrqu3mK6HZlz7egjmn3FzVdTxG1UrYxXJH4QsbEfo+ID2dI6HM6Ib2n77NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547318;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=LrvABZz5QXp2mW3MB7BwAvtfylDbof7M2hLWNu8X7/U=;
	b=uH/2Pgyy29Hxy5f5w517R8aubUPgLyge1ymCankWP5mhVPAvet8Hc5rwpRQ4ZJ8X3uS4
	 gSZ/C9NrBPxi97XUTJmyv/a4DMGGALTukzLoCvv+uh5gJZTMS7Hsgl9Hll88oCxqirqkb
	 ulwdgWFhYMxTFMGpf82ayWgsS1mK+XGrwQdnRnk4Ok20d7Ymql5MIRV2YXQdt/7i5vUBe
	 BsQGhS9S+tX8s2pfBIgCt4AY6HYvnDpCK/bWQqFzvwntSILkVYCJm1x1uc7PLy5/YOLjb
	 wCwsock01gX+RcOw15GFA71bTA1hG2kOxYfU7K9V0aI+09kOCrrxT+55L61hJhpCMYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dxdmail.cc;
	spf=pass smtp.mailfrom=dxdmail.cc;
	dkim=pass header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=OqH33PZz;
	arc=none smtp.remote-ip=57.103.67.13
Received: from outbound.pv.icloud.com (pv-2006k-snip4-11.eps.apple.com [57.103.67.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BADD606A335
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 12:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BADD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=OqH33PZz
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-4 (Postfix) with ESMTPS id 2E68718001F4;
	Tue, 29 Dec 2026 12:28:35 +0000 (UTC)
X-ICL-RepId: 01a2c1c6-1d11-720b-a703-d87d6ac596b7
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dxdmail.cc; s=sig1; t=1798547317; x=1830083317; bh=LrvABZz5QXp2mW3MB7BwAvtfylDbof7M2hLWNu8X7/U=; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:x-icloud-hme; b=OqH33PZzZYrfyyV+X064BMdpfPkhuQF4LDrE2XyDXQVO3FTbQnAg3V3TiXyA8lMEMUjDx0mVMISlLad+kxOEaHL/CcQLpdH6em17A04EuQnCuSU3/qGOchvMemXs9ecJq32RADju0IpbN1TGqf07tvlccKgaAW/sTCXMbJS1W30hl3dmJgQL5RzraFv9aG495LhLUXCbkHDvzI572AraTzfZoy9WKAkrMlVmgiVxa80190kp6IHY4vCqBmcXV5Jr7+kJtuefdiobfL90nkW2O1nbvPtWo50snPuAfCHbProXOLWAjEdvVhMNczws60U88T+hLCTUN8NrQzkTD5F6zQ==
mail-alias-created-date: 1790174225171
Received: from [192.168.178.181] (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-4 (Postfix) with ESMTPSA id C4A1C1800159;
	Tue, 29 Dec 2026 12:28:33 +0000 (UTC)
Message-ID: <522c9a37-fd37-49a9-a5a0-90559c581054@dxdmail.cc>
Date: Tue, 29 Dec 2026 13:28:31 +0100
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
Subject: Re: [PATCH 0/2] media: i2c: Add SK Hynix Hi-1337 image sensor driver
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261226-hi1337-v1-0-0304832682ab@dxdmail.cc>
 <20261227000729.241364-1-venkat.yadlapati@yahoo.com>
Content-Language: en-US
From: Nizat Mikayilli <nacht@dxdmail.cc>
In-Reply-To: <20261227000729.241364-1-venkat.yadlapati@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: tWzL6oJijOlMzM2jmLUGzlnFeuzKzYLR
X-Authority-Info-Out: v=2.4 cv=UNZIjyfy c=1 sm=1 tr=0 ts=6b33a775
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=c8vfPlyRl1mTKFn8zNL0:22 a=Ov8Tim2OtLt7Q1VHhWno:22 a=vr1T6p2pE82HXza57NEA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX4kQWj3sbeJAC
 J3QS14VMPXrX6ntFnboZvbt38I7K+ozQGVeL7wJJ4wSiWWGQ9U02LkAN5jywVIx1TY7nGI5mGSF
 ktsQDFbrZX8Z+IDQWvVUPsAIJjWLuU0=
X-Proofpoint-ORIG-GUID: tWzL6oJijOlMzM2jmLUGzlnFeuzKzYLR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX4JA+UCQsvqAr
 AtXWpyPfSDSCmG8Bz8dQS0SZWNWY0T9KE/XhI0xVJtr3BFlCa40M6EjtD0uCwU/G3TOpjwNxSM3
 fLmxkPSgnop8Ju+Y+ZG3H7RX7Kz+ecHEmMlrzAz+CvxEGz0DsAkU+IDJuWgQoQfgGu+zCWIkYTM
 ySPPfrLGunDYhdXJ/KVVLUJ9xiaQHDoMlVXaOJn23mfpJtYtF+/R5o1DXrzPWHftAXmiOrdQzu3
 XC8La+BE9u3BgVcLYcqCoyYqs9ZJhk3JYMPjrioKTbQslFYfA/NVyu8Tk8tuZsP2WUY1TlnnMAF
 NZNVCvDRlbY2T5vDLXA6FefKEbiUhwzc2tKMe4Q/39TpHdNU1/vQIsSqhNRDgk=
X-JNJ: AAAAAAABEKq/292neP74rx/3Qk4MVolXgUVOuYDTAyrhZZGwziPC9pTthJgdpgBd7HcmIi
 8i4L0ZGjgjqbBYOR04uGJ+xNhx+BiqPd9SeqGiA1KpKmDLEcN6JItqos78JFAgMOCzojIU
 cgDtDzxsExZa0lGmlnKXohBeppsbRJhQWrH7DgmtqJk6KjpC0fLqyZ5I9HsM7lXqLA0/Ag
 pVws+ef9kavJJA4TVJEQdi4jydTpf1I0Z8Mn4by3c4E9/hYaJm/Ry/qjtv/w9izkPUe+/W
 6tl6kIHpt7xKjazRtKxNBoPgy2YHFfTr0o9eiSseDFvqSkTEOlmBhfKhXmIA6s4D4JNBFU
 8R4CtNiU5CPuKbW1S+X+RHrhwpBdeyLXT30t07hNfz09rPoxNYNu97o42R8npB3awymFJl
 njBwCGwUqD802vz/gbgyL6CkNfbZ0rnUTNGdfsSiI+cnshR5oCmkZOg4bccF2S06EpxgBn
 fcsGXBodSLC525/O6rjYnbSBqXWuIOCgbQT8iuYoQf2IfT4U+0VpicUSHccdaip4D3aV1v
 GiUaEOb7cFZCsUQb6ynH5x9lGGXJo3DYYCgfMkfVkI25frWDKKuiyU60GRuV6Aa/MRuc+x
 srMhk07fT/rUplNTGoLs0ahw+MDWgnZ0Q2kTAT3SPXRZpUfUXBQtrpGfZFmAJDqW9lqjYE
 FHbq2Le8jf2zuft6yshuzobYgD0yH4J1E3csnReEPnM2lU3OLHWKSYXdszMq9V00WpJIY5
 7b1T0x1aRxGkan8+Pua20AEwwvLD8A5wq/WNTsH1XVs1tGKKyX9eTmAlzPj5cA6dZ/u9sX
 c3brYL/pSgf5YZJZalRDV503YjzuKXirO5tlXbFSyz8hGTrViDoT5w0YD71KYKrKPKviND
 jgHNmxCc3h24Tx8xWiHDetJLj0EOr0EhzfA4dH2GlOSVfyY+nVhec3tUD5U3nEoxfrAjcZ
 qRhovqjI+0t3cWCAXethBzmYAVCLxAYOu5La6kkni3Em6Afe50SP1W3uEbiecICTq7L98X
 28KwW8BzXguPq1Ys5SJhNK+v2C0a1APbyxhYm/XDl6LV75SvPAfziT+A/REeQtH5+GUaFH
 Hst4CyW5S8ATv0lfwAjR+IOoD9J2l+nLq4Hd0AKVdZEf3yzs5cWW2fKLq5FUTn4i5yvfkU
 y9UBDLgWm8HH1Btvy2/uV4eAJP4q3Jo5Y5fLERwnMySiVdYiPMI9gxt/TpuqS9mB6JfdPc
 MNQvM8iyqP6cWdpSelZnlg7VMjfnWBe7ncqFdrZFfPKwgD52FQtC8vQOMF8s2/toQCnLqM
 OFOlHbEGdx2BNzgWpzInntkzm3PuQ=

Hi Venkat,

thanks for comparing them. One driver is fine with me too, and it's great that
you can test the Hi-1336.

Hans asked me to use the v4l2-ml-sensor helpers. If Sakari wants one driver, I
can convert mine to them first, and you could then add the Hi-1336 on top with
your own patch.

Best regards,
Nizat

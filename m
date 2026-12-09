Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819818;
	b=yMJOEEP3p5Ga158+rRc27peudqktbm7zzjnnRPyZJOPtbaPK0WhqMdnRf9WWxsqSdXAY
	 D58IjBYlkiN4oBcFdE+Umvoyy9Obn620o06NHVxKDy2mad820t6INnvXne19pQlysyRdx
	 P/XVCLrI4c/TQ3YOR7AFbNS7qsjEehPmG2Mlev1lcexXX3AunxnfpgqQbElquo/I3hI3f
	 fIovImiXwFrRA6eOENTY77k5u0KENBdgSmW2a3RoBV2rRdGwVFmhhHzaEsc27lUGiYyhX
	 wOAQ297EHB8lXkoRT0H2v8o/f8NBh1ulzQd2/Fy6A/TK4jplOkBdqsnqtr0h0xR50jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819818;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=MptPL3VUtT0ql3vfcAqyiK9ufDLV08vccagnE5VtqA0=;
	b=lGSC7Tu27tf1LeldtMuDgzOZql92uTgSeK1pbzKs82T9wyW1ujCBYn2WgfznwInCDlI5
	 9Rq5rnXjRz38gCI5s72A/WCydXVPS0yChzT+ABckoU3JN2GC2Ru9s9b0Q3bHHRyyPn61x
	 FMCuafLjgsJIeDQZehARxT1phR/xBuHsPTeJSoqH1vzi+QNJ6PBk11xj59cKn9Lm2WrOv
	 wNaea8yra2CeviShcZshLwjdmMSaJmS+fDW3T5HM4vUpqyXFJ78GEDeBg/We17Irx7451
	 rHlO5wdhJNFJAb3ML1UpQIvoqGMW0h54YPEz1Jj0KKnwBu2zzvfOtGcUF/GwQs1vufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOiNWvQR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C37606A31D;
	Wed,  9 Dec 2026 12:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOiNWvQR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46001F0092B;
	Wed,  9 Dec 2026 12:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819818;
	bh=MptPL3VUtT0ql3vfcAqyiK9ufDLV08vccagnE5VtqA0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=WOiNWvQRqEiiYd5d6TPwqkKAtP/R2B8oHnuGZs4Hmo9OpCdMXpuXEFia5mWDTYaJx
	 JuWdw2W7EmKE9Bhw8gFcpf3a5myM9cCsNh0YUMRk7eEqTdNX7MlSmUeOknz0KZFCvu
	 9fwuutDGr0CUFkCU4bNiVujbCh/px7l4Pb6xonxD0zqCpYDXZLx4JovOogCRMGya4L
	 DVdaQMNRc92m7ita5kUxph71g0vNHJMBymd7HIA0BrVV76Aq5i+RWoAKoGJfbLHQR8
	 bc32GbruqtVqVHDmNOHCd8+bq0VBeba6FFe0z9P40br+faXUTguYcv7gMWHJv8A/T7
	 tFK4lTuL2ptXQ==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, Jai Luthra
 <jai.luthra@linux.dev>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Yemike Abhilash Chandra
 <y-abhilashchandra@ti.com>, Pratyush Yadav <p.yadav@ti.com>, Tomi
 Valkeinen <tomi.valkeinen@ideasonboard.com>, Rishikesh Donadkar
 <r-donadkar@ti.com>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: ti: j721e-csi2rx: Stop DMA on failure in
 sd_enable_streams()
In-Reply-To: <axlAp5kTxSwir8df@kekkonen.localdomain>
References: <20261104-j721e-csi2rx-crash-sd-enable-streams-v1-1-b77ee38c8dcf@kernel.org>
 <xhkdbzeuezsgo.fsf@mkorpers-koolstof.csb> <axk8wCmvNs-W7B6o@freya>
 <axk_hvHr7LwgxW9o@freya> <axlAp5kTxSwir8df@kekkonen.localdomain>
Date: Wed, 09 Dec 2026 13:36:55 +0100
Message-ID: <xhkdb5wx2pr4o.fsf@mkorpers-koolstof.csb>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Jai, Sakari

On Wed, Dec 09, 2026 at 13:51, Sakari Ailus <sakari.ailus@linux.intel.com> wrote:

> Hi Jai,
>
> On Wed, Dec 09, 2026 at 05:17:12PM +0530, Jai Luthra wrote:
>> The logs are a bit too verbose for a commit message, but I guess the bug and
>> fix are easy to understand without the log.
>> 
>> Sakari, could you drop those lines when applying, or should Mattijs repost a
>> trimmed version?
>
> I can trim it (if I remember to do that ;)).

Sakari, if you prefer I repost, I can do that as well.

I appreciate the responses, thank you both for chiming in.

Mattijs

>
> -- 
> Regards,
>
> Sakari Ailus

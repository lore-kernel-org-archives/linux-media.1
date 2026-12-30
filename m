Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627599;
	b=r4iyLLu0SBZJH70npeXk5q5F6JGwdbxcczmWbktpQro3J9N9nZNPWDL8CSpfYTV+cGh/
	 HlLooEw/m4l4PuBbTZBUwJfJNvWxZrildoBgfe9vdg/Dsd9mF1xY684Y9DD/gXOPrcsBZ
	 FQ7fLLJLpatFxu1D0ReWktTe2SxcvLPWAUGYrmHKVbD3jKeoPuxKXToPUcimmMsOi13HE
	 celyU0PVLz+LbKm1EIueKz/gmOIv3pKO0jljIlDPGGbjF9xRmDx8k3OHtEotwkPtBsQqS
	 cYHAvAc9adtjacJmD79ksZV7hOobMiHfjmClqeCD+oEPEnDlLZllbQWQN8S7E2wE40w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4gPDtZxjK/jiXPKnS4PvOlml/I3SPafLojWkjEuEeJI=;
	b=bnqsLTrb5eq4jmPjNurX3J2DuQ1mJGBH6NjUoaGx7JoooUnGP1DsHxt0CMj/W704E8bs
	 SWj0ePbKxIYlhxCYGrcY4LhrfA9PP78oc6b5LpJG9oVJ/ErozxPaKzL2XABnWWmmXMlMz
	 +QOh9NrAFbBxMI2Iezc3QaF+uSQVLM25R2NDoWFLJRN6eB5dZnICHyAu8ZBgP8Hua3k0A
	 3K49Qs9C8yFF/OgXlaKgC8BGpFqGhpjl1feRRVjIS7P01ZY8T21wdC/iYRZ1qwMFLU3/8
	 lH9kpPP9COIWx3S4VMNd6JfovdmEQoT+aXrTh4gdFUXXlR8YWFstc24cAtLOGimtFxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnT0YQI0;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24BA606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 10:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnT0YQI0
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab8092b33so10810924eec.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 02:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627598; x=1799232398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gPDtZxjK/jiXPKnS4PvOlml/I3SPafLojWkjEuEeJI=;
        b=HnT0YQI0AjkDNv49sP+7EZTxM4EWLxqZbi+BfithIFUJ4bWmgAj7NguXiKC+/aMUU9
         w+tkn9YjtwM0EhTsla5/1BaNc22Cd/SX6+QPqT9RKpk5YTgGNJatPPST46EPF5z9SsDy
         UTob3GZhUlrUxYVyngddyOl6IYhjViSXoY8MTMzqCfd6mGHx+Skkb0aCHghf1rz9KWWv
         0TocfKGqp0cWIIYe+hA+pMKpiZ8NTmfiBMDs2w0wID7etARuXCoOFh6fN5Kew7cw1VQc
         pFoFMfwfffBYTheDQWELu0jIJKAydsRNBSNJRfGo3jeCywVYlzktXN64DKt+yDLVuldz
         WtBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627598; x=1799232398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gPDtZxjK/jiXPKnS4PvOlml/I3SPafLojWkjEuEeJI=;
        b=CaMFpR7YcTN2q3URYoBqe3JQxExDVzpllB6cmr4bheG3GoRROcVX528FhJEljRmaBV
         Fo3EeHCRT774IqlwamcrZ4au9SnayvgVZbjLdEll4B/IZKJCVl6heyJZzqK/pmdewq3b
         ceuwl9rYEy1cxOmb3z94dZX8Gy0slhS3uPaMhxLMBOE9Qhg9tbNJX3H+Qq+cE7cR9FKk
         KLN0zUj5O3M3LOMa+B74o6t9ddW2oLxxYnXt9+8HZfEZMjH2tktKnBDSFRqMS5Rsm1Ee
         xvNMVNU3NA7MLwl/Tkb2lsCAVmjQ+afZqUDcuF1JQE1wxdZ7wy3ntEVchqc+QqaKylS4
         RToQ==
X-Forwarded-Encrypted: i=1; AL+hErGQEF+dVuHSELXChpzRsH66PUs5EzHMYMV0nvV579xICKMMpf0I6s3hU4tgn+Iu8K6U92h+ap1os99hlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHV90zvJISsUylx6+Lndss9Edat3bfgEQtQ92/hltE/GEvnT1EX
	D5bQNerDwo0Ps5fmaN6kvugxsJHLbpS4kjNHwkzZZaPOxmrVtJvKWwLNmgYGOM5GC5o=
X-Gm-Gg: AZFdTZe8v/H6BrIyLh5+3Zxr4NK2nIJy+WCWkEGto7++pEuQfWFO8zyjQaNUbxVkduC
	qc+QLa9HvMJKjRQ4GDUCGgnObCaVBMrSAODWrxJnV72fuW7pR0hVohaurrZMix6Y3H2RIptjDXu
	e0c6F6e7HpTzLPJIpQlJeDOg2iDr+Rx8OmrmEPsHXWp0rJwoOBs7aN1+KdkBiXs8jkS6DaXJPcY
	FbyzIzfwQ4CM8WbTN8shvHm8K+vESuaQsdUHnpxQ2XqpAqRxyUyVQ6tkeicmhReE0J0mk+kNdHi
	CfaaYPnQ86H7dHBsKlbbBFLuhueKzpGBHO0bgvcLSDueo48wRmc4lqeRD6A5qLEl8erkKU+m4+g
	3IftJNuKX44awnbFzMwVhqKzHNepNHyXszcQrbMX1aAKZOuIuVuQGh6mzb/mBhsXYKmJALcpRoH
	dtzjtm7vIaZxAGl1KN9wbq6L9kCu/1NYAfx9DayA5muXUmImEv9yVOYMT1Ohaf6KajjZZLRnkAj
	EbO08xXeT1Z1ZQ7SRacuQPpvsyLPVj7AHm2yddieRgq3z6cvLp1f8RWyRrrYVreYvBRrnVoDFCr
	l/spdR4Q7V1BULlMCe8mOSxccm2AZvRVfALbJgi5yMFlli+RZJOuAF9rmn856V8QTMeF6unnJjs
	C+xNemwZfIzMsuj0B
X-Received: by 2002:a05:7300:f692:b0:38a:808c:bc57 with SMTP id 5a478bee46e88-38b278e403cmr36392198eec.22.1798627597861;
        Wed, 30 Dec 2026 02:46:37 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm38176368eec.17.2026.12.30.02.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:37 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] media: rkvdec: vdpu383: Fix two cases of wrong H.264 output
Date: Wed, 30 Dec 2026 16:16:29 +0530
Message-ID: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Two fixes for H.264 on the RK3576. Streams with a PPS id above 0 and
streams with 8x8 scaling lists come out wrong since the VDPU383 got
H.264 support.

Results on a PamirAI Lapis One, compared with software decoding:

                      none    1/2     2/2     both
PPS id 1              wrong   right   wrong   right
8x8 scaling lists     wrong   wrong   right   right
MPS_MW_A (JVT-AVC_V1) wrong   right   wrong   right

Tested on v7.4 with other decoder patches on top. Without those, all
H.264 is wrong on this board, also on next-20261221. That is a separate
problem.

I can send the first two clips if they help.

Utsav Balar (2):
  media: rkvdec: vdpu383: Write the H.264 parameters where they are read
  media: rkvdec: vdpu383: Reorder the 8x8 scaling lists of H.264

 .../rockchip/rkvdec/rkvdec-vdpu383-h264.c     | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0


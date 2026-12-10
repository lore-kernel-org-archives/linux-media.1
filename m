Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796864176;
	b=nkFOUKe0cH27rm3J481zHa9KBLbMlm7g0nvWKwJlPdlDL4hpyb+8oRHDVIykMKNmQusR
	 nEbKLmanlwW/GOiyhCCuNDjfIhKFg2K/PC6ZwwQLGoLbGKPsOFpNB4PDOoXN30GwQeNOj
	 g8/rdBSFpCNYVtj1zQleng0J5N7g5+I0guFnr7mkNZ6k+1rJpjqDGLl0BNK/PkvdqQ7fB
	 DNYSWbsQ+EfT+eSZDFp6HK0QMBgmZN4jw1mZJUSY5kUUpBMLcv69GPPTDm552w0K7ZwKR
	 5HOAW/fOUrpRUsGvecUcLPCqIbMc/JzN4BUlpPExPo8PoZFIy3YUmlJQNLmS0degXVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=I5Yl+cUTHEKhYNj2clIUCcomSRCh4qPsBuYvjx0+62o=;
	b=XhLdhFpmYu5WCqtptf1qXSKPTdL6jF4cKBpCeDs3uwxGiWqlrwzeVwvku5LL5uH++1Ow
	 e0l0a5Glz2KfGZ48y8B+j+JHWorXmAn3TyLHYD2SKGwXvqkbAY8iz7f5Z3Si7yq0HI0+l
	 PFsxw9+T3E3ls/9g4VNTxGPXAjhjgIiPgDR0emOAwKwaossNeY8LheGYDGFzhNU9R4w7e
	 LPEkELBOBvkoUD/Aiud7oklYhZWO6KupkWZJFzMLpgqYGhx0LvDTxZTl0UMC5DHBSrD25
	 IivDyGSN1lus2QtUWO5+u8X3jz6xt7NIp34YZuFd0sZLxu3KL6hYE4oHBiqusJhpHKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=do9bUX0Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE3F606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 00:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=do9bUX0Y
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d07494b0so5160467b3.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 16:56:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796864175; cv=none;
        d=google.com; s=arc-20260327;
        b=i1noxcZQFuBNMX66uyhsgX93vta+ZYqJRl4arx0asxfSCnTmq9mtgeFcns0juFtkYK
         jD5/kCYfu0boorPxKjljZY9cYqe6uqXHEYnk2mWO9T6dR4839hGpZL6kSiadkRbIvZab
         YoxTUNTrRSo1DH1I5kWsN56K3/yPnyVpcQ0fG5wwazM1nYdaiP44LhsIFLW2EwxbXHai
         Kw3/qMwICvqGxKSCkuy6Ae02wUCiMAZjUsScvLLavjwicgIOjKRJ3BrGUwC61j7Q/H77
         WS/sb0mA0f/6+8sWU6oB1R3qv5UadHf3f0yr+V5gHrcQs16LuQ+0xyeys6avxjv34KF7
         5wRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=I5Yl+cUTHEKhYNj2clIUCcomSRCh4qPsBuYvjx0+62o=;
        fh=PaPRX+W8wGsCtAsAwLIFycHg+cATjAuei9S4Nsqj3K0=;
        b=tCZo9atxKTQD9Y+xlOyrxKhj2fqE2fMPC+hb5MocYW/KK7A9uSPgvX3Uh1kw8ijIk9
         NK5keGzkaiFTMcoRrwtYHhZVmzdM9eLJlpYpnaohN1rN8hy5PvNakclCMnR8aApVZRKB
         ZQypUDcnL7t94RQvJiDeepNJ5NfwbL+SV4K5CghXPo1rMqctvWVA/5KNm7tunhn3zMfJ
         0NRis/LifQpMu59E/c44Je8y9I0pG8dZ/LKY63226TRzSNpacbIfLhDLwiXyhapQh+yC
         ueWR5+QNZrTbIm1OqvBSqKlIfoRuGNxl8vEA9VSeCZdGBanoufqh+vd0lFq3ix+DVctm
         S/hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864175; x=1797468975; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5Yl+cUTHEKhYNj2clIUCcomSRCh4qPsBuYvjx0+62o=;
        b=do9bUX0YOBFPwbx+U9KlaUyJlvbYyZ1JaIcA6Cw/U2mGHKrZqUMD6rbuJdnvdnUXXk
         dl+opU5ulD6IUWzQyTrFQX6PIH/70YiZYpwB7b4aWTaM2Pq0h6XSAjrxQxoXTnIYYgO8
         dRPhF5evvo7P26ls8C/QFiG71cl8SaVcnbzf+PYMsUAwdLQUeNHVni4WPbmJhtjIyK+k
         apGeF+qo6//FpLhwW+14BoKHwCJWxs8Mp1XbDEg23dHH56N1U8jmBh+9l9w/blGhPwgo
         OpWC9SOc/PIZis2IOqZlgAKYA/Hy9tQv5glvQK3DfTu7YObHdvgIbZfiRcWW6nUfPXxu
         B+oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864175; x=1797468975;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I5Yl+cUTHEKhYNj2clIUCcomSRCh4qPsBuYvjx0+62o=;
        b=PvgKmi4Dcmw7hY+IKC5KK3U0dY+tXwIwquSUitzyeJPjSRizVxQXkMU3QQlr6kyfBv
         jI7LMP/JXsRF2cq1EdKZK+aUeP1whOMcDXoOX1T8H4I3zXaXorDoI0FS96LJ3Zd/r3rH
         zRuuwdppjLJ/NhvgMzTD68aoPDfKEJ3qb/kXvJjtqabUSFb/chEbNIR4tdoJywfTiK5h
         ulrOi+JJoygltr+WbEndUj7/60ex2MFUVSvFLBewt7RzqddZ2hfNggubBJSW1gbFpFlq
         Erl0oGF28/8XUkmhG6Asj8K92ka1XkzeLQ/cBuK84yVSA5RHKDPafsrFxdpitaCulIEy
         9yrQ==
X-Gm-Message-State: APuU4Z/9LORLusuoYqmQObAyGofIAEOyL/xDv7UIZ8ecBwTuZfO0dDz3
	Y5NRdLnC/RpZBSWA87vYHUn+jOrLhPsQXdCPeNw86cakoNm5aiwRm2F06Je+h6VcYqdmY/1nB3h
	7vNuWOR56SgSwWRkirtCKPbjZ0M4mPu1Fhjh56Cw=
X-Gm-Gg: AZFdTZfVYtXz4Ds2b3lWDE16W2W+3G7ajJ4XbLeVPv3171k8K3N4goq3WUaF/ZrStqp
	eVZuJWEklh88MR/9nf/XRAt2zxbvDpmAQRWy3Jk6JgAcGhjpwasSKs5NaxeY2638dGSinfRazyt
	LNsiRZrat/yinjpVwHPzADfihPUnuXPBc1c0UwzmC0EEYRTHQXRl3W1BrMxXO/X07ThPgzEQiZx
	WfdZyInfCrhRQ1Uu8YTU70prqTKgSnAVdqqaxnZrqjpsQUDuu69UTKQqaM2skjT3yl3xIbDW1Ia
	iflXojU/+du7QoMaGdyFzNK6OpPpW5moImvkbhRxDuw0ODR4JGblgRYZX50jhydVuQp3ydvn9O2
	QengM0AL+x5FKvHwqMH8dGIbmCUpdQc8N1MX9XwSJ3oItiHFNsBwVJfo=
X-Received: by 2002:a05:690c:290:b0:8b4:c891:69b with SMTP id
 00721157ae682-8b748705917mr5897247b3.22.1796864174514; Wed, 09 Dec 2026
 16:56:14 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 16:56:13 -0800
From: Ryo Akita <ryo0221outlook@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 16:56:13 -0800
X-Gm-Features: Aa3M54oHg-T-jKMWZx_ckFwl1lF-lTolhg4_yfjhBGqBhKTxdDECNDkDfQw9Skk
Message-ID: <CAMP3k2GqFH8kD8rTcQcmkCTJ1saPBfkZFXpRTofRdwQyyMUmhg@mail.gmail.com>
Subject: [PATCH v2] media: helene: fix ISDB-S LPF cutoff value
To: aospan@amazon.com
Cc: linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The ISDB-S branch of helene_set_params_s() sets the baseband LPF
cutoff register (0x0F) to 0x22, next to a comment saying "22MHz".

The register takes the cutoff frequency in MHz as a plain integer:
the DVB-S/S2 branch of the same function computes it arithmetically
from the symbol rate and clamps the result to the valid range of
5 to 36. 0x22 is 34 in decimal, so ISDB-S has been tuned with a
34 MHz cutoff instead of the intended 22 MHz ever since the driver
was introduced.

Use 22, matching the comment and the value used by other CXD2858ER
implementations.

Fixes: 2dc1ed4edbac1d08e5bb73ae4a00a592011bde64 ("[media] Add support
Sony HELENE Sat/Ter Tuner")
Cc: stable@vger.kernel.org
Signed-off-by: Ryo Akita <ryo0221outlook@gmail.com>
---
v2: Resend. v1 was line-wrapped in transit, which split the
"diff --git" header and made the patch unapplicable (reported by
the Media CI robot). No change to the patch itself.
 drivers/media/dvb-frontends/helene.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/dvb-frontends/helene.c
b/drivers/media/dvb-frontends/helene.c
index 6aa04ba..821d954 100644
--- a/drivers/media/dvb-frontends/helene.c
+++ b/drivers/media/dvb-frontends/helene.c
@@ -598,7 +598,7 @@ static int helene_set_params_s(struct dvb_frontend *fe)
 	/* Setting for LPF cutoff frequency (0x0F) */
 	switch (tv_system) {
 	case SONY_HELENE_STV_ISDBS:
-		data[11] = 0x22; /* 22MHz */
+		data[11] = 22; /* 22MHz */
 		break;
 	case SONY_HELENE_STV_DVBS:
 		if (symbol_rate <= 4000)
-- 
2.43.0

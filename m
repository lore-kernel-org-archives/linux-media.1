Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156679;
	b=p3YEQtqwZS0XcImGDhADmPWc8mjOW4rCcp3uLL80khj3oj4Vp+iW7hCngisfO19u/Bxt
	 6R863kse/4VpmEItC5kJ5+OhhvO/6KJMRkNXPUyuNdy+KOB82wbMsagj7bRKaMXwCuDnu
	 rdjeeEet/KXU6MG9OfFIFIaPcgI5KQ77q2baRrbMEQmPsmGYWEXMaRG63WXSgMA1jW6/7
	 fvNJCbH6is0mfzTejHLgxXryY8thc9Az+gR0ZoK46h62WaGek9TjhCwVP7Zps+wO2bdC4
	 GLcpv2abvgyiD3omxFT/63wI7LZoXZCSMIF2VSFL9Gw1RZ6bBgxLxGdwPG3SXl+TBPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=32f0bBcp8lE6K9WJ8ekML3Vfa2CztmTNNYZ9SP9S+sY=;
	b=2sNy+pghreRSUzS4sA9YMZK16Qjha80O8XAEbfp4FqhTuRNh1iXJZ08c0V11ZcD5UZ+I
	 9yxyF+nuwIlud5z/8t6bfGYlknbFIAFt9MhOmRNXdiQcE10Ip0UEWLbWkz5RwvN46njZu
	 ySgBHA0sCuEhkGty77QDO2Rk0vudQ0UHQ+uCA2hDPhzevVxPQszX/d90lnvWeZmVrvC0W
	 siWbEESfoiLTI710iueVVql4kilcoDLkufIuOf9q4TIVC6OfVvqW7liuM4BovSopJKTGr
	 u+nIRKDz5T2zc+U93iE8TKThOYu2VEyDSOZyHAA608h/QltcYqfW0ZN7L1rxzF9lUYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=cLKGv7qY;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5641606A325
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 20:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5641606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=cLKGv7qY
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385d8a00598so21106987eec.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 12:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796156678; x=1796761478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=32f0bBcp8lE6K9WJ8ekML3Vfa2CztmTNNYZ9SP9S+sY=;
        b=cLKGv7qYedLOA/v9V7c355l6wzc5wzVDPWTCkp9HWDkpqHyXjm5nIjGbh6UbwIL0bp
         5L0LQXVpHgTgQ83bO9CGFiB36/x61SYfptDDkFc86ttCGhvBZsYgDNGyb5ELBpYwzVt7
         khUr5+5VQ7p67acMap1/e6/rkgOtjRS/FIQAhbWsdGdcLO2/DOKJ49RUG6Ec1KkfkQef
         o2S+GRZ3o2mWjd/WJFiVOOIWU8ihfBaOe9JWfk8SivtXtPbd+1GobZnB13QSFCGXu/BF
         WT6b0pnPmpVNQ+P0+NJdARBHxPmm+7zfzDkpfy7UbvccNt8JamKXSJY7EzSw+77VFz+o
         ff0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156678; x=1796761478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32f0bBcp8lE6K9WJ8ekML3Vfa2CztmTNNYZ9SP9S+sY=;
        b=RLMeGz0YIP2iDwW5A5cjSd2t9gMRtUw9K65zUZ+SE3iDdaG4LWbshMZj9c8ulAmK0U
         AXAbKrARxMgA55dxjlmVGpNvmu82szr/nVGK+5u7eWd6iTuW0F/0UIYXbc20/s8oRk+D
         zlZyhGxcQTQXoksel2dJJZM8dEk5O7kpcFitOvDMelMa/1va/T0GqYj8AOFQV51tucjb
         CFhP0kjyep6J1oatd2AV4e8c5ItROa5n9c2M9J/R/x1MGNw/DrFYz0Tw9bNH+9FaGeGO
         P7YS5jv86SHgY0o64LXmPPlYHCEZ6XgeeFEue3+eh4YCtxaoboXXE/0FcLetyflUi2mC
         wHzQ==
X-Forwarded-Encrypted: i=1; AL+hErHlzPbOr6Xh022GfB5x7kEYHzuMavhYB/pXSIeSiQIrUVyLmNxKkik5kl5U82kdKh8UpQVYs26bIgqcsA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/IDw+uinKIq8W3oF9ouEVgD6omir1rSLsTJ7o6ah3BQN2Rho8M
	Fgl/3kTJeR22ZloIcp1yXXm1lNpzJRoYBvX9HR+18XbMXo6NIIwHaBg2pLITSZDCZ2T2vVwhgQJ
	jeO/j
X-Gm-Gg: AZFdTZc19wekIFqEjrfTFCPbHbswDdUu+z9JHkzy+7RyEXzcPJ6lHo7eee824lSMXP7
	V4ZpUFKfhga/cub+nakdYJ3jWoCYGhJ7yYfZgqQtdtAXVtfEJSZpX5sYYg+68SxNhkBvOXOt6Sc
	pKLAOZXJ9quhPf9aDYnF07Phf3+AyM9U8qEItkzuKEIQRwphMqMgCR71MFfbm8rLMqg/0HuRJS3
	8INXgbZFQfSjKrrqiJFhfTTeB2uywfGvqdShazUnpAvf8ie2y1zUeiqLAmGmDHJDb4z4hzaLPeJ
	WAkahZmV3f85Ov4+TQOeS9u9N/0aLT1RZZapoPF56YBI9qgDMwH9orJliQeTxBwl3kF6xxEftV5
	UkAsES4deDvkUTcKEKF0qrEGWIdFVMuG404IlxCFuUXtgY17kcFLLm+aSw3NJp+1zqJSJErNe07
	GF8btWR4XKqcKr/alXJTHHTTDWKwHswQh+V2EgPfTgS2KyluxsJ8esxv80sFnjYlTBibh8gYDr5
	+nt7Q0+rUCRua5lSO/Ev+8OVr4tPOIzBs4FeoVVcOYnn5k8ks8xhwrPnNd2ajRy1MfoFYrgWGjB
	c4QHvmxK3yK3Pi8R7sXv/Hc2tCP+aXGWs8k+QtyFajlGeOnVtWa2ODP0n+6Xrog5js/CRqYTJ8h
	HkmL5Csr2OzwxrxA1cBVprh9X
X-Received: by 2002:a05:693c:8843:b0:386:b429:fe0 with SMTP id 5a478bee46e88-386b429175cmr25582959eec.16.1796156677883;
        Tue, 01 Dec 2026 12:24:37 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:64d9:8f5c:3d5:8f62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm106101973eec.13.2026.12.01.12.24.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 12:24:37 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: mkrufky@linuxtv.org
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org
Subject: [PATCH] media: mxl111sf: clear demodulator pointer before freeing state
Date: Tue,  1 Dec 2026 15:24:36 -0500
Message-ID: <20261201202432.32470.4756.03-mxl111sf-demod-release-patch@trailofbits.com>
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

mxl111sf_demod_release() frees the state containing the embedded
frontend and then clears fe->demodulator_priv. The clear writes to the
freed state. Clear the pointer before freeing the state.

Found and fixed with AI assistance.

Fixes: e92f9a56815d ("[media] DVB: add MaxLinear MxL111SF DVB-T demodulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
 drivers/media/usb/dvb-usb-v2/mxl111sf-demod.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/usb/dvb-usb-v2/mxl111sf-demod.c b/drivers/media/usb/dvb-usb-v2/mxl111sf-demod.c
index 0b184080565ad..1b75134220364 100644
--- a/drivers/media/usb/dvb-usb-v2/mxl111sf-demod.c
+++ b/drivers/media/usb/dvb-usb-v2/mxl111sf-demod.c
@@ -537,8 +537,8 @@ static void mxl111sf_demod_release(struct dvb_frontend *fe)
 {
 	struct mxl111sf_demod_state *state = fe->demodulator_priv;
 	mxl_dbg("()");
-	kfree(state);
 	fe->demodulator_priv = NULL;
+	kfree(state);
 }
 
 static const struct dvb_frontend_ops mxl111sf_demod_ops = {
-- 
2.39.5


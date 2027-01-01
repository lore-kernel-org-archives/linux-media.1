Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825345;
	b=0Ae+3jLbzCQ3VaYCiaOzP9+ckxQjw8G13rM6c+tZh8KuTA4Vzp1w/pAAzksboWKrTewt
	 x/aaRs/buHV1WqxskxVKUa5zA8yqeWJ8TaNIEDQbTDlPqGEli+G2m1GOoNLvA+wMwr8LJ
	 q2vbWTgT7+SeXjm4vceFwuMdvezn5pLQtpRyc0gQHgzZ/lXlsmBpF0UPRgOiOEWXXQXme
	 TG14WYD2GhRPoOQ0SnqPpTbxQo3aGSLqsrEwEsA4fODiu8Dce/g3XR6GUC1SFXYPPyr/Z
	 FoYRh3q85V2sVb9K4MKDp1xs9VSXHrNIaJQRId+42SooOaUAsjFy6C6sIbEYJFhUMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ESjqIAkpmJkfDNqqRVgOyZ0O44Y80+26QnZ7RoG3DDc=;
	b=hfvgNzAETDOh3+CRvp7oIaYx66v11SfhAUaIzrly6LUJ5+xuCwMaJMzqjTbyOn4ltCC/
	 LswyqG0tYQhPeW7WKhS9GXG+Z1LI+S1BEoE+cD0tA6LCtoxqj0Hb2EOcsaOC7IoAo2QUn
	 DV9Bu+u1fx2nIlKhxEXGYAha/1joIEeZRjRkIRK+bjaZD/VBvdYjnKeenaV83AFkq6UrC
	 SE2hBF7skfK34yCdOOm93poO6NfOmHMAzBLTAIczAkXF87CIQUIVOjzJf2+miJYftrSCt
	 LrwHw07YkvVTCHqwKRPQOWbSCufi+AULuTdgrzr/sZCBQzaudCNpgilMXXISalR4NHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7ZBTivB;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CC5606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4CC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7ZBTivB
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso34837105e9.0
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825343; x=1799430143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ESjqIAkpmJkfDNqqRVgOyZ0O44Y80+26QnZ7RoG3DDc=;
        b=Y7ZBTivBDJO/bo6TK8IgUhBxf0EC+LTu2p94i6e4PUq6v0JswhencX1ohRM3D9KHBt
         o3yNj6KiA8RyIH16NUgPEpQBUROW4jE5CsDECNxU2Rs7naJ08o2TXUOnKj7oM/n3hJKe
         VVYlXfdvYk1DP5teJS/WHcYkpLlwUu6gecX+KTR9zf7xGCltwjBh45BNKsSZ5SlqBzRE
         3UBFTlSRZtp3zVzBGLO8rrOtJ8omIUGTXG8GuxLFp8OlQAK3/ZODLoTB0jrT74ZPRXl7
         BhIUCDz7BLK5n6nhJM7LPpxok4hgbKvbL0vPSDPa1954vVwdNxsgdrc+VUDzLMVVPOb2
         PVQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825343; x=1799430143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ESjqIAkpmJkfDNqqRVgOyZ0O44Y80+26QnZ7RoG3DDc=;
        b=foIuK5wVQ7zA9gnolX0gggUhhdRFswa6KowRcHPAfAcgF2kyVHLQkFtXyWKSXDMvnA
         E7IyZh01kdC5rhBDBU1I092DYdyoflu2VPoWrk6ZbJG39kM3/t5gIQM7hheWx7zqdg6g
         WSZX/Vkp9TzBpVourWfCHey7dk2WFPYW5KuEdUxRrTOADjLj+M6Iyoj4INGsItCHpj3D
         H2kvjYrEhjbfHZcltCP2zf1NOr+6VMPOncpwqRaXA5w9IU1pTccOrSqiNPgdS+UzxIFK
         QcK6Sowp8BVcD8SCJnCPsM2XIZmTtcnhezxz8fseA8co95XHR9Q133AzqwIsV3GGlCvj
         /oiA==
X-Gm-Message-State: AB4q+uE89Ftd6JAvKPkOAg26J7oPNsfsa/OLbj8DER2HEA0W44/ffwKv
	SbARbDskNynnh8EbwX3/yn0rDLG7O9odGyGkVlxFmQwvOccAEKDWTsE+VRGtEaNfN8+B/g==
X-Gm-Gg: AZFdTZdsD5N8hBHX4ewyfMpMb8XerfLwLMowEO6XriY+UWp0oCSx5sTGbJMEBfVxxqq
	UsANWG5UVcgd/emKNu3KNWpFVz36i8Um/wa4mCGERuZI5NkOVAkltUre9xxiSmK/habCHwN5Tnm
	B7NHsOw7bl8SiL7w7nXApzfYCz+NqcoTiSR+TaO/NG4mlawzLSNjI4olVGAaZm3z2So3j1p7Xu7
	75+pd3RRxGeXsmE4p8YPXWcqBudZSo4i9hphd18pDXh035CMoIhyE6Lqi0Lf2i8ilZxkHRvHcqv
	C+poHunQAdudI7NcClj/m/Na3yh8Ii9KpEuVkEU853XcMa+cURHf938jXpijwI8U+749Zsva+pp
	BfaBTEqOMwBVfutrTGNii82K2Oi80wNl0udTqUHT62d6QSRwytTrASUxBWaNlUUAQqtBMLKRo/P
	x5udVx9tHksKoiFXYsIjDYpBBYXew620SK29y5Di3OPpUXHGY5BdR3LY0psUIB7rQAV9ROWG7ER
	fjMofytYE4KnQYgwzyB60PW5iuUgllnFZQMFfJ8IOT/4FLjD9LkH+NI5j0ADBpXkFnQ9U/mWuiS
	NB2+qtreIHbZiTY206zUXPmrVYXmOqFH1RncAW0gMEuBYIY7oHFhUqaoknM3p/dLe3lmPcXdIdE
	OMh5K8UajMG9amJgE3eOq
X-Received: by 2002:a05:600c:4049:b0:4bd:d10f:ff0b with SMTP id 5b1f17b1804b1-4bdd1100130mr350707125e9.32.1798825343022;
        Fri, 01 Jan 2027 09:42:23 -0800 (PST)
Received: from scxry (mm-173-40-215-37.mfilial.dynamic.pppoe.byfly.by. [37.215.40.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm1018065075e9.14.2027.01.01.09.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:42:22 -0800 (PST)
From: Ivan Yanush <vanaanus45@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org
Subject: [PATCH 1/2] media: docs: Include DTV_TUNE in the frontend property example
Date: Fri,  1 Jan 2027 20:42:05 +0300
Message-ID: <20270101174206.40807-1-vanaanus45@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The example defines seven properties but sets dtv_prop.num to six.
FE_SET_PROPERTY therefore processes the delivery system and tuning
parameters without processing the final DTV_TUNE command.

Derive the property count from the array so that DTV_TUNE is included.

Codex identified the issue and drafted this change and commit message.
The supplied test compiles the documented example and intercepts ioctl
to check the submitted count and final property.

Fixes: e3dae8623d93 ("[media] DocBook: Add an example for using FE_SET_PROPERTY")
Signed-off-by: Ivan Yanush <vanaanus45@gmail.com>
---
 Documentation/userspace-api/media/dvb/dvbproperty.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/userspace-api/media/dvb/dvbproperty.rst b/Documentation/userspace-api/media/dvb/dvbproperty.rst
index 981da20af..4247d5763 100644
--- a/Documentation/userspace-api/media/dvb/dvbproperty.rst
+++ b/Documentation/userspace-api/media/dvb/dvbproperty.rst
@@ -89,7 +89,7 @@ The code that would that would do the above is show in
     };
 
     static struct dtv_properties dtv_prop = {
-	.num = 6, .props = props
+	.num = sizeof(props) / sizeof(props[0]), .props = props
     };
 
     int main(void)

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa

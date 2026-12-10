Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921570;
	b=yBXnP2aT7n2AJcD/n3ZWojnpTunbXWF6KJYsL0katmuqjeAJVXk5LMHb/ZmTlJW06PY5
	 w6qVzgmennhPo76m+q6GDMRq4RjA42VonegKhmlY0iHpMZQJBBlMDMZbk5PTK5OFEyRBU
	 mn//1fCga87UX3Ri3DV2EO33KM2RW2SYTkHZeaAr6mVNwjtgr+b7zjT+Ch5i2ZM21PKHF
	 0wxJKKLrdQoAUA1aoY3oBt3CuGBSROr2Ff3N9SArIbH9SLdaJXe+eKASxJdlgqrStTND+
	 TOVC/a1O2CiYxAXglekqrEP3pQWb+w/qCbza4jjuMEwh8aE+fme5ddYS/Y8m4AXbXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kzoeU5BiGAYWfKv4ijwFLaWj88SF8QmtsAqu22PnyyI=;
	b=cZr5NBx0AXTV0BPnMYYCvrqJEN2vMHjk5YAO99SMBcJiR0vnj144z2H7D+YLO1zmuKeI
	 3MMjj9G3M4ISfFd045aGcTI3SwF3wqBUvKXTPfqYU5+q49lGRPrHuCKN4NW1HVHBogwwu
	 7Y0+Eyo3U8yQYfCJxj0ArBnaAB309xEIe2WtLDZaL2m2+5PCrEjbVWBS3t3Pm3IjsRrpo
	 +3VwIYu2uJymt29YFo91l3e4GFTeKxa9nlm7tRcRSDeF3resBchElXiuFa1oJi6i6EVHC
	 pGPJhKztflxwFI5w80BdK5cDQCp/ueEUxbt+ci43u6Doj7FXGSc6sO1gf86XIzxa9Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZE8PaQuX;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12923606A697
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 16:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12923606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZE8PaQuX
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so3685177eec.1
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 08:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796921568; x=1797526368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kzoeU5BiGAYWfKv4ijwFLaWj88SF8QmtsAqu22PnyyI=;
        b=ZE8PaQuXfzUgt0Zs41aAQE+APNw4gfdEc8W6eJBLcydBX7DAmq2gZDHhCseYE/405t
         pf60rsnKzOeeG9RYLcpTRewDIi3crCQfu4ERU/iiFVMhreT1cXVbfScWzI8uUNCwSIno
         7zwoJW0VHaiU6K4BLn3VOdgs0y6jNp42OykMjHI+LfiT+DwJTkWiA8mEH+XHkOE7g113
         WXHyb6+Ge5Ai9qWVAgpgHCPC0hqVZ9KpS+/HA/usH0z1nzfJaDtbDgfRq679etRCHeKl
         CuL+WhkeEoOmjoy0O+P4GI9slZJ9xJfGP/pVnMR60Oh6yvRWmSr39wbAtsbnZQJOmZQi
         7BsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921568; x=1797526368;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzoeU5BiGAYWfKv4ijwFLaWj88SF8QmtsAqu22PnyyI=;
        b=Lm5qijXiv2ueusMkVDm6LYMOze4DE5r75PzqlcF51/YqQZlG3medeXB4WTkowfiGhl
         BTsgwS+OcMXsb9O6G9u7CtlvN6PmQq41F355NFA9ieuaTWY0HTbA+Dg5dki3bv7JZY2f
         R3e94ZfSEzsrk21sUScBNG2HwHJVSv3Nacs/EBssMIgDB7BBk1VoLuJK2Zi5u8T5j0ox
         WqTn64g5JuP3h0ZbEGGPMbtFHFq7z0infORq/hn2g8dcd7D6OAhlwqKBWcV2DFnhD1DS
         aEiEKM7IDtTpVrSXmOJkubUmv7u3NxK41vBZ0lsgzvAvXjKjnHzYh5sAHjI1WFITv2WT
         g2tg==
X-Forwarded-Encrypted: i=1; AL+hErHk7kRuiJnh7jYYDObrI9dvOmHLaJHHfmRNmJrUUOohUvzZSOOEpeeWlX4IBcXNIA5TmOQdHI87GjUGPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvaW1z68K4mx7rt8zwnTQfRd7Mxt76qi2ZiHsmpel1X/3ib+eX
	tvnwx64r25+tafEocdUfJFnHdhULXlaynlzLmjhQP3EBgwfA8u/LA6doGMftWvpvLcQ=
X-Gm-Gg: AZFdTZeI+I5oy7JBSTK++lGvEeIUwtbOUXDkIE6nO1JPUqv53InY3DdOFKraQDeVMTT
	uNYOAxbzcn5dXoGG5I7eTqVhB0Eje+KOHAXZDDdKE14psMb/qvAX2gpn5Ca93HbIQ9mJB39YZjd
	oTTGG4VG/2L+deVoPaIoJflAB9CztzKL/s40Qg01g0exUNX9GT9PwObUaWTKRn63qTPw0qPqFkI
	KbMYMhKRGPjTL45jccftwSDaY5rB6tD2+RwMYEWE3IvVrs/fO9zVEQNrSTj6VkblByEs1SP9dPN
	DRUFnI9EqIpMT+2iebYk2D/YSaYk0N3p2uQ1C00PzhnhyhNwAxEkuDbzPxi40WOAx4eTe8i+2nk
	ER3EPF8xUG5Vc3XkV4d2igKxd2u89OBLvbWYuBghJsvazeGJvF4I3GX3/Scux4GBWo8wgLwtGYI
	BJWeA3VY0v+8sfnASmMrcJPfPsekhJB6JsSQLixUdhYOMDuJGXl2V60vJM6U++cuWlS82CSLch1
	7jMvLgqYwiGaoPpvtjqHXfo4WYs3fmQZBrB5L+NkK80E1/VhQbEsBWoVX+dz4zPnlgHQuUNPihU
	RadnVwSv72GD4npFHY6BfDte4IZv1174OKHMe1m+Dy7KFJ3pTKuU
X-Received: by 2002:a05:7300:c8c7:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-389bc5da249mr5211318eec.32.1796921567848;
        Thu, 10 Dec 2026 08:52:47 -0800 (PST)
Received: from nagraj.tail8a2ac.ts.net ([2401:4900:894c:e10f:3b44:3f7a:4fad:eddf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b614b11af1sm627888c88.1.2026.12.10.08.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:52:47 -0800 (PST)
From: Sumit Semwal <sumit.semwal@linaro.org>
To: christian.koenig@amd.com
Cc: phasta@kernel.org,
	akpm@linux-foundation.org,
	kuba@kernel.org,
	sumits@kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 2/2] MAINTAINERS: Update Sumit Semwal's email address and cleanup
Date: Thu, 10 Dec 2026 22:22:27 +0530
Message-ID: <20261210165228.111290-3-sumit.semwal@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210165228.111290-1-sumit.semwal@linaro.org>
References: <20261210165228.111290-1-sumit.semwal@linaro.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm moving into a new role outside Linaro, so update the email
address to sumits@kernel.org

While at it, remove myself from panel drivers where I don't
contribute anymore.

Signed-off-by: Sumit Semwal <sumit.semwal@linaro.org>
---
 MAINTAINERS | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..d8bc03dcbb67 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7865,7 +7865,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/teigland/linux-dlm.git
 F:	fs/dlm/
 
 DMA BUFFER SHARING FRAMEWORK
-M:	Sumit Semwal <sumit.semwal@linaro.org>
+M:	Sumit Semwal <sumits@kernel.org>
 M:	Christian König <christian.koenig@amd.com>
 M:	Philipp Stanner <phasta@kernel.org>
 L:	linux-media@vger.kernel.org
@@ -7938,7 +7938,7 @@ F:	rust/kernel/scatterlist.rs
 F:	samples/rust/rust_dma.rs
 
 DMA-BUF HEAPS FRAMEWORK
-M:	Sumit Semwal <sumit.semwal@linaro.org>
+M:	Sumit Semwal <sumits@kernel.org>
 R:	Benjamin Gaignard <benjamin.gaignard@collabora.com>
 R:	Brian Starkey <Brian.Starkey@arm.com>
 R:	John Stultz <jstultz@google.com>
@@ -8409,7 +8409,6 @@ F:	Documentation/devicetree/bindings/display/panel/jadard,jd9365da-h3.yaml
 F:	drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
 
 DRM DRIVER FOR LG SW43408 PANELS
-M:	Sumit Semwal <sumit.semwal@linaro.org>
 M:	Casey Connolly <casey.connolly@linaro.org>
 S:	Maintained
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
@@ -8542,8 +8541,7 @@ F:	Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
 F:	drivers/gpu/drm/panel/panel-novatek-nt36532.c
 
 DRM DRIVER FOR NOVATEK NT36672A PANELS
-M:	Sumit Semwal <sumit.semwal@linaro.org>
-S:	Maintained
+S:	Orphan
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
 F:	drivers/gpu/drm/panel/panel-novatek-nt36672a.c
-- 
2.53.0


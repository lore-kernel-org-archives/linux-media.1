Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184890;
	b=Aknj9d0PBemL7CYKU7y9aTNpI5838PZPCI62hzeZGL7eyityR6BBoM4YQ0P3uDKh6orz
	 JM3/m1zy5yRD/r3GlFM+55pK+eHkLrZMr3dpDaKmWSiH2lFz9PGVk41hkX+omgfXCpAbo
	 tH9o92oZ1kS2Yl2VgAB5WxJCXt6Ztq6onojTfA7WqGDjDTBFQajXpr1SVDS3gOybpb3Q2
	 gLf8toBhBHU16o1t6UUMONkrgi9rVTElYKJ+So9/nQ5dBHZd3LBZ3LJ5iCOO43ImixhQ4
	 52PqSTsbTKJGNqIX/38Lh5CKItRJtv43vmlpkkBMfciYBDHJkfZFB7zbeNQBVeHTMqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=omVJf+JfFJQUguHjleO9Ah3OGU646XNXHSpZv5x8WiA=;
	b=DuQCEu/h+g7VQWR+G3pF3XXok8j/Vjv9pPx+m/umX41zD7pmvqN22kkjnLvDeIb6Jlud
	 aKjkQhZX2j+AVZc+f60Ca/FwFbia0Ciughourj1AFdZ4Nh4eBUqvXBTYuN3OjsDoJxuI4
	 n/TUctFoEVYvnKW2Ec3mV1kVGsQazAJTjdMziTU2JOF2zYRSoBV31C7EQqWPX/2MtJMBY
	 LyKDG3tI1pHlT27zICPQHdn2OpUApXSsn2EhKLbVa9v2FkxS/pnTAZEzxfaCoddVqP9U/
	 3h39etvwjrjyd1YeXTAQug7p/j4vfhgQQU5yI20pdGOXbYtHQ2e4KwZziMve9EGkClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YjE/ehhG";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9328606A32A
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 07:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9328606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YjE/ehhG
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1c00498b978so1942448c88.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 23:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184889; x=1798789689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=omVJf+JfFJQUguHjleO9Ah3OGU646XNXHSpZv5x8WiA=;
        b=YjE/ehhGEuxTeCqO9qoM9+kuCDx9qhNM4TRCxC4o8z+ZBvC9K27N/ih8l51PcSwwW6
         o2vneRxT13kUbA1SWvuCJdW1DgsdTPOMsE+aqPaXW51nV5VF5E24a1MMAfsbkyMF5ofn
         SPUkpLn4i5AVXRKb+KND25XkKVoMUWvkhmhijeClRSgt1mCkl3Bu3co/8Mn9K2XftohX
         h80jSqrPqRCPPU6YTsdRwV5r3dCXhnYwHic0S8Kof6lxnEz3Xqw9IQ5RtaOPmuIdRpKq
         ztlMuSyriVNSqOD8Rj0E2NcF+wJVb6/3Ipez+aVU7RUSlKUZ3iyoEY3NAnb6xfpGH3zA
         yQ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184889; x=1798789689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=omVJf+JfFJQUguHjleO9Ah3OGU646XNXHSpZv5x8WiA=;
        b=TpqYeP8Q9R9LnQkR9BhxYEMkOKW2YsjoZ8Dqk48SYkRYg/Sgwp6fSEcewqXyz8J1zt
         KC41L6bWo2JnL1I+U+vdmzzJukZxmipR+l9wbGczmPh3y2LGdFAMF5CmAp2TCNhy4T9W
         ZreLd+q2sdAx597wd/sJKxEyzqkUKN7RVubqtd3p8comjjtBRY4lugFIzH8rOSYjvfLP
         TCKP3j5mIH00jp3wc5iScqtKMqNiqCH0IxeLEIy16Heshnv5upLRI+EOdI0G7Zd4i3fb
         Mfs6/HhmAOc1vDDg3FQv/scfAeIEXzoXg+VCgeGdLU974gwwcyk49Btrzp8okR5Z1z14
         g3GA==
X-Forwarded-Encrypted: i=1; AL+hErG2dZGjaIzBjWqGaDZwfL9u5ASaMC1MykPmEIHQHs8U1to35HyrVIPVERjmk/PlsV2RusO+JLEYp01BUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfmX7DaO0gMhSxXvBle85KQ4CeBd+JkBhy589sfR/atqA+03So
	xWki8ueCOVJP19yuEJygMrEwMaXZc6Z2XnvUFRqRra42WRROXSRbB5obCkpfYIxH
X-Gm-Gg: AZFdTZc7qy6MrGz2dS94iblsQY+aON4E7/1l9TVoCTq0Y2NzVCYHlCnOu2wZfYm0WTb
	II5FIB2ZtEb2WjzCRXDBKZu5k/Xv3JGO4ojje6oBZ5AoRB5yJj5dY27zHmCl0SNQnp+TD8Xc9+m
	r+5yp34zaK882g47L7D9XQHDv0CZDHrGRUVixfqzcYWx1jIAiRRqAzw45V9t5bzttfRobKpy0CH
	OVsDpP706LyIyvA+h10t7nE8UMSBRZU3Ydtae/k8/ppuCYd5vFrZ4mD334gw882JHGz7wSEz6cx
	LIj+KnJWsFilI69Ge99gf4QL4IxvX3tDLfpkNPO0Plq9Nw2n8f2GO0aBrFIMumtnm8M32KlT360
	HkJ2ue9vLlqJuaOsCGCUQy4sDIa0mA+SRTT5fqMmYoT7sL0Ls1wSgdjRsL7Lb6gQNuZ+wCV7Mp+
	68umQaVip4zHqJza3EDRfdpYwe2XFxJ6OqMJZFvRcxsGp2Jbkr3QafeGhzla+UySfVx+tu4lPwV
	vqLB0oCV+/f76r954GaeT9VG3MrmwANWEBdidlRGFuhW6gJ8hSFqK8jHFCCwVBwnpNPzO3gpcwN
	BrerX/HQ7v4TGjF/fDxP2zpLhUhnF/w/QaUMobuTwx6xFg==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr17292344eec.3.1798184888922;
        Thu, 24 Dec 2026 23:48:08 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:08 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/7] media: sun6i-mipi-csi2: power off on remove
Date: Fri, 25 Dec 2026 14:47:45 +0700
Message-Id: <20261225074749.299670-4-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074749.299670-1-congnt264@gmail.com>
References: <20261225074749.299670-1-congnt264@gmail.com>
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

sun6i_mipi_csi2_resources_cleanup(), used by remove(), disables runtime
PM without powering the controller off if it is still runtime active.
pm_runtime_disable() does not invoke the runtime suspend callback, so
the module clock enabled and the reset deasserted in
sun6i_mipi_csi2_resume() can stay that way after the driver is removed.

If the device is not already runtime suspended, call
sun6i_mipi_csi2_suspend() and mark the runtime PM state as suspended.

Fixes: af54b4f4c17f ("media: sunxi: Add support for the A31 MIPI CSI-2 controller")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c b/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c
index dcc8c7eadf9a..ae71aad8bfec 100644
--- a/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c
+++ b/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c
@@ -707,6 +707,12 @@ static void
 sun6i_mipi_csi2_resources_cleanup(struct sun6i_mipi_csi2_device *csi2_dev)
 {
 	pm_runtime_disable(csi2_dev->dev);
+
+	if (!pm_runtime_status_suspended(csi2_dev->dev)) {
+		sun6i_mipi_csi2_suspend(csi2_dev->dev);
+		pm_runtime_set_suspended(csi2_dev->dev);
+	}
+
 	phy_exit(csi2_dev->dphy);
 	clk_rate_exclusive_put(csi2_dev->clock_mod);
 }
-- 
2.25.1


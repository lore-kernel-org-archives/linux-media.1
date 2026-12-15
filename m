Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338931;
	b=4cZ8iwb6S6a8kBTLaTZfv0TNx1DwaOgs7I9PZomqFe/kY2zQu5V7G5+LBMG8A+TtppWn
	 1Y7Oy07YrInfqQce8ndKkGIpSXsBwOkxKoncWPO/2zRq/lghdA7qksEe6PSfA/lMTUiD0
	 KIL8+Xe6tABbM1ZvEMU8/2ffxcOla9+KYJFWx6pFs5nZaMZltpM/IDxJDOzoXsvAmAGwc
	 Z2uyI2INFV9Sh6VefCao9gsAP4lIPVu84odSm2yKaybw4LeB8Vy9/0WI6RG5eLuhImpNw
	 wi9zqmU6KaLvazM6AQ/acDZn+yOHvZ2QiYkmYkI7MHrEbqAGNCrKtEVkOWWdiP3FiCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KNOm/qR86K/FA+ipy6HnaDJdJgtDS4qx6AD3f6d9byE=;
	b=QRMaX0igyv6BrExvy5GGnSRx1hzZMxxtbHsCcWdc9RuEscXcWplQ4/NVw+9w/RonEknp
	 R5rDADTkKtENOrHDdu1dDA7TJvBg9VkWQQD/ax3xPNFZmjxpNAAFa1ZEJ77ZUFDdZDUIr
	 yHe8CKh/Rlw78sLsLDC96wtyCDpQGNBIGh4Ur2dARXz8d+nwtOhkR5Kpi04b+fAWoR/kS
	 pLwHowPCH2onSc+wiUrc+Wa8eTZUnT4ImocG3gRLKN56fIyNB+nwYYXkb/knyubKm6ojN
	 LkBh4Zevavn3o9ha0TKFiZ51tTgtbnTHaaXKyyZGc313DpSOrR15p1L7dZ9gbTVDUXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHnqh1Xq;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16734606A32C
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 12:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16734606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHnqh1Xq
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so434484a91.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 04:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797338930; x=1797943730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KNOm/qR86K/FA+ipy6HnaDJdJgtDS4qx6AD3f6d9byE=;
        b=iHnqh1Xq7fues8v4UWkmOyJYsAWUbNzc8kF0cTkT7TjE0Nl9cYy8E00bZZSoI8JLGm
         tlgwJI7INoITr6cqYO5a153eIckI08cfCk5qsSUW+AEjTgl7IVlqUbc+KIsbVaONneIq
         UKxGjSIVfqyXtWSv344bmp07aVHyVEVWUFc0e5wPgJHfMnHeuhP86e7gh6FTa9VuGrG+
         wL2VKKrQefzz0QT61GoV2Kz8+KveL5SSrOQWbpnFozNNDKX78AE5joeIzEr0C8fjFAZG
         +fIlWIjct6faXt6TyaXfTi7tIkoeizI81ICbaY01rvQYeBmsqnGUVOK7lABmueqmXshZ
         IRFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338930; x=1797943730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KNOm/qR86K/FA+ipy6HnaDJdJgtDS4qx6AD3f6d9byE=;
        b=hf+2ZmS3qKTAzixF4v3HhrPZbBdE0oCGjNGdG/UNslHfPvO8QFQ0SLKHbm5VPHRud1
         Rhmb2taBYexwiFQ0DKsBEElSobCI+ftKcQoIwKC3TbkLsPo3jX8okNe9IpLnTAf1MpCQ
         I94lWvC679nKwqNYbjL+4FDubq2OdMg1FLlBDoP9JsN4smb0xdqc72o6QCmAWSAmJKzA
         vq47IAI1mWtlL5xP3TLYyMW5jTssKTNyhz/9lRL/bXJ326dg/fKc/aGasPZPUbneibw/
         huVrD3pszE/0Tc1pGPr7VCmFgzO0DSwJGFmvx/x9cwpsnvciEy77UkaRhC5pYF5qEnG1
         VEYA==
X-Forwarded-Encrypted: i=1; AL+hErF/Lv3axF96b1F51ANAYv95wpiOK9RRpZW+dnjKG6rQQNhMXM4FgNK6OsJCcU65iuLw5ei164FoAuDMWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRSrvvyhElBFUue1u9IkTcruWIaZtWiD0JRVe5xi1rq6gS2twt
	69pHCNs0FtS335z/l7GVsYkUViCar8nWocd9awxpPkifpBHq1M+CE9H0
X-Gm-Gg: AZFdTZeySTm0OJW/SueFQK/Zl0/PtSY00CWiwHZ4cql/RC9i5CZ8pZAVajnzgSi5e7O
	YYdPFct3VjK1wbDbEzwtvPiSc0hw4SaCvBrTe6KVAZmuwniyZNglYd5JoEOgxhEQpHhp9MowBvb
	kRUhY4PBm+LDWfrB+W/Zze+YJiFnFkiVX/KWUtJiEEUnfx66WEQQ6WX7urHvohoJXVGS+2K3Qyc
	Y7uWKVeC/T1dfEecFnbd82Y9AaQkvSG7s3qrCW0O0TweZGbWdtJ2oatzXesHTXR/Fg9bB8VQj2Q
	6gHxaeqSLBQN3Y+8iicEHpZwNC1F/2fMbgzxaXroYQRfYNh26n2+Eor3dgcTLblPcsLhDxmFAaq
	R8g5s0AvNpJ3t28x5QNXoGSjdTib0c8AOevQCm2YF4xnZsqJ3+Cli9qzSHY/nwpaITOPRXTKGHX
	67oNg2j3pVcu8ZOVO1y3IXljw41uvzTxkPtWbnA8b4TOFcKMHqCVR+OiLaxTXk2QRjZIwFBjHdO
	t0YNtrU3JyEUk31EMU/+P0tODGXuR5UjieWIyU/DUaFHmf4Bh2ZdPZRqkgvfbdEwyHu5sZ4z7o9
	4ZIh4C8u0C8Q+5oaLOW3x2JyH3J5Jx0=
X-Received: by 2002:a17:90b:5583:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b8e9fdd183mr7665746a91.19.1797338930359;
        Tue, 15 Dec 2026 04:48:50 -0800 (PST)
Received: from operator.. ([59.152.121.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90e89a9sm13917395a91.0.2026.12.15.04.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:48:49 -0800 (PST)
From: Ashutosh Yadav <yadavxashutosh@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matt Wardle <matt@mattwardle.net>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH] staging: media: atomisp: put trailing statements on next line
Date: Tue, 15 Dec 2026 18:16:37 +0530
Message-ID: <20261215124644.41395-1-yadavxashutosh@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Move trailing return statements after if conditions onto their own
indented lines to comply with kernel coding style.

Signed-off-by: Ashutosh Yadav <yadavxashutosh@gmail.com>
---
 .../media/atomisp/pci/hive_isp_css_common/host/input_system.c  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c b/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c
index 68b0ad27615d..a9b493fb8ced 100644
--- a/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c
+++ b/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c
@@ -421,7 +421,8 @@ static input_system_err_t input_system_configure_channel(
 			return INPUT_SYSTEM_ERR_PARAMETER_NOT_SUPPORTED;
 		}
 
-		if (error != INPUT_SYSTEM_ERR_NO_ERROR) return error;
+		if (error != INPUT_SYSTEM_ERR_NO_ERROR)
+			return error;
 		// Input switch channel configurations must be combined in united config.
 		config.input_switch_cfg.hsync_data_reg[channel.source_cfg.csi_cfg.csi_port * 2]
 		    =
-- 
2.43.0


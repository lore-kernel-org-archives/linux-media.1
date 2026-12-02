Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233268;
	b=OIqwoxn13ljZ3mG9j8WlBTmnlWRG9lcyEfwO7zQ9bVHU6iXueM3ruceZ9ejbKZdWjy9E
	 StiT3TM5Vw8MAs3h6Ssodo1mEJT0JBD3LI5yvDlwKzKJCiOgZnx1xMChSWSpJjigBZ3Dh
	 +L9ZEpg8pP7Pp5JWBcQiSK/i/E/pM6O+QTibcUnMsLP6s6CaGfPAOQxn65i9illzAuEBj
	 844uYMK+trkYVneg1TdaGgtPACrK9iTDbCU/WI761mZXxVkAQyI0w7f4RbewJ82I+tB5n
	 iAyEuFpPNj3Guplg2NoF2tCzBAj71nqDn0TeMZ4JCPWtJgERlN/ABc4dGQavqchBmFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=07Q+y+Cy68s5KUr2gO/ZlOsbo2PFfXqL4qEPSYXAbbQ=;
	b=WwuBWtvzYmiPgALMVJBf2qX9xhe2n0BHprcsCEFrISbcqNJ2ChDAzp/mKOJz3Qk6mhA8
	 wV+xVgYmHAZM6gtVSd4seWHN7dw0OLHKOUdcy8k8A1CROUaJtbd1nfDdtLekuF92zlWlo
	 ChXqyAYvJf2jUu5O6qHqScL++hudXWR7KfkahxTui9/UtQ7kah+yRK66KwDiUs1i8phXm
	 CMOxVAMrX35aeImR6QeRApm+VRNGaHsOWzJdXsmyi7YuPtdWc//ZLhnTDg4CKuH6bdiLD
	 7wOZyf9nRgPqvtm2dt3iQwOYvB3VdmQdnHM2RAaT4QSbltL7Fdd0wW1iV6BsyuD9EHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U0N/7oAU";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC9B606A322
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 17:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC9B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0N/7oAU
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b589050416so6903181c88.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 09:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233267; x=1796838067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=07Q+y+Cy68s5KUr2gO/ZlOsbo2PFfXqL4qEPSYXAbbQ=;
        b=U0N/7oAUsWuoFMzNsVxtPqBzOZGmv26Yvi37d9hjsZE5PMFyYPVtKgJEUTUth8xZzP
         Rb+Pqgrq25QxCimn+s2KuhdLBkExo8JrGUiBYcWBsHG9JiVIY9ky7sLXIG+M3B4ERPn5
         +7sWvN1N+K4KJIcVg8rFUo7lsurL3leT7g1N32U3SVUyUMtr/uMlm02CHz5oCY9LIA2T
         VMhA9Zt0Y0+bk2NONq/r68BcDCr5xLHTknPske4H0jlytVKe4Jd6GKGp4RMKsWQ+LiS8
         SBqLD5EhWq4szJgrHsSBZWRQhzSpa0VvCJ/JvC7h797tALKl4PXj6DHasN1D80pvIoUi
         bv3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233267; x=1796838067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07Q+y+Cy68s5KUr2gO/ZlOsbo2PFfXqL4qEPSYXAbbQ=;
        b=zqsuDpijeEo7PK6txQMC9YfTgLk0BSJ9E6Y1vXPMmsn9RMkpramwe2u/bis1nMprco
         8bZ0MI5HxZoo8LB4abydPtOJgxm2mQZMqZwGLBgsapAmC11CFvmPM4+9qlF3x1U+YjDe
         Lgs1dMGvDO0H76L4NES7NXbrYO/obrb9F5p2CpRUcomu+48Oa+hueg/zcU3IxkK9ftU6
         mMpEno1csaEQWMCc80lRMbReIsfLU8hmYMN2tsP9gbNWu1Uu7yaq7wKRPTLE2Uv/O9gs
         ftd+HPYAQQnfPm4zfLO7ExP4/JylMnsNHSD45wxqPFzugwIHO/5bXon7EzA20/INi/Sy
         eniQ==
X-Forwarded-Encrypted: i=1; AL+hErF0Pagtzm7oiWcJ1sJu3CwytKtwd0FSvrjnd/EXYnynlTjQIT2FpLeSvXMOXzD6ywrzU5Amm0aSSj21uQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z88qOpY5kEsw0PgcEguOlrkwfM//SRTcpWiKG6j/o7lwJHOzifL
	UE8OS6fCCxRZ9LwkuTn7x1gytrSPFtES3Z9KGhmxIKFdlOIJUhZEmTmQ
X-Gm-Gg: AZFdTZfuEq3+/W4+QekuR2CAJhkI/ih6hFGP69ohR0Uu6JQavgWdpStiLf75xnQ+oVR
	06AW4AnGXgacRzPhWtFwzey59YXW+YUvkaBOlde6BScNXVGTVPS2l1zkos2uW9nKHrwZvhGbST8
	952spUW0FajR83IGWPJekGOLGKg9IcuSjtRBQJi89WogzPyNjI+JsW2MUyVw6Hn9D/UqwGXKNIE
	Z/UpztM0wEFE+QsxMSxDttb5x38ubBXimiwBEHRYMOQcJdpUw3GCwn9ZSc2rR96/IQ7qHc87a5r
	7de5QCvfF2PWyeXL8wc3cxSlITv0AcXuTTYTTngEIij60+97a0QoPq7hIPC2uehfVhMg5ZZLTvi
	9wco5O8TvG1eYC5cc/AcKg3cBfEmezJwv3ZKikzMQzgfvsmwKhestV56bz4NBs6R7QKiBc3E10H
	r5Wkg8bc27WCG7Dx+nDWi4ENHLt5UjIQtcDUhy+nm/TsKSGUtSMlD7GRCmD1XXKySgyMquPZVJs
	G0jW/Rk6H6PUix5Z+o6g5GpIRIyzh0l9rsnKDIY4tfaCCBIu9sJCrPuHBBOFS6yRH1TPd+VS+mO
	nU7Cbtx/ryA26BJwkAMnwyorlgjbjInJu/fX0UwyvmPSupa43g==
X-Received: by 2002:a05:7022:3c14:b0:16f:c9db:c5af with SMTP id a92af1059eb24-1b5568a16c2mr34010229c88.11.1796233267230;
        Wed, 02 Dec 2026 09:41:07 -0800 (PST)
Received: from avisirs-lap ([2a09:bac5:3af9:a8c::10d:37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm86478413c88.11.2026.12.02.09.41.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:41:06 -0800 (PST)
From: Atulya Vats <coffeeisworking2409@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Atulya Vats <coffeeisworking2409@gmail.com>
Subject: [PATCH] staging: media: atomisp: replace leading spaces with tabs
Date: Wed,  2 Dec 2026 23:10:38 +0530
Message-ID: <20261202174038.33789-1-coffeeisworking2409@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Replace leading spaces with tabs in function parameter lists in
atomisp_cmd.c to fix checkpatch.pl warnings.

Signed-off-by: Atulya Vats <coffeeisworking2409@gmail.com>
---
 drivers/staging/media/atomisp/pci/atomisp_cmd.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/atomisp_cmd.c b/drivers/staging/media/atomisp/pci/atomisp_cmd.c
index e66a7d1c7..525694646 100644
--- a/drivers/staging/media/atomisp/pci/atomisp_cmd.c
+++ b/drivers/staging/media/atomisp/pci/atomisp_cmd.c
@@ -1884,8 +1884,8 @@ int atomisp_calculate_real_zoom_region(struct atomisp_sub_device *asd,
  * Function to check the zoom region whether is effective
  */
 static bool atomisp_check_zoom_region(
-    struct atomisp_sub_device *asd,
-    struct ia_css_dz_config *dz_config)
+	struct atomisp_sub_device *asd,
+	struct ia_css_dz_config *dz_config)
 {
 	struct atomisp_resolution  config;
 	bool flag = false;
@@ -1919,8 +1919,8 @@ static bool atomisp_check_zoom_region(
 }
 
 void atomisp_apply_css_parameters(
-    struct atomisp_sub_device *asd,
-    struct atomisp_css_params *css_param)
+	struct atomisp_sub_device *asd,
+	struct atomisp_css_params *css_param)
 {
 	if (css_param->update_flag.wb_config)
 		asd->params.config.wb_config = &css_param->wb_config;
@@ -3900,9 +3900,9 @@ enum mipi_port_id atomisp_port_to_mipi_port(struct atomisp_device *isp,
 }
 
 static inline int atomisp_set_sensor_mipi_to_isp(
-    struct atomisp_sub_device *asd,
-    enum atomisp_input_stream_id stream_id,
-    struct camera_mipi_info *mipi_info)
+	struct atomisp_sub_device *asd,
+	enum atomisp_input_stream_id stream_id,
+	struct camera_mipi_info *mipi_info)
 {
 	struct v4l2_control ctrl;
 	struct atomisp_device *isp = asd->isp;
-- 
2.56.1


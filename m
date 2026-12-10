Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920159;
	b=CE0i+TRO/AuAhXHev2WKl2MH+WgmjgJN/3mL54tVEN0LabmIhF6tPrtrDYAeKbYOA3Q9
	 98hkspfWyfzqorfSljEfVpm9L73JkiDtB8ayilhrJMfq44Z25nKjmfu85m0GAk9e1ykZe
	 8h0ElN+bNbJMccI1DqgYbFTug6WTFMhYJLudEJLbRZev3xZ1mo4jMZveoUwoMWNfTVhsL
	 ZGQeMwDlWhCI2LnyoyILuyAkFRDhtjt3B/97R05hqNnUM6BoqoH1RVs1Ms9lmISD8wY4g
	 6JMf9SOnvCfKkkyNdLmXpo7lnK9m/2mohrFBsE+Q9TVnUY2Ac1vhBy3Ciwa2KTEd56g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920159;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w268BOT8KtkjLFyaTrjpl7NuKlT7aa9i01NtLjNHxPY=;
	b=xr3Q0wqSHUY5cR3io9G529e6EzxgTYkWzlcA/Brm88ucpilASEYE9HeecgdULjMzwayT
	 i5KTPgeUbmy9Wm+8O+ZjVDrJXC7/TkAwTMSgmLJz6mRT3Jb8hE0U35q2M08QFVROn6tCH
	 VCnXuRxJLHzW1mtJra5LXv3coqFGYer180E7FA5OzQXFwnR8r8BkBMt4VgTyTkJwlg99S
	 pbfIkGKVR8MoQnNkSZxIpuUyjsoaqYuTwr2a5BaO1f7XsRQpgkd/3xNoMqQAMEoxT9EXA
	 QGLWfwxxHAyZdwSeAZ18jRwxjQufKiKg2TRZWBslfOYS+Wj/bmz/qejAMKExUQPBbRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wq/qQN07";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB6E606A325
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 16:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wq/qQN07
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920159;
	b=eJR0hY5XEpkX3MfeLbawfzgogtr1BydXjoNZEmQU33KGWj3biixj5rylV7cCAnaJ94cu
	 tOSM4cX8KOyxz90yirO+0DSDwCDFmiXiPjdh0pcUypsifcBnU/8NcufoaeUirjPxp7k47
	 SVX5fRbJj4cd9Roks5GlcomVBfQjORA4QnlkwtCbDE1eDiMYcGpuLKvAag8t4kKOJJ35z
	 NoATbki02AHr38/8PlwcTG2ZwBpJB/u3vpk6rJYciHR+AfsxCdLYG79tKcxh8uhpP/Uuv
	 LtnpdnkwMjFpzoB05OgaM6/aCpsRk8qkmjnoZF2S0b8+lrHyY7rsw44gtjW3s5qzyjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920159;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w268BOT8KtkjLFyaTrjpl7NuKlT7aa9i01NtLjNHxPY=;
	b=MH8i6kaagniwabgeIpNNPvL5R9tVc3Z/BovpG/+UDrmocEBwFd7iY02Z02TvRiHfjAte
	 XArcKuDW9jkwB7zAy6NUcsZrieynfFnEuBOz3RQeuMG1l1na6CX3+/Wqn6KMt3+7T8l1B
	 J+wvp4iGaZgvpbgYHFc7xECMstMeXSt1fbU4ZnfBVImIFVvYRfHca5vHjolpOu4Rrt/o4
	 gFIhGXqzY/Xrfgg879D9CjA5S7fcgPvYEh38Tx9/rbXb97q0J7rshzpQeSPTIqxHVO/xS
	 UewLg6ruzqLZxfGwgVTiXvabKidUbdDK0inQWjxRdAAFrclCKdZp+uDO+CWi6HMnxlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B77DD1F0092B;
	Thu, 10 Dec 2026 16:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920159;
	bh=w268BOT8KtkjLFyaTrjpl7NuKlT7aa9i01NtLjNHxPY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Wq/qQN07oZ2NoeUtDrN3xwXMkSTE56qKl5Yq0H7cdlYO1YU3fZJ+JiKurBU4io82F
	 rfE1L5lJ9rktXe98YStJ3GWRMHcDhlAYDwqktDwJMN/1TRpk8Ci9P1b6PcZkrglvCW
	 DcOljcYvrVOqVW51xIZMH2vwtB5GTMuhwD4k1oG/omsxYAVdfiYG/i4mbtbtJuNB5r
	 YC01IECDX2rhJWmd0X8l9TBoMWJjhmcoSjKB+YEDclaQE2U7/w/ZsGXe/JD/3mCPUh
	 8P33g9dMP4tnICua213R8jRjZw9Ji/Qig2BqJjS4FXyG+wncDJueNc6exPLBR8WbU6
	 mWM86JEiLoaEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3696052159;
	Thu, 10 Dec 2026 16:29:18 +0000 (UTC)
From: Santiago Dogil via B4 Relay <devnull+santiago.dogil.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 13:29:13 -0300
Subject: [PATCH] media: ipu-bridge: Add upside-down sensor DMI quirk for
 Samsung 940XFG
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-ipu-bridge-940xfg-v1-1-ba1d13853bf7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqAIBSF4a3EHSeoRa+tRIPUa90GFZoRhHvPa
 vhxOP8NHh2hhy67weFJnrY1QeQZ6HlcJ2RkkkFyWQkpOKM9MOXIpKUt+WUn1oyGo7KywLaG9Ns
 dWrq+Zj/89kEtqI83BDE+85ribnUAAAA=
X-Change-ID: 20261210-ipu-bridge-940xfg-8ad0ebf23e97
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Santiago Dogil <santiago.dogil@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920157; l=1943;
 i=santiago.dogil@gmail.com; s=20261210; h=from:subject:message-id;
 bh=6QNwUbVBmy1q4NmMxjWqAh9jRVOXoPPgBXCevph86bc=;
 b=Ua6zK5/qM9CJHDQF4PJmmwnWMkqX9lJhRi3gyQd5u5rAHjrEc+xctkKCkupLjiLOA5Aua2mDW
 VQIYn47g4yVCpbNNqLEc56tFmlexjYckp4nWRz1HLlvBrGCHxr7SbY9
X-Developer-Key: i=santiago.dogil@gmail.com; a=ed25519;
 pk=NnpZ5oCWG1eyZRgV3QkUqQH9sHE/lCdAwoQGBXb7xcc=
X-Endpoint-Received: by B4 Relay for santiago.dogil@gmail.com/20261210 with
 auth_id=1827
X-Original-From: Santiago Dogil <santiago.dogil@gmail.com>
Reply-To: santiago.dogil@gmail.com
Content-Transfer-Encoding: 7bit

From: Santiago Dogil <santiago.dogil@gmail.com>

The Samsung Galaxy Book3 Pro 14 (DMI product name 940XFG) has its OV02C10
sensor mounted upside-down, like the 16" Galaxy Book3 Pro (960XFG) and the
Galaxy Book3 Ultra (960XFH) which are already listed. Its SSDB reports a
rotation of 0 (degree 0), so add the model to
upside_down_sensor_dmi_ids[].

Tested on a 940XFG with v7.3.7 and ipu-bridge built with this entry: the
sensor reports V4L2_CID_CAMERA_SENSOR_ROTATION = 180 instead of 0 and
libcamera shows the image upright.

On this model the sensor is fed a 26 MHz clock, which the mainline ov02c10
driver does not accept yet, so the test used an out-of-tree ov02c10. That
support is under review in "[PATCH v4 0/5] media: ov02c10: get_selection
and 26 MHz clock support"; this entry does not depend on it.

The patch and this changelog were prepared with the help of an AI
assistant (Claude Code), which also ran the test above on my machine. I
have reviewed both.

Signed-off-by: Santiago Dogil <santiago.dogil@gmail.com>
---
Single patch; see the commit message.
---
 drivers/media/pci/intel/ipu-bridge.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index 3739c4a2a..76cc048cd 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -254,6 +254,14 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 		},
 		.driver_data = "OVTI02C1",
 	},
+	{
+		/* Samsung Galaxy Book3 Pro 14 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "SAMSUNG ELECTRONICS CO., LTD."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "940XFG"),
+		},
+		.driver_data = "OVTI02C1",
+	},
 	{
 		/* Samsung Galaxy Book3 Pro */
 		.matches = {

---
base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
change-id: 20261210-ipu-bridge-940xfg-8ad0ebf23e97

Best regards,
--  
Santiago Dogil <santiago.dogil@gmail.com>



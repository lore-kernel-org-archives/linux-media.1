Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733840;
	b=XI1G75E8anmIUM29SXR/+JWOEwmpo38Nx/g7+JVRy1wUqj8TADaw9tw/ezYfyT9WOnTO
	 IPfHEAZ8mBVkKvi9ZdLvOOaIvG8YJ4u2UfOAEbvMs1w1EBNZPuIFPAFyTaVgpwSGT5Xh5
	 jrCWV4t1TIJzQCl6lg7ioIXAjtbENPJlNwiIUaQOI1mBqUCX1NGDD9rOMEXfet56pB/IJ
	 fN8GwoyKVtFuwuA/YUXHuMpXMeBk49/uC8BYZ/tDOckFLuhDSw2owBm+3AsUhk9lowVPg
	 uNA0EOYFXRU6BbneqHc7D0sR1ISxARad0UNho0R399EH9ZgYtzDPJxxftjdQ2xsVMTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733840;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FTK9ueOx59piDB7TByOMxezMMbR6CMWN6yF1SHLdvkk=;
	b=EInvPHv0uJ2mzGElhXKA23YfMOsAZWdo7af1Pxd1pJkc3R7a14XU5yzNiS1Bu6SnKiA+
	 oVjcXeXvAgTOEtxFuq0w0o/7HX4BzDjx7IKDTz4129ET3h4KYq2BEV2oHU22901OvbHFP
	 DX+98xejGeORrF01il7g6DICPWOIHZGCuAiBS5TvhcafCnh6T9GEmg2woxFdWQ31o7LIW
	 WhUHDwrB8D9aUhENTSl79JMTJsi4l6x2XjC7F3Kj6rUMo7UIAu78qNeoId6WifPcPYPr3
	 Z1Rz6VkyWCrnQLFsKPE8gTkyVY1ZokfWGUJrzN+zgdIEKNKNMbpNkw7zVn/Jdpure5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cq6mqkA4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FC6606A338
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 12:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cq6mqkA4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796733840;
	b=GwgtLSpblfFVZHvOGeoRfWWaUsaUs9UE45/zJnyIzF4w51cost71KqMeZcPQQk/E5LC8
	 NVBY6+k8ypOcjUtgwEu774Dpn0eZzOrQklR78oYr+9zUqUjBj2qPEyiUVbScjcqfUXMtE
	 FPSbiNsBtgyThawf0KgugQOltit4zUfHSM110dj9BoudYeMGOUzCSXC4PNojbYb3osuI8
	 2cjwSYywgbAE3ddpiKMSzvi22OermnFa1XsMCJxzgdvr+1B0G7fkRbFpwxhMHVHvr+CrK
	 AD0XwJs780BXN/1bX3WVHVeJ2lH3hCMNRySl++2uU5bJxd7CToLL0opXx1P+6AD9LIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796733840;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FTK9ueOx59piDB7TByOMxezMMbR6CMWN6yF1SHLdvkk=;
	b=mzf9dmUneJ+7PjBw993L36wSuf/HlqDLvZ0/xyZHCv4DiSL+qnHNOnn5RsE5sDrv+kgC
	 lP6wkWubNjRpu5hcKUsDB++4E8W/jPsJGF4Fs03ddhdSyLlt6vJBydt5XVol8FGGRpFDl
	 Axb7LRvaSdXPgkKeIr0a9By2XH73AWfS1Eg47r5fJlbG/XaDmr9q2ePcFXE60MXWSUgmt
	 IUIUs1nIVNJ174F+iXROxqV6ICk39+3tinfFqP/oqA+7dMMSBM3OQ7gGPRJotdrMQhq2E
	 RPonn/Pu29QDQGbuTYjqMHlMfUmpBUdNOJzxHIEgUCUJC3SuYzhvCkt8E1LbSHMbecg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9AE771F00936;
	Tue,  8 Dec 2026 12:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733840;
	bh=FTK9ueOx59piDB7TByOMxezMMbR6CMWN6yF1SHLdvkk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cq6mqkA4WdIPkt6DwvCnwTA/k69zbYQXGFah8piGJJ/UlhvkTpWF9uZpb0xciRzrN
	 03UqTMg3Ul0ISdjsZQHpKFymYRkcC/9aclJlROCJdFLJMImswU4VPgK6z6O9yQIFgF
	 FL9N3O43N/5+KAPDxpeXYfYb0AD6l5SiHrqSZWS8qQjBXUBTsOigXF8R4pnvBs6t2M
	 tNrGHIDGUYueaYKt32NwPmCo2REl3DPdMwFIYtWh/ClvH5kSFPcpD3Od38cpmd04d8
	 kw9/Vz2mUw47O/ksedZsUozQTGjQOZVDeUJ4MVtp2NVZOHpmPnGBij/GJaQCxF/KIP
	 wE7LjjvBZq9/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2947B51343;
	Tue,  8 Dec 2026 12:43:59 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 20:43:58 +0800
Subject: [PATCH 1/3] media: chips-media: wave5: Check the encoder frame
 buffer count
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
Message-Id: <20261208-wave5-fw-values-v1-1-95e26d68152b@gmail.com>
References: <20261208-wave5-fw-values-v1-0-95e26d68152b@gmail.com>
In-Reply-To: <20261208-wave5-fw-values-v1-0-95e26d68152b@gmail.com>
To: Nas Chung <nas.chung@chipsnmedia.com>, 
 Jackson Lee <jackson.lee@chipsnmedia.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796733837; l=1797;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=QksC1Iziy3+MK2RqSU8S9+tVVKgOTPTpOqFiwL/fvfY=;
 b=9GHgQNaQqplqyunMPbOAT3a+1yLmCxRCU32oj6Yo0kRJ89m0h+CTvxv2jDDXyjO85RSOkwBml
 F+Bs3Q0At77DYSjqEXlTlZ0spks2Qjbs2pEWL4vzdVkrgkLlk13W9V7
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

initialize_sequence() takes the frame buffer count from the
W5_RET_ENC_NUM_REQUIRED_FB register without a check. prepare_fb() fills
that many entries of inst->frame_vbuf and inst->frame_buf, which have
MAX_REG_FRAME entries each. The field after frame_vbuf is fbc_buf_count
itself. With a larger count the loop overwrites its own limit and
can write past the end of the instance.

Reject a count above MAX_REG_FRAME.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 9707a6254a8a ("media: chips-media: wave5: Add the v4l2 layer")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
index f9fcdf4c224b..87e2d33d6064 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
@@ -1288,6 +1288,12 @@ static int initialize_sequence(struct vpu_instance *inst)
 	if (ret)
 		return ret;
 
+	if (initial_info.min_frame_buffer_count > MAX_REG_FRAME) {
+		dev_err(inst->dev->dev, "%s: invalid frame buffer count: %u\n",
+			__func__, initial_info.min_frame_buffer_count);
+		return -EINVAL;
+	}
+
 	dev_dbg(inst->dev->dev, "%s: min_frame_buffer: %u | min_source_buffer: %u\n",
 		__func__, initial_info.min_frame_buffer_count,
 		initial_info.min_src_frame_count);

-- 
2.34.1



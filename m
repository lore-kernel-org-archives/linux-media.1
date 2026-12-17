Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512660;
	b=pCO6iQINVd/wNZLZovKL0c+ahywyaT1enWWlWTc9zZcDRhibfraXKE1ZYjU8TQQOnM5p
	 VCJeYAIijUb17T4AQthLiPvWXGKtc+bjc5GxaTzCx4VXYglc6bjx/qTQ5BWQVEWWJUg4O
	 JOB7CWX3jdO2gztXUDuvR0XN9PbMnBqmzyua7QBs5KiAejV/nW5vDGjCMROVg3+bbIfYx
	 lCXx/7m56jnoaYoyrrLUbeudzB2OAriwm+xiQCPDLmMCTpx8/UmUS1uFlxcRwpBl4C22m
	 z9Y/US4xEjPburllkFxROV22C3zP84edMoNRt+i4c+CDjDAcKLvFJZ2YSTd4CMFHJBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yptw/1FGMHMooeU3MnwZx8Cj++kH2FMaCUPS5WUiO10=;
	b=u1Sf9CKKHNQp5wDBaIrs6UwVaAhPpdIbUm+2fcaJ+Ikd9Dbzo/9a8hGgAMk2Z0TuIcuW
	 GWiwiYFfWl3Z+10oJjl3ko9orzQ1LEAa052vJlm2+M1cX8Vy+9ctw54fyEvD/UWd4azcz
	 SUfvUwFvOKqAis8Kf/DbhpuayU9Myc3F2ETcbAxl6sHg0W/R/G1vCTcZhzu7B+ffJjYhM
	 s0vm2kpGhcH7onaHiNw2AI9pAqqL2WYHRk+JjuY6Q4TQdQd/hxgAnj9eg1crE/4H1yIVs
	 b6nlh/JkOGtNnc2ZpVzIOoAZ7JTOMxHgbton6o7wYhwD+eYaH1yKR/u0zebgNqU5E0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtYYotKi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8782606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtYYotKi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5787E1F00936;
	Thu, 17 Dec 2026 13:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512660;
	bh=yptw/1FGMHMooeU3MnwZx8Cj++kH2FMaCUPS5WUiO10=;
	h=From:To:Cc:Subject:Date;
	b=PtYYotKi93eBQEIF4lLfNRZWG67N63dYdo2H3qTrNOyZIeR7BANT9E1Y/w+MPAiyj
	 eyM2lgdr1n8M4Cr1y2IZwHyP7RM3v6DN4mhWYtPpqb03JEjBiO4MeXz90gwtUuDazt
	 R6trjvVgQh8rDk4p35B6yq7uley8aKMxeG8EIkHdVHq69/zB2QsvZEba6tBfLaZFb2
	 kwNZSp4Xzz6Oxe1cj/YKDdW32Rzhd3ovsWHN1LpLNjEwM1cjb1OqnevuSZb7vp+XDZ
	 kqIusqtDOdTHYcMSWkKdk0moDs7KAq867CT8KucnP0X9fGjLm7IhtAAWUUGOaEhgFN
	 ugOEffod7WbMw==
From: Sasha Levin <sashal@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [PATCH] media: cx88: Call the WM8775 mute control outside reg_lock
Date: Thu, 17 Dec 2026 08:04:19 -0500
Message-ID: <20261217130419.2741496-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

On cx88 boards with a WM8775 audio ADC (Hauppauge Nova-S-Plus, HVR1300,
HVR3000, HVR4000 and KWorld DVB-S 100), changing the ALSA "Analog-TV
Switch" control calls sleeping functions with interrupts disabled.
snd_cx88_switch_put() holds chip->reg_lock with spin_lock_irq() while
it calls wm8775_s_ctrl(), which takes the WM8775 control handler mutex
in v4l2_ctrl_find() and v4l2_ctrl_s_ctrl() and then writes the WM8775
registers over I2C. With CONFIG_DEBUG_ATOMIC_SLEEP this prints "BUG:
sleeping function called from invalid context" when the switch
changes, and a contended mutex or I2C bus lock can schedule while
atomic. Any user with write access to the card's mixer can trigger it, for
example with amixer.

Update AUD_VOL_CTL under the lock as before and pass the new mute state
to the WM8775 after unlocking. snd_cx88_volume_put() already calls the
WM8775 outside reg_lock. ALSA serializes control writes on a card with
controls_rwsem, so the WM8775 still sees the changes in order.

Found with slockdep.

Fixes: 6951803c2402 ("[media] Add proper audio support for Nova-S Plus with wm8775 ADC")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/media/pci/cx88/cx88-alsa.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/pci/cx88/cx88-alsa.c b/drivers/media/pci/cx88/cx88-alsa.c
index d2534f90cfbad..6dee03cb03cfc 100644
--- a/drivers/media/pci/cx88/cx88-alsa.c
+++ b/drivers/media/pci/cx88/cx88-alsa.c
@@ -740,13 +740,13 @@ static int snd_cx88_switch_put(struct snd_kcontrol *kcontrol,
 	if (value->value.integer.value[0] != !(vol & bit)) {
 		vol ^= bit;
 		cx_swrite(SHADOW_AUD_VOL_CTL, AUD_VOL_CTL, vol);
-		/* Pass mute onto any WM8775 */
-		if (core->sd_wm8775 && ((1 << 6) == bit))
-			wm8775_s_ctrl(core,
-				      V4L2_CID_AUDIO_MUTE, 0 != (vol & bit));
 		ret = 1;
 	}
 	spin_unlock_irq(&chip->reg_lock);
+
+	/* Pass mute onto any WM8775 */
+	if (ret && core->sd_wm8775 && ((1 << 6) == bit))
+		wm8775_s_ctrl(core, V4L2_CID_AUDIO_MUTE, 0 != (vol & bit));
 	return ret;
 }
 
-- 
2.53.0


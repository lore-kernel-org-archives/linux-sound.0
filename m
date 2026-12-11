Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961565;
	b=YJW72WPza1bWx64zLcLyPu9aTnqcX1MAmCdz8+gGzV3/Zxz7XvoukIRWCbvyNFXc8eme
	 JCKW8005VihYQegXTCrB0+VK9PPJWBXqyioy5EKWsqzlcYJceMDk2PsF23Ok+vNeWiHBx
	 EEKgyM+JJ1qJnALmI18Nc0FJnP7dq0Vr37ZiTf3Xlsii9l5cIdXJDeIjLP/gYkh+Af/cz
	 EpU1pX35FjPnl2c+yvTR9lFVkE0ytVO++99UYLVrO92y93N3TQUulCSLxPwOifxkELbmQ
	 3W0Zboy1qesGnT/iDfYarAotHliXPy3jViwhFlGTngHg343owvbM5B6DvV1+tptNUwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961565;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Rbck1FGBYv5D0W345eV7bvEFaAi2y057UmZ+jyXaAi8=;
	b=duKJDI85663MTaIlgwuSd56EaZSdeKwavdf9uj2hK785244cGpPS/yQs8AH31wsQDyTO
	 aJJ8VwRs7UdwMOqpuMD05vvOxF1WGOqHcBI9dA5sm/feqxBvk0T8GyfHug2uTDBcJ7bCl
	 V2MkFDE917SL0Vlq7LZH0vTYOaGWq5/w2uizf94skU5d/SfrmkQRgu555n2ekTsSM3WI4
	 yeK0fmnt0pCRvb1HhmdvdAHP0sZYRKstfcPivPMqOpeNU2L7ydyfFDfk2nRazptIa2IvI
	 HzEAxkfkMRxe5IaZjux6o8U9FzJJBjCmors3Mw/Y80qtwG414aDTWsKFRx9jZg8E3UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pE7mT7oB;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 089CC606A32F;
	Fri, 11 Dec 2026 03:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 089CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pE7mT7oB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=Rbck1FGBYv5D0W345eV7bvEFaAi2y057Um
	Z+jyXaAi8=; b=pE7mT7oBUvn9Z75NRiykH9utErOlVzpMZ2qDdyk7SXV/6dLAzw
	dMwUaoYxsh7Abu7WtbDrEewjZiIn+b0xts/cg5x1bTDCOnfCGx9Ejn/rBydII9cC
	Gv26bW1oNyH5XfMAq4DKvpBAd9VYv03IFSE/eNBae8I/uSsJ7NsYW2IFs=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_jLsdBtrN51PAQ--.272S7;
	Fri, 11 Dec 2026 11:58:53 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 05/10] ASoC: codecs: aw88461: give the volume control a TLV and the usual name
Date: Fri, 11 Dec 2026 11:58:31 +0800
Message-ID: <20261211035836.2233433-6-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:3pYKCgCH_jLsdBtrN51PAQ--.272S7
X-Coremail-Antispam: 1UD129KBjvJXoW3Xw1DCFW8AryrZF45tr4fKrg_yoW7KF1DpF
	sxJFZrtFs0gw43Gw1jqF17X3ZayryxtanruwnFq3W2yw1vyrW09FW7Jw45JFnxCFykKr1U
	Ja15GrWrX3y3ZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmjb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU83UUUUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBHsx

The control was an untyped 0-1023 range named "Playback Volume", and the
written attenuation was the profile level plus the inverse of the control
value, so every value below the profile level mapped to mute and the dB
mapping was shifted by that level.  Once the driver is in a release that
range and name are userspace ABI.

Follow the AW88261: name it "PCM Playback Volume", describe the linear
1023-step attenuation of SYSCTRL2.VOL with DECLARE_TLV_DB_MINMAX(-9623, 0)
and drop the profile offset from the written value.  The control starts at
the profile level so that the initial level does not change.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 sound/soc/codecs/aw88461.c | 37 ++++++++++++++++++++++++++-----------
 1 file changed, 26 insertions(+), 11 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index e921069203e3..6ee9568c8e5c 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -17,6 +17,7 @@
 #include <linux/unaligned.h>
 #include <linux/workqueue.h>
 #include <sound/pcm_params.h>
+#include <sound/tlv.h>
 #include <sound/soc.h>
 
 #include "aw88395/aw88395_device.h"
@@ -43,6 +44,12 @@
 #define AW88461_I2SFS		GENMASK(7, 6)
 #define AW88461_I2SCTRL1_MASK	(AW88461_I2SSR | AW88461_I2SBCK | AW88461_I2SFS)
 #define AW88461_I2SSR_48KHZ	8
+/*
+ * SYSCTRL2.VOL is a linear attenuation in 1023 steps of 0.0940625 dB, i.e.
+ * 96.23 dB in total, unlike the 6 dB + 0.125 dB split of the AW88261.
+ */
+#define AW88461_MUTE_VOL	1023
+#define AW88461_VOL_MIN_DB	(-9623)	/* 0.01 dB units */
 #define AW88461_NOISE_GATE	BIT(0)
 #define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
 #define AW88461_BOOST_READY	BIT(9)
@@ -142,7 +149,8 @@ static int aw88461_down(struct aw88461 *amp, int error)
 	if (regmap_update_bits(map, AW88461_SYSCTRL, AW88461_I2SEN, 0))
 		dev_err(amp->aw_dev.dev, "failed to disable the I2S interface\n");
 	/* Write the register directly: aw88461_set_volume() is defined below. */
-	if (regmap_update_bits(map, AW88461_SYSCTRL2, AW88461_VOLUME, 1023))
+	if (regmap_update_bits(map, AW88461_SYSCTRL2, AW88461_VOLUME,
+			       AW88461_MUTE_VOL))
 		dev_err(amp->aw_dev.dev, "failed to reset the volume\n");
 	if (regmap_update_bits(map, AW88461_SYSCTRL,
 			       AW88461_AMPPD | AW88461_PWDN,
@@ -178,7 +186,8 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
 {
 	return regmap_update_bits(amp->aw_dev.regmap, AW88461_SYSCTRL2,
-				  AW88461_VOLUME, min(attenuation, 1023U));
+				  AW88461_VOLUME,
+				  min(attenuation, (unsigned int)AW88461_MUTE_VOL));
 }
 
 static int aw88461_fade(struct aw88461 *amp, int from, int to,
@@ -209,8 +218,8 @@ static int aw88461_stop(struct aw88461 *amp)
 				 AW88461_ULS_HMUTE, AW88461_ULS_HMUTE);
 	if (ret)
 		return aw88461_down(amp, ret);
-	ret = aw88461_fade(amp, min(amp->profile_volume + 1023 - amp->volume, 1023U),
-			   1023, 500);
+	ret = aw88461_fade(amp, AW88461_MUTE_VOL - amp->volume,
+			   AW88461_MUTE_VOL, 500);
 	if (ret)
 		return aw88461_down(amp, ret);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_HMUTE, AW88461_HMUTE);
@@ -304,8 +313,8 @@ static int aw88461_start(struct aw88461 *amp)
 				 AW88461_HMUTE | AW88461_ULS_HMUTE, 0);
 	if (ret)
 		goto down;
-	ret = aw88461_fade(amp, 1023,
-			   min(amp->profile_volume + 1023 - amp->volume, 1023U), 100);
+	ret = aw88461_fade(amp, AW88461_MUTE_VOL,
+			   AW88461_MUTE_VOL - amp->volume, 100);
 	if (ret)
 		goto down;
 	return 0;
@@ -523,13 +532,13 @@ static int aw88461_volume_put(struct snd_kcontrol *kcontrol,
 	long volume = value->value.integer.value[0];
 	int ret;
 
-	if (volume < 0 || volume > 1023)
+	if (volume < 0 || volume > AW88461_MUTE_VOL)
 		return -EINVAL;
 	guard(mutex)(&amp->lock);
 	if (amp->volume == volume)
 		return 0;
 	if (amp->powered) {
-		ret = aw88461_set_volume(amp, amp->profile_volume + 1023 - volume);
+		ret = aw88461_set_volume(amp, AW88461_MUTE_VOL - volume);
 		if (ret)
 			return aw88461_down(amp, ret);
 	}
@@ -537,9 +546,13 @@ static int aw88461_volume_put(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+static const DECLARE_TLV_DB_MINMAX(aw88461_volume_tlv,
+				   AW88461_VOL_MIN_DB, 0);
+
 static const struct snd_kcontrol_new aw88461_controls[] = {
-	SOC_SINGLE_EXT("Playback Volume", SND_SOC_NOPM, 0, 1023, 0,
-		       aw88461_volume_get, aw88461_volume_put),
+	SOC_SINGLE_EXT_TLV("PCM Playback Volume", SND_SOC_NOPM, 0,
+			   AW88461_MUTE_VOL, 0, aw88461_volume_get,
+			   aw88461_volume_put, aw88461_volume_tlv),
 };
 
 static int aw88461_event(struct snd_soc_dapm_widget *w,
@@ -614,7 +627,7 @@ static int aw88461_probe(struct i2c_client *client)
 	amp->aw_dev.chip_id = AW88461_CHIP_ID;
 	amp->aw_dev.prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
 	/* Play at the profile level until userspace sets a volume. */
-	amp->volume = 1023;
+	amp->volume = AW88461_MUTE_VOL;
 	ret = device_property_read_u32(&client->dev, "awinic,audio-channel", &amp->aw_dev.channel);
 	if (ret && device_property_present(&client->dev, "awinic,audio-channel"))
 		return ret;
@@ -645,6 +658,8 @@ static int aw88461_probe(struct i2c_client *client)
 	ret = aw88461_load_profile(amp);
 	if (ret)
 		return dev_err_probe(&client->dev, ret, "amplifier profile load failed\n");
+	/* Start at the level the ACF profile asks for (it is in raw steps). */
+	amp->volume = AW88461_MUTE_VOL - amp->profile_volume;
 	ret = devm_add_action_or_reset(&client->dev, aw88461_cancel_work, amp);
 	if (ret)
 		return ret;
-- 
2.53.0


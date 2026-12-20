Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735966;
	b=1T+i6hIJeyupzCcOGpGkgY2IxH4pxSV5tHt5JVtp91ZtD7NEUyhj4JBj5naMA2PvKpOm
	 ge+VymXa/jQh7pTVzqcZGLdnx8UZaNQNXg2rrzg/XayuEp80nTGI2zugdyRTxvXUqA00z
	 /zPy/crvnUfR5jcVgQa8uuzGHEb9GZZOsvmyFIXofrK/CtZeW0x48SzDG/I6KJg90b+Aw
	 9rAVnQjzpVK1iEYrz7zYJRNlCvAQ21GSNdo/KaUCt9JU32ZGv6t1OCyX45BqrAk7aGcDr
	 pnKMf5vonBkaBRo/GbkWWeJeNmObjNOfl2DpiH7ZnUUpmLFChT1Ii4NCYbdYa2BAcGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735966;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=GIv2DlHfgVTw6fs0SIRIE5z9Ciw7NbWNIWCGkMEm2I0=;
	b=cWS5S4JbE6dhBcnBXLyyB4eR+RLYehWNv6IV1TSsjlYlvG1MZ80B/kre/vJo1ZqFQoq6
	 MogMlVfHCKx4iIRvbyDDy0woC2VRTSR+hmw5vmRXWilWs+xvpsuaDM/fcX8BhGpAhUQi3
	 yCDnW9bI97emdx83lcICOQchEtZvZtJS7AEGPbM4VheqBTxIyjq31Rxi3aINNkOes49Ib
	 M5XLZkNCaWwnHO5wCYIHhnnRkexCzH8OFh9AXGDfb5nXnq/GctfJRVrxOQRN/wx6x767U
	 reR3LBIGSq3p5KTHV/gPjPMeCI9h1RlC4f0O+kV/4y/o3hCJCSFdLYLIBKw174/TpAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=xfWjwDGu;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1CCD606A332;
	Sun, 20 Dec 2026 03:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1CCD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=xfWjwDGu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=GIv2DlHfgVTw6fs0SIRIE5z9Ciw7NbWNIW
	CGkMEm2I0=; b=xfWjwDGudK8sDs43QmT4fj29ILuxlOaSns84FA1tY2Z9pdVApW
	z3JqXNkjYUMVlFRP3H8L4PiuWv3FVy2CGcFEBO4UbGjkgZ+sgMtrXDZ4VRtG+Fqw
	yEuh5KeK8JiCW4sUJu0BjFQ8GaIQIWdYZ5F0YQh2LlUhv/iBaz8vY3hys=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S8;
	Sun, 20 Dec 2026 11:05:51 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: marco_giunta@outlook.it,
	lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 06/11] ASoC: codecs: aw88461: give the volume control a TLV and the usual name
Date: Sun, 20 Dec 2026 11:05:45 +0800
Message-ID: <20261220030550.1032198-7-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S8
X-Coremail-Antispam: 1UD129KBjvJXoW3Xw1DCFW8XF1Dur1rJw1DZFb_yoW7tryUpF
	sxJFZrtFs0gw43Gw1jqF17X3ZayryxtanruwnFq3W2yw1vyrW09FW7Jw45JFnxCFykKr1U
	Aa15GrWrX3y3ZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2
	IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2
	xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxU2DUUUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAAIs1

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
---
 sound/soc/codecs/aw88461.c | 33 ++++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 15ee684d1d1a..2391e54d6bbe 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -17,6 +17,7 @@
 #include <linux/unaligned.h>
 #include <linux/workqueue.h>
 #include <sound/pcm_params.h>
+#include <sound/tlv.h>
 #include <sound/soc.h>
 
 #include "aw88395/aw88395_device.h"
@@ -42,6 +43,8 @@
 #define AW88461_I2SFS		GENMASK(7, 6)
 #define AW88461_I2SCTRL1_MASK	(AW88461_I2SSR | AW88461_I2SBCK | AW88461_I2SFS)
 #define AW88461_I2SSR_48KHZ	8
+#define AW88461_MUTE_VOL	1023
+#define AW88461_VOL_MIN_DB	(-9623)	/* 0.01 dB units */
 #define AW88461_NOISE_GATE	BIT(0)
 #define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
 #define AW88461_BOOST_READY	BIT(9)
@@ -139,7 +142,8 @@ static int aw88461_down(struct aw88461 *amp, int error)
 	if (regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0))
 		dev_err(amp->aw_dev.dev, "failed to disable the transmitter\n");
 	/* Write the register directly: aw88461_set_volume() is defined below. */
-	if (regmap_update_bits(map, AW88461_SYSCTRL2, AW88461_VOLUME, 1023))
+	if (regmap_update_bits(map, AW88461_SYSCTRL2, AW88461_VOLUME,
+			       AW88461_MUTE_VOL))
 		dev_err(amp->aw_dev.dev, "failed to reset the volume\n");
 	if (regmap_update_bits(map, AW88461_SYSCTRL,
 			       AW88461_AMPPD | AW88461_PWDN,
@@ -175,7 +179,8 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
 {
 	return regmap_update_bits(amp->aw_dev.regmap, AW88461_SYSCTRL2,
-				  AW88461_VOLUME, min(attenuation, 1023U));
+				  AW88461_VOLUME,
+				  min(attenuation, (unsigned int)AW88461_MUTE_VOL));
 }
 
 static int aw88461_fade(struct aw88461 *amp, int from, int to,
@@ -206,8 +211,8 @@ static int aw88461_stop(struct aw88461 *amp)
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
@@ -294,8 +299,8 @@ static int aw88461_start(struct aw88461 *amp)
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
@@ -513,13 +518,13 @@ static int aw88461_volume_put(struct snd_kcontrol *kcontrol,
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
@@ -527,9 +532,13 @@ static int aw88461_volume_put(struct snd_kcontrol *kcontrol,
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
@@ -604,7 +613,7 @@ static int aw88461_probe(struct i2c_client *client)
 	amp->aw_dev.chip_id = AW88461_CHIP_ID;
 	amp->aw_dev.prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
 	/* Play at the profile level until userspace sets a volume. */
-	amp->volume = 1023;
+	amp->volume = AW88461_MUTE_VOL;
 	ret = device_property_read_u32(&client->dev, "awinic,audio-channel", &amp->aw_dev.channel);
 	if (ret && device_property_present(&client->dev, "awinic,audio-channel"))
 		return ret;
@@ -635,6 +644,8 @@ static int aw88461_probe(struct i2c_client *client)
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942813;
	b=uPcEIYS4sbVgCg2SFSb4mydqu0HFGT6ezzfz7ekHCb3vWdseLIJ5lCEGivMmN8f4ZwNv
	 NQFqxT1p02V1rjFjTkezC9hvtlVReWa3j88A69/9gAeNfsf+S06xxnmlcXkjL9/Zb+h1l
	 LsY1yvHbWcmc77K+IE6s0tJkfFbwsTP+8XeovXF+OKwJZXpkpxEQb0FlrS0aa4+ev50sF
	 FJ/BYOr7OpC+rckM9/G/1xZ/ppIMYIvxHAj5CJ94JiF3902bfJ32/zjMPAtqoK/rNqSWU
	 JmgLOCCIOQ76sycb6xAKboo8ieOP++csWewT/4pix9EsCS0FhUacvEnIrcWXRjrX6Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942813;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=eWPdxFJtG63f0UbvkJDYqU6CCCTmbWmdAjppqrEDsss=;
	b=MIiLlRpMGThI6nfJRNBD0B5Zyr/ZU3a2813LObeuigOMivhZz3C7bF6wtFs135AwSwgX
	 zX9FcQctS7Y+YsObDpxrBmqJ6JPt3yvgEG5Yu9hJseh4trdVIyd6ZJckU4IXdLdZippyD
	 bu/Lm88f9nFyxrl/CD4nTyk9xLV4aDbMVeaAoLTUhMHNE5+mN4Ol/05nd4K1E4duNLcHw
	 BWSNaVqA8QOXxSa6u3KXfBVO5mgrq30QGjHgH+wdgIuE3cELbKRecNPbTU0bp9ZQVyaBD
	 pt/UskmOGQToxDk6jlz1NM7t9h3MJ4ABZMdDxWaWOmbgChC9eJraKumXS9xO6lI/h0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="TFn7aMz/";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07F26606A333;
	Tue, 22 Dec 2026 12:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F26606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TFn7aMz/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=eWPdxFJtG63f0UbvkJDYqU6CCCTmbWmdAj
	ppqrEDsss=; b=TFn7aMz/V4AjwHicKRubJycK2DaUQY+cyLm0hCnT0g7pYWYNQe
	bNeJp3QZSAib1b6F3oGY7CkpiRP/KctGOUvDst3z+Vpkqif/RmCaEc5KIWhhQanT
	JBPV5XtYT9u/7fpbvfMwMlBjhKAl4ZSYooImfnnxYCc5l9rYcEcWoVsU0=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S8;
	Tue, 22 Dec 2026 20:32:18 +0800 (CST)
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
Subject: [PATCH v3 06/11] ASoC: codecs: aw88461: give the volume control a TLV and the usual name
Date: Tue, 22 Dec 2026 20:32:08 +0800
Message-ID: <20261222123213.1311302-7-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222123213.1311302-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261222123213.1311302-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S8
X-Coremail-Antispam: 1UD129KBjvJXoW3Xw1DCFW8XF1Dur1rJw1DZFb_yoW7Kr1rpF
	sxJFZrtFs0gw43Gw1jqF17X3ZayryxtanruwnFq3W2yw1vyrW09FW7Jw45JFnxCFyDKr1U
	Ja15GrWrX3y3ZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmjb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI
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
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQArsa

The control was an untyped 0-1023 range named "Playback Volume", and the
written attenuation was the profile level plus the inverse of the control
value, so every value below the profile level mapped to mute and the dB
mapping was shifted by that level.  Once the driver is in a release that
range and name are userspace ABI.

Follow the AW88261: name it "PCM Playback Volume", describe the linear
1023-step attenuation of SYSCTRL2.VOL with DECLARE_TLV_DB_MINMAX(-9623, 0)
and drop the profile offset from the written value.  The control starts at
the profile level so that the initial level does not change.

Fixes: e316e097ee60 ("ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver")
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
index 82d1cedd2bb9..f993e557b310 100644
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
@@ -153,7 +156,8 @@ static int aw88461_down(struct aw88461 *amp, int error)
 	if (regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0))
 		dev_err(amp->aw_dev.dev, "failed to disable the transmitter\n");
 	/* Write the register directly: aw88461_set_volume() is defined below. */
-	if (regmap_update_bits(map, AW88461_SYSCTRL2, AW88461_VOLUME, 1023))
+	if (regmap_update_bits(map, AW88461_SYSCTRL2, AW88461_VOLUME,
+			       AW88461_MUTE_VOL))
 		dev_err(amp->aw_dev.dev, "failed to reset the volume\n");
 	if (regmap_update_bits(map, AW88461_SYSCTRL,
 			       AW88461_AMPPD | AW88461_PWDN,
@@ -185,7 +189,8 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
 {
 	return regmap_update_bits(amp->aw_dev.regmap, AW88461_SYSCTRL2,
-				  AW88461_VOLUME, min(attenuation, 1023U));
+				  AW88461_VOLUME,
+				  min(attenuation, (unsigned int)AW88461_MUTE_VOL));
 }
 
 static int aw88461_fade(struct aw88461 *amp, int from, int to,
@@ -216,8 +221,8 @@ static int aw88461_stop(struct aw88461 *amp)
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
@@ -304,8 +309,8 @@ static int aw88461_start(struct aw88461 *amp)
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
@@ -523,13 +528,13 @@ static int aw88461_volume_put(struct snd_kcontrol *kcontrol,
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
@@ -537,9 +542,13 @@ static int aw88461_volume_put(struct snd_kcontrol *kcontrol,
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
@@ -614,7 +623,7 @@ static int aw88461_probe(struct i2c_client *client)
 	amp->aw_dev.chip_id = AW88461_CHIP_ID;
 	amp->aw_dev.prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
 	/* Play at the profile level until userspace sets a volume. */
-	amp->volume = 1023;
+	amp->volume = AW88461_MUTE_VOL;
 	ret = device_property_read_u32(&client->dev, "awinic,audio-channel", &amp->aw_dev.channel);
 	if (ret && device_property_present(&client->dev, "awinic,audio-channel"))
 		return ret;
@@ -645,6 +654,8 @@ static int aw88461_probe(struct i2c_client *client)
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942755;
	b=5t7V/AFeHtMjFCFp/LFaczeY8iwXnOr15nEUQaLTLRSwtiaqWnWbkfI+jxL263cPMYTx
	 QYbLHIWgx79CZP3ToLNUUuSWQjt+yIG6WnGpUwblujc/KpK5ol5eFcezkuel1lREYGNj0
	 sNvORPBD36DtxWsmpvlhPtpSFF9iEmx6KBrf7YFOC/b5GV9//ADYXOgVBGL0jrTDJMFwc
	 5RMMAD3+JR0u/gSyzGy0UVxLFmWuIAIvwVMVyRux2AioHWEvr47ZHAsUX8VE6Egq+x30F
	 0gwBZfKr5/J+2nVlE9bqjX4fcZkWxe78e9av8j4n3MPGPCtfpLbNNrXf2s/zZqL7qOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942755;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zFZOACdoO35YunzXyRerIkONF+dyc1n/9O9V9q3i6eE=;
	b=BFt2rF7000xMuam7rV5jLx8Y9IwEth8DpFzxNINUjxNuoRc6ebjY45iOtyDOHqehNldT
	 X5XYY6BOOYouQ/4F4Cmg/M4C1+yuwSGAsS9vf0q9zuhlYG3QUJgqlZJkT465v7J8lHZuR
	 6Ej/2L4dXYxfoONjcjktC+3mE7epoZLv657FJsWa3vZVAXGUg8nDRKpJvjQsLXptyaSTN
	 rgNIIzi+VuQgh39978O1FiS9+J6sOh6HUHy9LqL2fQvAbe4ITozHClAsOk66oRxeB8uG9
	 LMwUzfZBhcwXnYDNvEL53fEII0UxtwdzrmpKxeb9BO4+z9l+gQrnm0p4EL1z/cUV9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=DIkG6WMS;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3ED4606A338;
	Tue, 22 Dec 2026 12:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3ED4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=DIkG6WMS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=zFZOACdoO35YunzXyRerIkONF+dyc1n/9O
	9V9q3i6eE=; b=DIkG6WMSMRclT09rCFsGdZAa4N11xGy0d6Io/eQnkErNLOA1gR
	2Tce9TuvGo72GZ6FNwRBOXZZJQzLWqD8EC8fatyLU3KJEhaYeDd+LBTzdLCg+XVQ
	BP1JFtOz4d6mBGUiCHizWf2GfVEAFMpwkXa+lDGmKdCvenhm+HfQHnmhw=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S13;
	Tue, 22 Dec 2026 20:32:24 +0800 (CST)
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
Subject: [PATCH v3 11/11] ASoC: codecs: aw88461: name registers and masks consistently
Date: Tue, 22 Dec 2026 20:32:13 +0800
Message-ID: <20261222123213.1311302-12-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S13
X-Coremail-Antispam: 1UD129KBjvJXoW3CF1UGrW5KrWDXFWDJryDtrb_yoWkKFyUpF
	yYyFyDtrn0grs8Jr10qF1DX3WrZr18tFZ7WFy7Ka1jyw1qyr4SkF4rCayrJF9xGF1Dtr15
	Aan8GryrJa43Z3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUgebkDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQAwsB

Register addresses end in _REG, bit and field masks in _MASK and the soft
reset value in _VALUE, so the macros say how they are used.  Purely
mechanical.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 148 +++++++++++++++++++------------------
 1 file changed, 75 insertions(+), 73 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index e31f99d71a50..c695ac221e25 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -22,35 +22,36 @@
 
 #include "aw88395/aw88395_device.h"
 
-#define AW88461_ID		0x00
-#define AW88461_SYSST		0x01
-#define AW88461_SYSINTM		0x03
-#define AW88461_SYSCTRL		0x04
-#define AW88461_SYSCTRL2		0x05
-#define AW88461_I2SCTRL1		0x06
-#define AW88461_NGCTRL3		0x5e
+#define AW88461_ID_REG		0x00
+#define AW88461_SYSST_REG		0x01
+#define AW88461_SYSINTM_REG		0x03
+#define AW88461_SYSCTRL_REG		0x04
+#define AW88461_SYSCTRL2_REG		0x05
+#define AW88461_I2SCTRL1_REG		0x06
+#define AW88461_NGCTRL3_REG		0x5e
 #define AW88461_CHIP_ID		0x2308
 #define AW88461_ACF_FILE	"aw88461_acf.bin"
-#define AW88461_SOFT_RESET	0x55aa
-#define AW88461_PWDN		BIT(0)
-#define AW88461_AMPPD		BIT(1)
-#define AW88461_HMUTE		BIT(8)
-#define AW88461_TXEN		BIT(13)
-#define AW88461_ULS_HMUTE	BIT(15)
-#define AW88461_VOLUME		GENMASK(9, 0)
-#define AW88461_I2SSR		GENMASK(3, 0)
-#define AW88461_I2SBCK		GENMASK(5, 4)
-#define AW88461_I2SFS		GENMASK(7, 6)
-#define AW88461_I2SCTRL1_MASK	(AW88461_I2SSR | AW88461_I2SBCK | AW88461_I2SFS)
+#define AW88461_SOFT_RESET_VALUE	0x55aa
+#define AW88461_PWDN_MASK		BIT(0)
+#define AW88461_AMPPD_MASK		BIT(1)
+#define AW88461_HMUTE_MASK		BIT(8)
+#define AW88461_TXEN_MASK		BIT(13)
+#define AW88461_ULS_HMUTE_MASK	BIT(15)
+#define AW88461_VOL_MASK		GENMASK(9, 0)
+#define AW88461_I2SSR_MASK		GENMASK(3, 0)
+#define AW88461_I2SBCK_MASK		GENMASK(5, 4)
+#define AW88461_I2SFS_MASK		GENMASK(7, 6)
+#define AW88461_I2SCTRL1_MASK	(AW88461_I2SSR_MASK | AW88461_I2SBCK_MASK | \
+				 AW88461_I2SFS_MASK)
 #define AW88461_I2SSR_48KHZ	8
 #define AW88461_MUTE_VOL	1023
 #define AW88461_VOL_MIN_DB	(-9623)	/* 0.01 dB units */
 #define AW88461_FADE_STEP	64
-#define AW88461_NOISE_GATE	BIT(0)
-#define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
-#define AW88461_BOOST_READY	BIT(9)
-#define AW88461_SWITCHING	BIT(8)
-#define AW88461_FAULTS		(BIT(11) | BIT(3) | BIT(1))
+#define AW88461_NOISE_GATE_MASK	BIT(0)
+#define AW88461_PLL_LOCK_MASK		(BIT(4) | BIT(0))
+#define AW88461_BOOST_READY_MASK	BIT(9)
+#define AW88461_SWITCHING_MASK	BIT(8)
+#define AW88461_FAULTS_MASK		(BIT(11) | BIT(3) | BIT(1))
 
 #define AW88461_DELAY_SLACK_US		200
 #define AW88461_RESET_SETTLE_SLACK_US	500
@@ -126,7 +127,7 @@ static int aw88461_apply_seq(struct aw88461 *amp)
 	unsigned int i, address, value;
 	int ret;
 
-	ret = regmap_write(map, AW88461_ID, AW88461_SOFT_RESET);
+	ret = regmap_write(map, AW88461_ID_REG, AW88461_SOFT_RESET_VALUE);
 	if (ret)
 		return ret;
 	usleep_range(AW88461_SOFT_RESET_DELAY_US,
@@ -137,17 +138,17 @@ static int aw88461_apply_seq(struct aw88461 *amp)
 		/* PID 2308 has no software VCALB register; ff is its sentinel. */
 		if (address == 0xff && !value)
 			continue;
-		if (address == AW88461_SYSINTM)
+		if (address == AW88461_SYSINTM_REG)
 			value = 0xffff;
-		if (address == AW88461_SYSCTRL) {
-			amp->profile_txen = value & AW88461_TXEN;
-			value |= AW88461_PWDN | AW88461_AMPPD |
-				 AW88461_HMUTE | AW88461_ULS_HMUTE;
-			value &= ~AW88461_TXEN;
+		if (address == AW88461_SYSCTRL_REG) {
+			amp->profile_txen = value & AW88461_TXEN_MASK;
+			value |= AW88461_PWDN_MASK | AW88461_AMPPD_MASK |
+				 AW88461_HMUTE_MASK | AW88461_ULS_HMUTE_MASK;
+			value &= ~AW88461_TXEN_MASK;
 		}
-		if (address == AW88461_SYSCTRL2) {
-			amp->profile_volume = value & AW88461_VOLUME;
-			value |= AW88461_VOLUME;
+		if (address == AW88461_SYSCTRL2_REG) {
+			amp->profile_volume = value & AW88461_VOL_MASK;
+			value |= AW88461_VOL_MASK;
 		}
 		ret = regmap_write(map, address, value);
 		if (ret)
@@ -173,19 +174,19 @@ static int aw88461_down(struct aw88461 *amp, int error)
 	struct regmap *map = amp->aw_dev.regmap;
 
 	amp->powered = false;
-	if (regmap_update_bits(map, AW88461_SYSCTRL,
-			       AW88461_HMUTE | AW88461_ULS_HMUTE,
-			       AW88461_HMUTE | AW88461_ULS_HMUTE))
+	if (regmap_update_bits(map, AW88461_SYSCTRL_REG,
+			       AW88461_HMUTE_MASK | AW88461_ULS_HMUTE_MASK,
+			       AW88461_HMUTE_MASK | AW88461_ULS_HMUTE_MASK))
 		dev_err(amp->aw_dev.dev, "failed to mute the amplifier\n");
-	if (regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0))
+	if (regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_TXEN_MASK, 0))
 		dev_err(amp->aw_dev.dev, "failed to disable the transmitter\n");
 	/* Write the register directly: aw88461_set_volume() is defined below. */
-	if (regmap_update_bits(map, AW88461_SYSCTRL2, AW88461_VOLUME,
+	if (regmap_update_bits(map, AW88461_SYSCTRL2_REG, AW88461_VOL_MASK,
 			       AW88461_MUTE_VOL))
 		dev_err(amp->aw_dev.dev, "failed to reset the volume\n");
-	if (regmap_update_bits(map, AW88461_SYSCTRL,
-			       AW88461_AMPPD | AW88461_PWDN,
-			       AW88461_AMPPD | AW88461_PWDN))
+	if (regmap_update_bits(map, AW88461_SYSCTRL_REG,
+			       AW88461_AMPPD_MASK | AW88461_PWDN_MASK,
+			       AW88461_AMPPD_MASK | AW88461_PWDN_MASK))
 		dev_err(amp->aw_dev.dev, "failed to power down the amplifier\n");
 	return error;
 }
@@ -205,15 +206,15 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 	if (aw88461_apply_seq(amp))
 		return -EIO;
 	if (amp->i2sctrl1)
-		regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
+		regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1_REG,
 				   AW88461_I2SCTRL1_MASK, amp->i2sctrl1);
 	return aw88461_down(amp, -EIO);
 }
 
 static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
 {
-	return regmap_update_bits(amp->aw_dev.regmap, AW88461_SYSCTRL2,
-				  AW88461_VOLUME,
+	return regmap_update_bits(amp->aw_dev.regmap, AW88461_SYSCTRL2_REG,
+				  AW88461_VOL_MASK,
 				  min(attenuation, (unsigned int)AW88461_MUTE_VOL));
 }
 
@@ -242,27 +243,28 @@ static int aw88461_stop(struct aw88461 *amp)
 	if (!amp->powered)
 		return 0;
 	amp->powered = false;
-	ret = regmap_update_bits(map, AW88461_SYSCTRL,
-				 AW88461_ULS_HMUTE, AW88461_ULS_HMUTE);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG,
+				 AW88461_ULS_HMUTE_MASK, AW88461_ULS_HMUTE_MASK);
 	if (ret)
 		goto down;
 	ret = aw88461_fade(amp, AW88461_MUTE_VOL - amp->volume,
 			   AW88461_MUTE_VOL, AW88461_FADE_OUT_STEP_US);
 	if (ret)
 		goto down;
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_HMUTE, AW88461_HMUTE);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG,
+				 AW88461_HMUTE_MASK, AW88461_HMUTE_MASK);
 	if (ret)
 		goto down;
 	usleep_range(AW88461_MUTE_DELAY_US,
 		     AW88461_MUTE_DELAY_US + AW88461_MUTE_DELAY_SLACK_US);
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_TXEN_MASK, 0);
 	if (ret)
 		goto down;
 	usleep_range(AW88461_TXEN_DELAY_US,
 		     AW88461_TXEN_DELAY_US + AW88461_DELAY_SLACK_US);
-	ret = regmap_update_bits(map, AW88461_SYSCTRL,
-				 AW88461_AMPPD | AW88461_PWDN,
-				 AW88461_AMPPD | AW88461_PWDN);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG,
+				 AW88461_AMPPD_MASK | AW88461_PWDN_MASK,
+				 AW88461_AMPPD_MASK | AW88461_PWDN_MASK);
 	if (ret)
 		goto down;
 	return 0;
@@ -283,15 +285,15 @@ static int aw88461_start(struct aw88461 *amp)
 
 	if (amp->powered || !aw88461_active(amp))
 		return 0;
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_PWDN, 0);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_PWDN_MASK, 0);
 	if (ret)
 		goto down;
 	amp->powered = true;
 	usleep_range(AW88461_PWDN_DELAY_US,
 		     AW88461_PWDN_DELAY_US + AW88461_DELAY_SLACK_US);
-	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
-				       (status & AW88461_PLL_LOCK) == AW88461_PLL_LOCK ||
-				       (status & AW88461_FAULTS) ||
+	ret = regmap_read_poll_timeout(map, AW88461_SYSST_REG, status,
+				       (status & AW88461_PLL_LOCK_MASK) == AW88461_PLL_LOCK_MASK ||
+				       (status & AW88461_FAULTS_MASK) ||
 				       !aw88461_active(amp),
 				       AW88461_POLL_INTERVAL_US,
 				       AW88461_PLL_LOCK_TIMEOUT_US);
@@ -305,24 +307,24 @@ static int aw88461_start(struct aw88461 *amp)
 	 */
 	if (!aw88461_active(amp))
 		return aw88461_stop(amp);
-	if (status & AW88461_FAULTS)
+	if (status & AW88461_FAULTS_MASK)
 		return aw88461_recover(amp, status);
-	if ((status & AW88461_PLL_LOCK) != AW88461_PLL_LOCK)
+	if ((status & AW88461_PLL_LOCK_MASK) != AW88461_PLL_LOCK_MASK)
 		return aw88461_stop(amp);
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_AMPPD, 0);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_AMPPD_MASK, 0);
 	if (ret)
 		goto down;
 	usleep_range(AW88461_AMPPD_DELAY_US,
 		     AW88461_AMPPD_DELAY_US + AW88461_DELAY_SLACK_US);
-	ret = regmap_read(map, AW88461_NGCTRL3, &noise_gate);
+	ret = regmap_read(map, AW88461_NGCTRL3_REG, &noise_gate);
 	if (ret)
 		goto down;
-	ready = AW88461_PLL_LOCK | AW88461_BOOST_READY;
-	if (!(noise_gate & AW88461_NOISE_GATE))
-		ready |= AW88461_SWITCHING;
-	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
+	ready = AW88461_PLL_LOCK_MASK | AW88461_BOOST_READY_MASK;
+	if (!(noise_gate & AW88461_NOISE_GATE_MASK))
+		ready |= AW88461_SWITCHING_MASK;
+	ret = regmap_read_poll_timeout(map, AW88461_SYSST_REG, status,
 				       (status & ready) == ready ||
-				       (status & AW88461_FAULTS) ||
+				       (status & AW88461_FAULTS_MASK) ||
 				       !aw88461_active(amp),
 				       AW88461_POLL_INTERVAL_US,
 				       AW88461_READY_TIMEOUT_US);
@@ -332,16 +334,16 @@ static int aw88461_start(struct aw88461 *amp)
 	}
 	if (!aw88461_active(amp))
 		return aw88461_stop(amp);
-	if (status & AW88461_FAULTS)
+	if (status & AW88461_FAULTS_MASK)
 		return aw88461_recover(amp, status);
 	if ((status & ready) != ready)
 		return aw88461_stop(amp);
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN,
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_TXEN_MASK,
 				 amp->profile_txen);
 	if (ret)
 		goto down;
-	ret = regmap_update_bits(map, AW88461_SYSCTRL,
-				 AW88461_HMUTE | AW88461_ULS_HMUTE, 0);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG,
+				 AW88461_HMUTE_MASK | AW88461_ULS_HMUTE_MASK, 0);
 	if (ret)
 		goto down;
 	ret = aw88461_fade(amp, AW88461_MUTE_VOL,
@@ -450,11 +452,11 @@ static int aw88461_hw_params(struct snd_pcm_substream *substream,
 		return -EINVAL;
 	}
 	frame = params_physical_width(params) == 16 ? 0 : 2;
-	val = FIELD_PREP(AW88461_I2SFS, width) |
-	      FIELD_PREP(AW88461_I2SBCK, frame) |
-	      FIELD_PREP(AW88461_I2SSR, AW88461_I2SSR_48KHZ);
+	val = FIELD_PREP(AW88461_I2SFS_MASK, width) |
+	      FIELD_PREP(AW88461_I2SBCK_MASK, frame) |
+	      FIELD_PREP(AW88461_I2SSR_MASK, AW88461_I2SSR_48KHZ);
 	guard(mutex)(&amp->lock);
-	ret = regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
+	ret = regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1_REG,
 				 AW88461_I2SCTRL1_MASK, val);
 	if (ret)
 		return aw88461_down(amp, ret);
@@ -651,7 +653,7 @@ static int aw88461_probe(struct i2c_client *client)
 			return ret;
 	}
 	aw88461_hw_reset(amp);
-	ret = regmap_read(amp->aw_dev.regmap, AW88461_ID, &id);
+	ret = regmap_read(amp->aw_dev.regmap, AW88461_ID_REG, &id);
 	if (ret)
 		return ret;
 	if (id != AW88461_CHIP_ID)
-- 
2.53.0


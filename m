Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961561;
	b=4g4/pjxaJkw5Do1g7nm5Bk6f98i/AWSkGD0zu24yBhO1jaWFmfJyGrP81lKNw/PeoiYj
	 Jh5PBAHK/Dloe7V3LwpyhsQ9ANS/4x5Z7Gk3lByh1WcZOjYa2S4yKSJZ5oTwhkCm8/27s
	 CmpftV2iNoKnVUFmgRd//uZF15E1VI8qVZ0luk64Mh3RuYjHBhdRraMHOqHCvQAeGKoCv
	 NLfTWlMoSMPzJ9OSBOcPdTsvEX5q+0HbEKNLNe+fPL4T+o8ZAwYhh5Yo9meN8tcdzs3ZD
	 wIxXkF3N8jfkpmYiC15SWqupXc6+JMLCxwxGbeEnfQrIQ8+2StHDznkrlkWq5iNDlcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961561;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ks/iLQKFn1Abw3kf+8VGBeWCmN+djcb6g4FHswR5Q/Q=;
	b=D0ClHOWIMhJG/UNFykWKsqOSHEVuqt3i/XLcLcNse6plRahs9FoDOEIW6hts3enMW3UB
	 4yylOxcliOgBUlVG8r99aNQEsmsNHhe0TIDmI8GoGIHOBn2b4yVHgKRwGN8Q1w61/CX/T
	 tB1drSzwFNUKpi++CBGVS+loE9Y/nge/8ur40BH/fLEsB65mpE7G2msz7RJapkayeXfkC
	 0Hnp4RCNJj0pctSKiMmouI8YvspIeuikCQQ3bkhxP7TWzxAJUP966o/qzfHtQNV6GQ2Z7
	 0KsyhZAfiluGd4l8gQA2oNyTtZFqnXNlhMhKpxYYQhp7mbxXfc/QkkeZG5RiROwPv4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dbLSgL+5;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDC39606A31A;
	Fri, 11 Dec 2026 03:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dbLSgL+5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=ks/iLQKFn1Abw3kf+8VGBeWCmN+djcb6g4
	FHswR5Q/Q=; b=dbLSgL+5QZbXg7SBfWn956P0raLTbf4BA/KlSAT1/tNBLA6x4k
	7pp/MMm+YxOBa4169NoTetSyDdlNR1vZjmChxkwO3hT8s/ffY2h3ycbQNu99u3Le
	XM4hi+3j3FlrUaMgTRjrjqPiTh0/N2YtUXdYgqnHRyjh9gSBagv+9Ltuo=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_jLsdBtrN51PAQ--.272S12;
	Fri, 11 Dec 2026 11:58:56 +0800 (CST)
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
Subject: [PATCH 10/10] ASoC: codecs: aw88461: name registers and masks consistently
Date: Fri, 11 Dec 2026 11:58:36 +0800
Message-ID: <20261211035836.2233433-11-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_jLsdBtrN51PAQ--.272S12
X-Coremail-Antispam: 1UD129KBjvAXoW3CF1UGrW5KFy5KFykGw15urg_yoW8JFykto
	W3X3W3tw1jq3y0qr1UG347t3srWa4UCw1SkrW7Aws7J3WDt3W8uw4xWFs3Gr1avr47tw1U
	XFn2qr45WrnxZFy7n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUOc7k0a2IF6w4xM7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
	I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2
	F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjx
	v20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2
	z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04
	v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2
	KfnxnUUI43ZEXa7IU8-o7tUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBMs6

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

 sound/soc/codecs/aw88461.c | 158 +++++++++++++++++++------------------
 1 file changed, 80 insertions(+), 78 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 8b8b1b3e35ad..989f43b26e56 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -22,27 +22,28 @@
 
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
-#define AW88461_I2SEN		BIT(6)	/* SYSCTRL, not an I2SCTRL1 bit */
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
+#define AW88461_I2SEN_MASK		BIT(6)	/* SYSCTRL, not an I2SCTRL1 bit */
+#define AW88461_ULS_HMUTE_MASK	BIT(15)
+#define AW88461_VOL_MASK		GENMASK(9, 0)
+#define AW88461_I2SSR_MASK		GENMASK(3, 0)
+#define AW88461_I2SBCK_MASK		GENMASK(5, 4)
+#define AW88461_I2SFS_MASK		GENMASK(7, 6)
+#define AW88461_I2SCTRL1_MASK	(AW88461_I2SSR_MASK | AW88461_I2SBCK_MASK | \
+				 AW88461_I2SFS_MASK)
 #define AW88461_I2SSR_48KHZ	8
 /*
  * SYSCTRL2.VOL is a linear attenuation in 1023 steps of 0.0940625 dB, i.e.
@@ -62,11 +63,11 @@
 #define AW88461_FADE_STEP		64
 #define AW88461_FADE_IN_STEP_US		100
 #define AW88461_FADE_OUT_STEP_US	500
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
 
 struct aw88461 {
 	struct aw_device aw_dev;
@@ -106,7 +107,7 @@ static int aw88461_apply_seq(struct aw88461 *amp)
 	unsigned int i, address, value;
 	int ret;
 
-	ret = regmap_write(map, AW88461_ID, AW88461_SOFT_RESET);
+	ret = regmap_write(map, AW88461_ID_REG, AW88461_SOFT_RESET_VALUE);
 	if (ret)
 		return ret;
 	usleep_range(AW88461_RESET_DELAY_US, AW88461_RESET_DELAY_US + 200);
@@ -116,17 +117,17 @@ static int aw88461_apply_seq(struct aw88461 *amp)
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
@@ -152,21 +153,21 @@ static int aw88461_down(struct aw88461 *amp, int error)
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
-	if (regmap_update_bits(map, AW88461_SYSCTRL, AW88461_I2SEN, 0))
+	if (regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_I2SEN_MASK, 0))
 		dev_err(amp->aw_dev.dev, "failed to disable the I2S interface\n");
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
@@ -190,15 +191,15 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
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
 
@@ -227,28 +228,29 @@ static int aw88461_stop(struct aw88461 *amp)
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
 	usleep_range(AW88461_MUTE_DELAY_US, AW88461_MUTE_DELAY_US + 500);
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_TXEN_MASK, 0);
 	if (ret)
 		goto down;
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_I2SEN, 0);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_I2SEN_MASK, 0);
 	if (ret)
 		goto down;
 	usleep_range(AW88461_TXEN_DELAY_US, AW88461_TXEN_DELAY_US + 200);
-	ret = regmap_update_bits(map, AW88461_SYSCTRL,
-				 AW88461_AMPPD | AW88461_PWDN,
-				 AW88461_AMPPD | AW88461_PWDN);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG,
+				 AW88461_AMPPD_MASK | AW88461_PWDN_MASK,
+				 AW88461_AMPPD_MASK | AW88461_PWDN_MASK);
 	if (ret)
 		goto down;
 	return 0;
@@ -269,14 +271,14 @@ static int aw88461_start(struct aw88461 *amp)
 
 	if (amp->powered || !aw88461_active(amp))
 		return 0;
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_PWDN, 0);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_PWDN_MASK, 0);
 	if (ret)
 		goto down;
 	amp->powered = true;
 	usleep_range(AW88461_PWDN_DELAY_US, AW88461_PWDN_DELAY_US + 200);
-	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
-				       (status & AW88461_PLL_LOCK) == AW88461_PLL_LOCK ||
-				       (status & AW88461_FAULTS) ||
+	ret = regmap_read_poll_timeout(map, AW88461_SYSST_REG, status,
+				       (status & AW88461_PLL_LOCK_MASK) == AW88461_PLL_LOCK_MASK ||
+				       (status & AW88461_FAULTS_MASK) ||
 				       !aw88461_active(amp),
 				       AW88461_POLL_US, AW88461_PLL_LOCK_TIMEOUT_US);
 	if (ret) {
@@ -289,23 +291,23 @@ static int aw88461_start(struct aw88461 *amp)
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
 	usleep_range(AW88461_TXEN_DELAY_US, AW88461_TXEN_DELAY_US + 200);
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
 				       AW88461_POLL_US, AW88461_READY_TIMEOUT_US);
 	if (ret) {
@@ -314,20 +316,20 @@ static int aw88461_start(struct aw88461 *amp)
 	}
 	if (!aw88461_active(amp))
 		return aw88461_stop(amp);
-	if (status & AW88461_FAULTS)
+	if (status & AW88461_FAULTS_MASK)
 		return aw88461_recover(amp, status);
 	if ((status & ready) != ready)
 		return aw88461_stop(amp);
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_I2SEN,
-				 AW88461_I2SEN);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_I2SEN_MASK,
+				 AW88461_I2SEN_MASK);
 	if (ret)
 		goto down;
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
@@ -435,11 +437,11 @@ static int aw88461_hw_params(struct snd_pcm_substream *substream,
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
@@ -636,7 +638,7 @@ static int aw88461_probe(struct i2c_client *client)
 	usleep_range(AW88461_RESET_DELAY_US, AW88461_RESET_DELAY_US + 200);
 	gpiod_set_value_cansleep(amp->reset, 0);
 	usleep_range(AW88461_RESET_SETTLE_US, AW88461_RESET_SETTLE_US + 500);
-	ret = regmap_read(amp->aw_dev.regmap, AW88461_ID, &id);
+	ret = regmap_read(amp->aw_dev.regmap, AW88461_ID_REG, &id);
 	if (ret)
 		return ret;
 	if (id != AW88461_CHIP_ID)
-- 
2.53.0


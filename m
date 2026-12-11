Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961560;
	b=QES5MzeoTJ/m2dqsr8x7REBcxFq1VVszn4ntfnztINjohQCGw1vvlmx/yD/bNye0jOfm
	 EZJFVGaXpqa5z/TsjBaQQZxfkpYZFFqdGZ04xvTobYlWJ2n5svCHplbWQdAX4gZf0NnSM
	 Tn+jegUOKqtQBnkNeIkL/u0uV7/enEC99tPCcHyqwzrf8qn4ioa+cDiUDhTTMobZUwaWQ
	 Zljj1TEDP19XXaNB4adaNpAEpyO+rWCAIZVrQLqZKn3k6nxpx1aPuF5bk1oNQ2crDiDuQ
	 eqK2x/WK2jDLb6bfB6/zSqWXBwiVP9FLptszodJ+mgzFnoRjInTU9FNYon3ntXiv4xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961560;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=DvsH1/3FrMAQT7gni2Db4PNXnUTqYouvBp5xK0Q51sw=;
	b=LqVfynhMhfBkHkw+zB3BsFYMHndvhfVvv3iVFjI4ieSXaeHPcu+UaQsGKJ6mSLwc4pYs
	 VQTDhjwGz+Blf8AbX4saBHAagU6mbMR3S3/54GDJp7opL6S8k8TyaOQh75iOpDL2iXjdB
	 HBBZd3M0Rp6MQ0VedwFFwjwULQzt4MkA9dRWPI1DgprwZEd59FwRsqcEmqAc1J9UUwDVV
	 jxDLbhCdIK+f9MVHWgBFo09ScifjUNRliFci/d4W7cgLyV/NKmCIBO3KimbihGvgnypPk
	 Uam/NfOM6Qhe5yGiGf8DALakvu0c6TZRzbX6NWh3hZ3UyaC15y/fIbGaAMo5yYcZ4aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=GtperW5j;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 246E2606A325;
	Fri, 11 Dec 2026 03:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 246E2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=GtperW5j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=DvsH1/3FrMAQT7gni2Db4PNXnUTqYouvBp
	5xK0Q51sw=; b=GtperW5jRxSgCT7Q5IryMrmLeiTCcCPZH+oyXQGKNm9fEInecO
	AmOZOhqp8AJnh8mTtkLf2uAi7oh3vmYrphGsYUfDgoEQmXY4m4fV8Y3wGqZwNN4Z
	mi33ArIzkAu6dtI/Sn4Be5QFyS3htUCbPVUrC49fSCMAgAHtfOXnMF/cg=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_jLsdBtrN51PAQ--.272S4;
	Fri, 11 Dec 2026 11:58:43 +0800 (CST)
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
Subject: [PATCH 02/10] ASoC: codecs: aw88461: fix the I2S enable bit and the I2SCTRL1 writes
Date: Fri, 11 Dec 2026 11:58:28 +0800
Message-ID: <20261211035836.2233433-3-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_jLsdBtrN51PAQ--.272S4
X-Coremail-Antispam: 1UD129KBjvJXoWxAw1UGF4kWr4DWr45Ar4fXwb_yoWrCF1xpF
	15tFykKFn8KFnxJr1aqF1Iqa4SyF1xtFZ2g3ZFga1jyw1qyr40gF4UG3yUAasxCFyDKF1U
	AayDCrWrCay3ZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPlb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I
	8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCF
	s4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x
	0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC2
	0s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI
	0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv2
	0xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZF
	pf9x07jcqXdUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBEsy

AW88461_I2SEN was defined as BIT(3), but bit 3 of I2SCTRL1 is the top bit
of I2SSR and 0b1000 is the 48 kHz code of that field, so the write only
happened to select the right sample rate and the I2S enable bit (bit 6 of
SYSCTRL, per the datasheet) was never set.  Name the rate code explicitly
and assert the enable bit in the start/stop sequences instead.

hw_params() and recover() also wrote GENMASK(9, 0) of I2SCTRL1, which
clobbers I2SMD and overwrites I2SSR.  Restrict those writes to the fields
the driver computes (I2SSR, I2SBCK, I2SFS) and add a macro per field
instead of using magic masks.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 sound/soc/codecs/aw88461.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 13144a6b2d6f..45e0e6f83655 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -33,9 +33,14 @@
 #define AW88461_AMPPD		BIT(1)
 #define AW88461_HMUTE		BIT(8)
 #define AW88461_TXEN		BIT(13)
-#define AW88461_I2SEN		BIT(3)
+#define AW88461_I2SEN		BIT(6)	/* SYSCTRL, not an I2SCTRL1 bit */
 #define AW88461_ULS_HMUTE	BIT(15)
 #define AW88461_VOLUME		GENMASK(9, 0)
+#define AW88461_I2SSR		GENMASK(3, 0)
+#define AW88461_I2SBCK		GENMASK(5, 4)
+#define AW88461_I2SFS		GENMASK(7, 6)
+#define AW88461_I2SCTRL1_MASK	(AW88461_I2SSR | AW88461_I2SBCK | AW88461_I2SFS)
+#define AW88461_I2SSR_48KHZ	8
 #define AW88461_NOISE_GATE	BIT(0)
 #define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
 #define AW88461_BOOST_READY	BIT(9)
@@ -132,6 +137,8 @@ static int aw88461_down(struct aw88461 *amp, int error)
 		dev_err(amp->aw_dev.dev, "failed to mute the amplifier\n");
 	if (regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0))
 		dev_err(amp->aw_dev.dev, "failed to disable the transmitter\n");
+	if (regmap_update_bits(map, AW88461_SYSCTRL, AW88461_I2SEN, 0))
+		dev_err(amp->aw_dev.dev, "failed to disable the I2S interface\n");
 	/* Write the register directly: aw88461_set_volume() is defined below. */
 	if (regmap_update_bits(map, AW88461_SYSCTRL2, AW88461_VOLUME, 1023))
 		dev_err(amp->aw_dev.dev, "failed to reset the volume\n");
@@ -159,7 +166,7 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 		return -EIO;
 	if (amp->i2sctrl1)
 		regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
-				   GENMASK(9, 0), amp->i2sctrl1);
+				   AW88461_I2SCTRL1_MASK, amp->i2sctrl1);
 	return aw88461_down(amp, -EIO);
 }
 
@@ -206,6 +213,9 @@ static int aw88461_stop(struct aw88461 *amp)
 		return aw88461_down(amp, ret);
 	usleep_range(10000, 10500);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
+	if (ret)
+		return aw88461_down(amp, ret);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_I2SEN, 0);
 	if (ret)
 		return aw88461_down(amp, ret);
 	usleep_range(1000, 1200);
@@ -277,6 +287,10 @@ static int aw88461_start(struct aw88461 *amp)
 		return aw88461_recover(amp, status);
 	if ((status & ready) != ready)
 		return aw88461_stop(amp);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_I2SEN,
+				 AW88461_I2SEN);
+	if (ret)
+		goto down;
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN,
 				 amp->profile_txen);
 	if (ret)
@@ -421,11 +435,12 @@ static int aw88461_hw_params(struct snd_pcm_substream *substream,
 		return -EINVAL;
 	}
 	frame = params_physical_width(params) == 16 ? 0 : 2;
-	val = FIELD_PREP(GENMASK(7, 6), width) |
-	      FIELD_PREP(GENMASK(5, 4), frame) | AW88461_I2SEN;
+	val = FIELD_PREP(AW88461_I2SFS, width) |
+	      FIELD_PREP(AW88461_I2SBCK, frame) |
+	      FIELD_PREP(AW88461_I2SSR, AW88461_I2SSR_48KHZ);
 	guard(mutex)(&amp->lock);
 	ret = regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
-				 GENMASK(9, 0), val);
+				 AW88461_I2SCTRL1_MASK, val);
 	if (ret)
 		return aw88461_down(amp, ret);
 	amp->i2sctrl1 = val;
-- 
2.53.0


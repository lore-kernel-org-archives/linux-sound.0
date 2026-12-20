Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735969;
	b=xGrweJ4lk5bm3Y1v7hS9Wo2JJS9d9tu7DO8cU/e6XSGUGPHaJO9Jgiw4UVGT/6su519k
	 RLO/Dn/GNNayepzixGdvfn0aWYyo3Ce1u9FQ2zAIGUN5tSvXQRSgfrJgLHQDbANEqW2Kw
	 l6YFmWHU4xpps2cu5MyXUFdbS7BNPzJtbSeHddJvU3r5ltUb2LxeoojbGTRA0lfnTUB68
	 RotUAEFZP78uL7WrKObO+nsr6babmajF2cu+xGV+MDcFj8eISiLwb7GMrCqRyNCQ8zWYv
	 WbRonz+Y+XIHUG++ciPSSGHVWsKMPLMo92Kgthc/f4QtS+tQjJlt3Ld/A96B6RTiYeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735969;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Uf5Lr2Zgwx46w4U9LQz5NDw5KwSm07DwOBUaT0DE8ZY=;
	b=eQNEeZLeOKk710rC9qkpxWTM0Y3b/YYZfQLORB69BVHplpt1xxUM22sjanwpjSrhcC9C
	 MwLhNzMT/eWG8U6lE/2t0pCvrM/lufW4mUkJxko+1je5YdlBNvLaIlgt/CXwOCgJs5Si7
	 SaFLvb1mzjEAK/PJjvKdTVDyVI1yWaZKjHA1Omh6JYwP+NQtbDSRfsbKj3AlW7bNE7oXg
	 Pn3bpI0gfHAjuVqCZzj31gwl9TjGkWmKkmdv+E4B1CKxr1ZmTlm6+wDqvtx7c6B2ITnGe
	 ctQSZyt+54VlyhPZS8QpTHqdl/zcLEp25W+N/f1csTFQ+EvbDfWvYhRb+h1Tw/NuEDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=wY8c6xQP;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCBA960A260C;
	Sun, 20 Dec 2026 03:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBA960A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=wY8c6xQP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=Uf5Lr2Zgwx46w4U9LQz5NDw5KwSm07DwOB
	UaT0DE8ZY=; b=wY8c6xQPFX2fFFPXjlYjex2NJmTYL0eHwVMvswS24Nfr+7h1f4
	yK2GnIXH1CqAEx6zUqo6kd5WoOW5dL1NiALSR0M9+SUpVXrMZ4L/SvZGSvBKrpdO
	t8bGZ4x9KEK3w0HYGv0nMYjvVVFUOLn7wXD0uw0BcvCJqB/2wcGDaEDWM=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S13;
	Sun, 20 Dec 2026 11:05:53 +0800 (CST)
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
Subject: [PATCH v2 11/11] ASoC: codecs: aw88461: name registers and masks consistently
Date: Sun, 20 Dec 2026 11:05:50 +0800
Message-ID: <20261220030550.1032198-12-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S13
X-Coremail-Antispam: 1UD129KBjvJXoW3CF1UGrW5KrWDXFWDJryDtrb_yoWktw1xpF
	15tFyDtrn0grs8Jr10qF1qq3WFvr18tFZrWF17Ka1jyw1qyr4SkF4rAayUJF9xGF1Dtr15
	Jan8GryrGay3Z3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2
	IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2
	xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW8JVW5JwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIx
	AIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVF
	xhVjvjDU0xZFpf9x07b5fOcUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAANsw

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
index e7776f361436..3beb96e344b7 100644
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
 
 enum aw88461_delay_us {
 	AW88461_100_US		= 100,
@@ -100,7 +101,7 @@ static int aw88461_apply_seq(struct aw88461 *amp)
 	unsigned int i, address, value;
 	int ret;
 
-	ret = regmap_write(map, AW88461_ID, AW88461_SOFT_RESET);
+	ret = regmap_write(map, AW88461_ID_REG, AW88461_SOFT_RESET_VALUE);
 	if (ret)
 		return ret;
 	usleep_range(AW88461_1000_US, AW88461_1000_US + 200);
@@ -110,17 +111,17 @@ static int aw88461_apply_seq(struct aw88461 *amp)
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
@@ -146,19 +147,19 @@ static int aw88461_down(struct aw88461 *amp, int error)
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
@@ -182,15 +183,15 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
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
 
@@ -219,25 +220,26 @@ static int aw88461_stop(struct aw88461 *amp)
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
 			   AW88461_MUTE_VOL, AW88461_500_US);
 	if (ret)
 		goto down;
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_HMUTE, AW88461_HMUTE);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG,
+				 AW88461_HMUTE_MASK, AW88461_HMUTE_MASK);
 	if (ret)
 		goto down;
 	usleep_range(AW88461_10000_US, AW88461_10000_US + 500);
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_TXEN_MASK, 0);
 	if (ret)
 		goto down;
 	usleep_range(AW88461_1000_US, AW88461_1000_US + 200);
-	ret = regmap_update_bits(map, AW88461_SYSCTRL,
-				 AW88461_AMPPD | AW88461_PWDN,
-				 AW88461_AMPPD | AW88461_PWDN);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG,
+				 AW88461_AMPPD_MASK | AW88461_PWDN_MASK,
+				 AW88461_AMPPD_MASK | AW88461_PWDN_MASK);
 	if (ret)
 		goto down;
 	return 0;
@@ -258,14 +260,14 @@ static int aw88461_start(struct aw88461 *amp)
 
 	if (amp->powered || !aw88461_active(amp))
 		return 0;
-	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_PWDN, 0);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL_REG, AW88461_PWDN_MASK, 0);
 	if (ret)
 		goto down;
 	amp->powered = true;
 	usleep_range(AW88461_2000_US, AW88461_2000_US + 200);
-	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
-				       (status & AW88461_PLL_LOCK) == AW88461_PLL_LOCK ||
-				       (status & AW88461_FAULTS) ||
+	ret = regmap_read_poll_timeout(map, AW88461_SYSST_REG, status,
+				       (status & AW88461_PLL_LOCK_MASK) == AW88461_PLL_LOCK_MASK ||
+				       (status & AW88461_FAULTS_MASK) ||
 				       !aw88461_active(amp),
 				       AW88461_2000_US, AW88461_100000_US);
 	if (ret) {
@@ -278,23 +280,23 @@ static int aw88461_start(struct aw88461 *amp)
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
 	usleep_range(AW88461_1000_US, AW88461_1000_US + 200);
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
 				       AW88461_2000_US, AW88461_20000_US);
 	if (ret) {
@@ -303,16 +305,16 @@ static int aw88461_start(struct aw88461 *amp)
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
@@ -420,11 +422,11 @@ static int aw88461_hw_params(struct snd_pcm_substream *substream,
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
@@ -621,7 +623,7 @@ static int aw88461_probe(struct i2c_client *client)
 	usleep_range(AW88461_1000_US, AW88461_1000_US + 200);
 	gpiod_set_value_cansleep(amp->reset, 0);
 	usleep_range(AW88461_2000_US, AW88461_2000_US + 500);
-	ret = regmap_read(amp->aw_dev.regmap, AW88461_ID, &id);
+	ret = regmap_read(amp->aw_dev.regmap, AW88461_ID_REG, &id);
 	if (ret)
 		return ret;
 	if (id != AW88461_CHIP_ID)
-- 
2.53.0


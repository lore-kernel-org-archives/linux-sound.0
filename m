Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942755;
	b=16jyfJynd9apETFCoAg8FXmMKlW0C77yEzoLleEffqcPTbl/ZUmhh0hOVtARbWIXRA4Z
	 zgiC0XquP4XiYOEyutUhLvTNvJcIaubG686t/VpcHfVpqJxcZlWLpsX6qeV5tZHbd+NuY
	 Sf5eVXLNwUomHavN3jntg7X+GNqNfWghEDd7Ou63GoJomNoc4dLQZB+aTebAM5E1qEVE4
	 zZeuzM5cP+eCP7mwaa6nqL8u/kLB2LwbTVaKWJ7dpw6/vUe2bBWfVDWyS+p3Gyqzb4mui
	 T16eqhdROQhCGgXojEEfsabnoGqwLBgJjEoPW7yxw9MgBGAQH3NInuIc9d+FdUaFnGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942755;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=h06wqrrLb6YP+IG2FLD6ljyxRhy07h424sG5heyi4nk=;
	b=nmi6svL9OpA9YagF/ADWkgBDtcCvnjoTh/rnWkzyvcEqpSR1L27lHdaNs/KsMlJL9983
	 fmXo7VkRZeW9cDttX/PI4CCKha3JJxW/AzYdIZK7oFGAcF658hUxpCS4HdZNMjSNG/Eid
	 hxHih5DBoPxH9r7sZUS0qBID38hTfFNQRBdABPVD+3isRh8K/mZIDocOGcFA+VQSB/1RR
	 soO09ZuEOlxcXbl+3h8TRSuZNTsZpF3djAg9V63rq1q8CwL7ZGXQDogC+rogtt2eLV7lx
	 2bW4JllTdB8YTwi9jZ28dolyfUhWo70G+/YTTcibKmIfiYGdbjlpJAT/GbcN8Mt5zfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TkSXyaEz;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F9A2606A33A;
	Tue, 22 Dec 2026 12:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9A2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TkSXyaEz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=h06wqrrLb6YP+IG2FLD6ljyxRhy07h424s
	G5heyi4nk=; b=TkSXyaEzE136pjQZ1U7tLXl2SdSL1nnhgu+1vvv3SEjIeyOfu6
	ADNH7SSuAWbZbaSFKTokV5GTU/XCnBFMsqB3icgQ9deeDrPru5AU3svOLpJy4UPR
	b2NJFF5nQlJrzW3fUYADJrjekQGDZcGa1IdD0q1rmGibJSeESovT75DpY=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S4;
	Tue, 22 Dec 2026 20:32:15 +0800 (CST)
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
Subject: [PATCH v3 02/11] ASoC: codecs: aw88461: fix the I2SCTRL1 field writes
Date: Tue, 22 Dec 2026 20:32:04 +0800
Message-ID: <20261222123213.1311302-3-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S4
X-Coremail-Antispam: 1UD129KBjvJXoWxuF15Aw4xXw15urW3Gw13twb_yoW5WFWDpF
	15KFyvgFs8KrsxCw1YgF1vqa4Syr1xGFZrKF1qqw4jv3Z8Aw48tFW8Cw17CF98CFn2gr15
	t398Ga4rCa43ZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIF
	yTuYvjxU2Ta0DUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQAnsW

hw_params() and recover() wrote GENMASK(9, 0) of I2SCTRL1, which clobbers
I2SMD and overwrites I2SSR, the field that carries the sample rate, with
whatever the driver computed for the other fields.

AW88461_I2SEN was worse: it pointed at BIT(3), which is the top bit of
I2SSR (0b1000 is the 48 kHz code), so a write of that bit selected a
sample rate and enabled nothing.  The module is enabled by the profile,
and the other Awinic drivers leave that bit alone, so drop the define.

Restrict the writes to the fields the driver computes and give each field
a name instead of a magic mask.

Fixes: e316e097ee60 ("ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver")
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 13144a6b2d6f..c1a8cf14157e 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -33,9 +33,13 @@
 #define AW88461_AMPPD		BIT(1)
 #define AW88461_HMUTE		BIT(8)
 #define AW88461_TXEN		BIT(13)
-#define AW88461_I2SEN		BIT(3)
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
@@ -159,7 +163,7 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 		return -EIO;
 	if (amp->i2sctrl1)
 		regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
-				   GENMASK(9, 0), amp->i2sctrl1);
+				   AW88461_I2SCTRL1_MASK, amp->i2sctrl1);
 	return aw88461_down(amp, -EIO);
 }
 
@@ -421,11 +425,12 @@ static int aw88461_hw_params(struct snd_pcm_substream *substream,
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


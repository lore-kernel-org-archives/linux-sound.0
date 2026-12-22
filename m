Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942758;
	b=rN1eL/lu8V6lVgNnkZCIR4w4qMkA90Obqsx1/ta6Au7MkKAYXl53v6kDojll1iRnAJTB
	 78e82NlhAwcx3ikbM45Tz1ba4oXMBEuoej/krBjk7zOnzprEH/WuuDVgCKzYIFF2F1y+t
	 1qvlIQvWMQmrkacLhfCYfvfKp4PdQl3Hyxyx4m0z3XTnXHQ8orhrr40Fi+ilgK7VHe5dF
	 gyLcaQYNfP2bZwfMRnx2iE3rKOAIW4fj/PPht6TrlDmxtyZUyoUBSIFoVqqrjDXUswcqU
	 AiyRiwpG0Gh6osrn6h+EUAApEFQH0tQXamMHDsCjfVHNXdbjx+CyLzhRu/H8laY8gXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942758;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=InY93M3aCiXgTi/0z892Hmo5TC9M+Rjn+QQPFWA/YFw=;
	b=U/6EQuYsn04PbJuZxj+pQ6ZwrdQTsUi8R//2SboD7sjZKs3GXpDS7Vt8cXUX3pctzefk
	 CRrMRaBTccl1KZKWGsmwgiI9XfWNIK3A/dVP/Xlu14RAhl6cehD/PmaszJdAK5NY7zSzU
	 vhRoE0ayVNdLDQ9ERw4OUvet3jyeSKQw5RvzPOfbew+yOFEzsNEri3UUx60Qqphtq9kGa
	 LXJ/3G1148aLZUbMIJe8XAeRk7WSxP7z8gLn1BMNu9zEKxwZ9WQMVFarDlPO+UHXqwp0l
	 vHe0S1Oi2cjVY+vqrmdBNn1HvqSjhXUkMFxHURq6Wu2rkB4IUP697oUKA8/p8jVaR7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=sclkrKf0;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE601606A33E;
	Tue, 22 Dec 2026 12:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE601606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=sclkrKf0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=InY93M3aCiXgTi/0z892Hmo5TC9M+Rjn+Q
	QPFWA/YFw=; b=sclkrKf0JRHx9u3JhWEvWjKtYDu99azr/mWQkg/sXS5oFc5omW
	7gCSZho7jSvJ+BFwEkeTOyKRJmsm9OwK2707EvcN1XD1Lzbc6Qbr6VR9AG6tyMky
	6CKd179v/hRNzvHM1vvdISVu3pV0HFWTfyd/AxKhSbWQYW4+Zb4L1HPkc=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S12;
	Tue, 22 Dec 2026 20:32:23 +0800 (CST)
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
Subject: [PATCH v3 10/11] ASoC: codecs: aw88461: keep the stop error paths uniform
Date: Tue, 22 Dec 2026 20:32:12 +0800
Message-ID: <20261222123213.1311302-11-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S12
X-Coremail-Antispam: 1UD129KBjvJXoWxXF4DArW5GrW3Xr45Kr4xXrb_yoW5Cr43pF
	15JF98trZIgrs8Jr1YqF1UX3ZY9rWxtFs7uFZrKw1vkwnYyrW2vF43Jr4UXay3GFWkKr1U
	CFs8GrWrGay5ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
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
	Ja73UjIFyTuYvjxUc89NUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQAvse

aw88461_stop() mixed returns with the goto used by the rest of the power
sequences and ended with a ternary that only saved two lines.  Use the same
'down' label everywhere and give the fade arguments names that say what
they are.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index f044415e6890..e31f99d71a50 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -217,20 +217,21 @@ static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
 				  min(attenuation, (unsigned int)AW88461_MUTE_VOL));
 }
 
-static int aw88461_fade(struct aw88461 *amp, int from, int to,
+static int aw88461_fade(struct aw88461 *amp, int start, int target,
 			unsigned int delay_us)
 {
-	int step = from < to ? AW88461_FADE_STEP : -AW88461_FADE_STEP;
+	int increment = start < target ? AW88461_FADE_STEP : -AW88461_FADE_STEP;
 	int ret;
 
-	while (from != to) {
-		ret = aw88461_set_volume(amp, from);
+	while (start != target) {
+		ret = aw88461_set_volume(amp, start);
 		if (ret)
 			return ret;
 		usleep_range(delay_us, delay_us + AW88461_FADE_SLACK_US);
-		from = step > 0 ? min(from + step, to) : max(from + step, to);
+		start = increment > 0 ? min(start + increment, target)
+				      : max(start + increment, target);
 	}
-	return aw88461_set_volume(amp, to);
+	return aw88461_set_volume(amp, target);
 }
 
 static int aw88461_stop(struct aw88461 *amp)
@@ -244,25 +245,29 @@ static int aw88461_stop(struct aw88461 *amp)
 	ret = regmap_update_bits(map, AW88461_SYSCTRL,
 				 AW88461_ULS_HMUTE, AW88461_ULS_HMUTE);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	ret = aw88461_fade(amp, AW88461_MUTE_VOL - amp->volume,
 			   AW88461_MUTE_VOL, AW88461_FADE_OUT_STEP_US);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_HMUTE, AW88461_HMUTE);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	usleep_range(AW88461_MUTE_DELAY_US,
 		     AW88461_MUTE_DELAY_US + AW88461_MUTE_DELAY_SLACK_US);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	usleep_range(AW88461_TXEN_DELAY_US,
 		     AW88461_TXEN_DELAY_US + AW88461_DELAY_SLACK_US);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL,
 				 AW88461_AMPPD | AW88461_PWDN,
 				 AW88461_AMPPD | AW88461_PWDN);
-	return ret ? aw88461_down(amp, ret) : 0;
+	if (ret)
+		goto down;
+	return 0;
+down:
+	return aw88461_down(amp, ret);
 }
 
 static bool aw88461_active(struct aw88461 *amp)
-- 
2.53.0


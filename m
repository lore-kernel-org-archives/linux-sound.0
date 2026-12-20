Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735966;
	b=wnHUP3IiascgoAoTwkc1DNBJ/PsP9mqkzokRTyB3IoXV5gK/LShjvCiweLtQHbVrR3fX
	 dom+w3G7H9XfL8tPIyxR331hCUfrmENgzZgH6u8T6ohUIbyMuTQyeSI0mceJWZ8fO+EiA
	 7ny31D+cR7F58D9/D9d8IMa3iV8LXtiiF0KScWi0qk/kyi+iKUzKhnoTxyeAwKOBPH0mu
	 lCRAEFmiD53jJPKqySeGfE02EI4vRiwHb+OpJq3Ud1x5c7VtFYLhuR1LXlgcnJ1H/WL61
	 q3HQA9n+VPT1A4+rFP7sRxVrSeisnNZGldktTu29ZzRK2rHs0rEe7QukEHu+5Kk4fcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735966;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=fY1euB7xUv3Upw/5KmpRmwNUQkKoj/aZe57txm26v6c=;
	b=fMB6uNpyoedP+YYdriiMKOtVG78eAMq22Ty7omPUT3jwqDxQVTVSGq1OZ2y+9XDX4bLZ
	 aRFif1hAat2+pmubFB+fNzkrzTc3+tBPn0+46+GfibHdCvAhCYK/A6be2OX+/dCocJGww
	 U8XT3LU+yNjn26eQndcQyOEefC8XNaECZd8hp+lJEM5kUsmUiAPTR7DWEev+rp5EMssxH
	 K8Lm/6OohiZ3fCIESdbRSxvpX0TLrkd2Z2anT3W5uVf2YQXGcNdM8JkBNgxE4waGZLd7i
	 WDejL/ORm5GPDKC5Qt9AHbxnC0aoFluHOBtI1AW+mUd4f6lOutghi5eCs8v9x9VoNlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="IWa08/nf";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1BC5606A31A;
	Sun, 20 Dec 2026 03:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1BC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=IWa08/nf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=fY1euB7xUv3Upw/5KmpRmwNUQkKoj/aZe5
	7txm26v6c=; b=IWa08/nfffxT86zc24EY8UC0MNBLBHKZJ1EDn8GjQ7pZXbgbAG
	AAC5hXv0srCat/DqneN/87eNpvtJ10N75cMBzApv/KtCZ7B9zOvb7VdDCLcdtO+K
	lzYHcXgwrV/2pUB3Cf8mOfC8ByzmI8lD4WsJSRgs6/ZwPC9+tllWfw/LM=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S12;
	Sun, 20 Dec 2026 11:05:52 +0800 (CST)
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
Subject: [PATCH v2 10/11] ASoC: codecs: aw88461: keep the stop error paths uniform
Date: Sun, 20 Dec 2026 11:05:49 +0800
Message-ID: <20261220030550.1032198-11-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S12
X-Coremail-Antispam: 1UD129KBjvJXoWxXF4DArW5GrW3Xr45Kr4xXrb_yoW5Ary5pF
	15JF98JrZFgrs8Jr15tF1jq3ZYv3yxtFs7uFZrKw1vyw1vyrWavF47JF4UXFW3GFWkKr1U
	CFs8GrWrGay5ZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm2b7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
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
	xhVjvjDU0xZFpf9x07j5cTPUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAAMsx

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
index 30356a0165f5..e7776f361436 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -194,20 +194,21 @@ static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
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
 		usleep_range(delay_us, delay_us + 10);
-		from = step > 0 ? min(from + step, to) : max(from + step, to);
+		start = increment > 0 ? min(start + increment, target)
+				      : max(start + increment, target);
 	}
-	return aw88461_set_volume(amp, to);
+	return aw88461_set_volume(amp, target);
 }
 
 static int aw88461_stop(struct aw88461 *amp)
@@ -221,23 +222,27 @@ static int aw88461_stop(struct aw88461 *amp)
 	ret = regmap_update_bits(map, AW88461_SYSCTRL,
 				 AW88461_ULS_HMUTE, AW88461_ULS_HMUTE);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	ret = aw88461_fade(amp, AW88461_MUTE_VOL - amp->volume,
 			   AW88461_MUTE_VOL, AW88461_500_US);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_HMUTE, AW88461_HMUTE);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	usleep_range(AW88461_10000_US, AW88461_10000_US + 500);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	usleep_range(AW88461_1000_US, AW88461_1000_US + 200);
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


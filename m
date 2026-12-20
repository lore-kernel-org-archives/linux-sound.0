Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735966;
	b=hueUZzuyFhrH2VImZY7RU1pEPPhstydCrDhu94QndbSowr67KyKnckPsg0OuA6YaJBww
	 ssisunyoZ2OBQrPKpQwSH4kp6N4MtKzDhm4E0u5JDMwiZHequoHyw0uEr9T3zm0tZNAOh
	 OskBiiuuBu/MUV7y350it4ao61Vg4DNXuh+L16/7nPJRpej0/0ADrHnHHmC1OTGoGs7a7
	 F4jBGwYCiRQTaXSZYsaXZqXi0Dgvs0CKINSXddMj9i7Mm73KaQRL7XtVthvdA4WwiPxpP
	 9qRqQBQwxlKz0JZ1hxf3Ef2zZi5e19pT3oYMt5JZF/MAUOxGEn2WwDu4K4GSa2IcVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735966;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=fulKDV4uv4ibCSXGhdquX5r6R5fAz+vP1hGQrJT/Csg=;
	b=ZmbqxewjwwIPaJG503bgmWPtDss2GKr2XRPEsHEHg3zg9Hem8vdPg8OyjV4G3R/JmrbA
	 zwSp+szr0RnkeYEa7NVP3GR2yzj893LFbjxHwe6/5zpXMMGjlVnbEbEZAMh8M8RaRDhNM
	 +NTF7yr8cT7S9IQcEpAVRh3s7i7SXR5GueVUtlYBYQ8iINQ6jMto8dnMyovHAOKHS/cvS
	 h4k80bf2awk8Ry5Gcr2hWPrq6BlFRKdv0CG7JorX1vvsvBeTzTNqhPWIKbnR8khqkC0xQ
	 rC+56mF6UuBEySmZiqFTYPz4OIyyo1G57HexPJBSFTBmQI2mYxfR6IUBvyBiwzWds9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KqjUi97K;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E901A606A336;
	Sun, 20 Dec 2026 03:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E901A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KqjUi97K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=fulKDV4uv4ibCSXGhdquX5r6R5fAz+vP1h
	GQrJT/Csg=; b=KqjUi97K4Q10WcQ3MP9td7Fk00TPJeWbYkA7DC1Tk1VoS1Zm+C
	6RojJQpqALuop30eqRzFl2oYaFueIZ1zaIrLqW2OBQHDxHlMaYzb4jRWn+r+AgL3
	VErsOUKTxnJ5ftSqBZEpccc3HVKkw6hXhzRcMIq2H4Gv2deiOmIBg6sXU=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S10;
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
Subject: [PATCH v2 08/11] ASoC: codecs: aw88461: simplify the profile loader
Date: Sun, 20 Dec 2026 11:05:47 +0800
Message-ID: <20261220030550.1032198-9-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S10
X-Coremail-Antispam: 1UD129KBjvJXoWxCF4kKFyDXw45GFW5Xr1DZFb_yoWrCry8pF
	n3Ja98trWjgr15Crs5Xa1UA3ZYvFyftay5uryDAw1Syw1avr1I9Fy8Ary0gFW3CFykCFnx
	XFWjqFZ5CFsxur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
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
	Ja73UjIFyTuYvjxUc89NUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAAKs3

Use a scoped firmware reference so the release path and the release label
disappear, allocate the image with devm_kzalloc_flex(), and keep the
register section as a pointer into that copy instead of duplicating it.

The register-address whitelist had no source other than one ACF image, and
regmap already rejects writes past max_register, so drop it.  The section
still must encode unused registers as 0xff with a zero value; a non-zero
sentinel is no longer dropped silently but fails the register write.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 69 +++++++++++---------------------------
 1 file changed, 19 insertions(+), 50 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 4d07bbb15cbf..8046dec1f470 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -108,7 +108,7 @@ static int aw88461_apply_seq(struct aw88461 *amp)
 		address = get_unaligned_le16(amp->seq + i);
 		value = get_unaligned_le16(amp->seq + i + 2);
 		/* PID 2308 has no software VCALB register; ff is its sentinel. */
-		if (address == 0xff)
+		if (address == 0xff && !value)
 			continue;
 		if (address == AW88461_SYSINTM)
 			value = 0xffff;
@@ -351,12 +351,11 @@ static int aw88461_music_profile(struct aw_device *aw_dev, u32 hdr_version)
 static int aw88461_load_profile(struct aw88461 *amp)
 {
 	struct aw_device *aw_dev = &amp->aw_dev;
-	const struct firmware *fw;
+	const struct firmware *fw __free(firmware) = NULL;
 	struct aw_container *cfg;
 	struct aw_cfg_hdr *hdr;
-	struct aw_sec_data_desc *regs = NULL;
+	struct aw_sec_data_desc *regs;
 	const char *name;
-	unsigned int i, address, value;
 	int idx, ret;
 
 	ret = device_property_read_string(aw_dev->dev, "firmware-name", &name);
@@ -365,62 +364,32 @@ static int aw88461_load_profile(struct aw88461 *amp)
 	ret = request_firmware(&fw, name, aw_dev->dev);
 	if (ret)
 		return ret;
-	if (fw->size < sizeof(struct aw_cfg_hdr)) {
-		ret = -EINVAL;
-		goto release;
-	}
-	if (fw->size > INT_MAX) {
-		ret = -EFBIG;
-		goto release;
-	}
-	cfg = devm_kzalloc(aw_dev->dev, struct_size(cfg, data, fw->size), GFP_KERNEL);
-	if (!cfg) {
-		ret = -ENOMEM;
-		goto release;
-	}
+	if (fw->size < sizeof(struct aw_cfg_hdr))
+		return -EINVAL;
+	if (fw->size > INT_MAX)
+		return -EFBIG;
+	cfg = devm_kzalloc_flex(aw_dev->dev, *cfg, data, fw->size);
+	if (!cfg)
+		return -ENOMEM;
 	cfg->len = fw->size;
 	memcpy(cfg->data, fw->data, fw->size);
 	ret = aw88395_dev_load_acf_check(aw_dev, cfg);
 	if (ret)
-		goto release;
+		return ret;
 	ret = aw88395_dev_cfg_load(aw_dev, cfg);
 	if (ret)
-		goto release;
+		return ret;
 	hdr = (struct aw_cfg_hdr *)cfg->data;
 	idx = aw88461_music_profile(aw_dev, hdr->hdr_version);
-	if (idx < 0) {
-		ret = idx;
-		goto release;
-	}
+	if (idx < 0)
+		return idx;
 	regs = &aw_dev->prof_info.prof_desc[idx].sec_desc[AW88395_DATA_TYPE_REG];
-	if (!regs->len || regs->len % 4) {
-		ret = -EINVAL;
-		goto release;
-	}
-	/* Validate the entire section before writing any of its registers. */
-	for (i = 0; i < regs->len; i += 4) {
-		address = get_unaligned_le16(regs->data + i);
-		value = get_unaligned_le16(regs->data + i + 2);
-		if (address == 0xff && !value)
-			continue;
-		if (!((address >= 3 && address <= 0x1f) ||
-		      (address >= 0x30 && address <= 0x38) ||
-		      (address >= 0x3a && address <= 0x3f) ||
-		      (address >= 0x50 && address <= 0x6d))) {
-			ret = -EINVAL;
-			goto release;
-		}
-	}
-	amp->seq = devm_kmemdup(aw_dev->dev, regs->data, regs->len, GFP_KERNEL);
-	if (!amp->seq) {
-		ret = -ENOMEM;
-		goto release;
-	}
+	if (!regs->len || regs->len % 4)
+		return -EINVAL;
+	/* The section lives in the devres-managed copy of the image. */
+	amp->seq = regs->data;
 	amp->seq_len = regs->len;
-	ret = aw88461_apply_seq(amp);
-release:
-	release_firmware(fw);
-	return ret;
+	return aw88461_apply_seq(amp);
 }
 
 static int aw88461_hw_params(struct snd_pcm_substream *substream,
-- 
2.53.0


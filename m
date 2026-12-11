Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961566;
	b=5NuzbTqIDVNxeHBVMbba8828UvMeAf5YOpZOHXCzZoa1ZpK2xQuaVcAu/HcFkgpwRW9u
	 G7k1kjy6ROx0a0QiqIAMYhSmUEDBkPPIx6ftYNFGpXtMvCEs1VXENjb7OazK9w/67W/O/
	 xd47yQG4SLrpot0ILrw0dVoS9IESoA5zjlPoPVmkSl7klh6Lhj8+hRmEQyxg4qIQkRvRN
	 3MgOBKUXX/Dtj6sEnBHAI7iQ+2b5Z16JIxzIUkYuD1QkcsXJROt0gE1g8mvEIlxT/SNWW
	 cPjmfU2Ad+vj90fsiUZ39fMv/UxdHOLT6y6wKYzev4w0Cy4TB6J2XwU70QGf/7pSbzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961566;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=kGYALv7o5ZM2sDuBPAaxVJX5YJJOCLUC2xvzj5jLzwU=;
	b=OxmMDab7hdiX1c9U4dlAnMZSiwwgnCawt+7aYwwEh+wnKGCPkGTa8lAQo2BeSJSigvEs
	 a6XWpXrL/gA3sLG8r4F2Evvgqmnn/cz34zlyyY/kdNmnDoE4qErQSspRRY7nLXHjl4jve
	 +IHoYqEGhFdRqBix8s/+FMxvvj7WMEveXPM7z2FVmBhWNWS7p+ubbHulTR+E6BL1+/FeR
	 3oJkZy92wP289i9I2OZ5waMU+raLurIXcJz7KYzCrN3ByuxCStbQXhI3xu92GIsktNM6c
	 yQVXOgMyuz9bTHpw0gf4k2IgFv3wSi4HuOfM32nXJcRL8u9wmtSJZHfUwsRjmBLCDsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="nY/tAGbl";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 668FA606A68A;
	Fri, 11 Dec 2026 03:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 668FA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=nY/tAGbl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=kGYALv7o5ZM2sDuBPAaxVJX5YJJOCLUC2x
	vzj5jLzwU=; b=nY/tAGbl4NfITH1/Kr0xVgPEYUoDrUVqWTFAIKPV4+v6F6J+gf
	xrvyIx/fRmkoskwy5CK314JaL9L4RK6GKaV4IQI8M4WOnmb4B6gqHaXUhzgm+OpA
	ReUh/pNTj58qVqC6tVu1T34mzxVnz+wuDv4JHWrkv6eGUQe1jIHQvzTW8=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_jLsdBtrN51PAQ--.272S9;
	Fri, 11 Dec 2026 11:58:54 +0800 (CST)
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
Subject: [PATCH 07/10] ASoC: codecs: aw88461: simplify the profile loader
Date: Fri, 11 Dec 2026 11:58:33 +0800
Message-ID: <20261211035836.2233433-8-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_jLsdBtrN51PAQ--.272S9
X-Coremail-Antispam: 1UD129KBjvJXoWxCF4kKFyDXw45GFW5Xr1DZFb_yoWrCr4DpF
	n3Ga98trWjgr15CrsYqa1UA3Z0vrySyay5uryDAw1Syw1avr1I9Fy8Ar10gFW3CFykCFnx
	XFWjqFZ5CFsxuF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm0b7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVj
	vjDU0xZFpf9x07j5cTPUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBJs-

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

 sound/soc/codecs/aw88461.c | 69 +++++++++++---------------------------
 1 file changed, 19 insertions(+), 50 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 153ed9ba6041..b3c6a36c81ac 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -114,7 +114,7 @@ static int aw88461_apply_seq(struct aw88461 *amp)
 		address = get_unaligned_le16(amp->seq + i);
 		value = get_unaligned_le16(amp->seq + i + 2);
 		/* PID 2308 has no software VCALB register; ff is its sentinel. */
-		if (address == 0xff)
+		if (address == 0xff && !value)
 			continue;
 		if (address == AW88461_SYSINTM)
 			value = 0xffff;
@@ -366,12 +366,11 @@ static int aw88461_music_profile(struct aw_device *aw_dev, u32 hdr_version)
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
@@ -380,62 +379,32 @@ static int aw88461_load_profile(struct aw88461 *amp)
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


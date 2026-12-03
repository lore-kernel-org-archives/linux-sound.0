Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302059;
	b=blol/OvFKFEMsPqHNVK8N+l2Bf8HpptB/MuYNelv+BIS3dM0Q8x1UVrSoHrl8b99UfS6
	 zo9bSR4nJMkiDzwJnbVP/VHNpOecwWM5i3D0/3L1ikKbGzQYZIVLmyjgotdK4rsYd6vAE
	 gJZuAgK87ApZYeL/R/U7rNVqep8TZ0BtpTuSYcLa0Ow7X9b0gQ8m0mPiqyGZiN2ixW4W0
	 sCMBETwN4JUT7z2wGTujmZq5j7cO5wbE8CaVNvqjJvt8JxuJePKdgfdt4AkAinqvnm43T
	 CBG8REubKsFqN0JqDxkeLragki3AnP6B8vUeAOkLOqN9KL6/zcvQSAVAfff6KASGS8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
	b=SgD/fFE/ecHXbE70lQv7KOpUYGrmNlFX3guKn7RanNx2nWlp6qxYRZOzBo+n5uPueql6
	 NKlqU6JIAGEwbyCvlGey+T3FbDfNYBBoxJHJBER41Vk3+YZs+g7bF606pDCa6Pf35A8Yt
	 TLGc9HiBV2b0CfEP95DKmukpP9q+kscXqsRKF4zlMjr8ecIqHO0sJ+pr9jgZgL0orE9/J
	 lFc0/z6g6Sk+McW9MeDKLseb4iFE6GOe6jeLzXtfenakeaI/h0ZJPzB8vebiDtxEe9R0/
	 26eml0q/RLi8gSSn0sq69/0kjwUPY0TKSjjiP3Qf3FtX3jtx7OtWp+lD6XMeZdzk7yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/mzklZO";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F74606A68C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F74606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/mzklZO
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so10822385e9.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302058; x=1796906858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
        b=X/mzklZOhlgdup1/jA5WbzoLhxN65BiSNnIGNwiPL6tktmokKGlUgKRBvCIv2vPdZg
         LNl+H1raD0YOafFQhWRiBvsDp+yYf6+jwLlX1zcaUPs5POUbyc3kd146v+wVJt61QGom
         TfKAo8ntMbP7Bz5FlUhwgmgBmIspyyM1zskoLK5BIx2fTio6QYLgiZbO3K08HDi5NBFp
         bh3Ko/L5c9h37o0mFYG+EzHVcpUVHo0oifSfkd67KJxLBB+KM0nsgCAvNtIgrUIwKPq9
         EDZENkpsYvEH5WJRQARt8oG4zVpYgNh8RydismoZAHLQzKxGWxt3SJt4qAoi1pzERnEU
         M85Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302058; x=1796906858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
        b=RDnWLx7x2LdKeKfWB7jgSqhP1MiWDECBMH4xXM11vAzfr5H6pIfHo0QxPF5BIEHpgG
         kiPQqPp4tfa7WM69YM3E7ZunwxHpUWVwRjrughaX1NJ+71k7aZRADKtt/OI8Yatj8Tq2
         EJioUi/jmkSMzqASiwRlPpSb01uBxa579x1sWZUMCYLKpeyCP0bqHcuz2XZfifhAuyid
         kcGzazf61y23viYHCZ4fia3qeibfqd+NnFW0984N0n6tq51wDpEs8qkTB6f1Jha0HOU5
         nv6Szpy1Yhn9tnoqLTrO+1bz7ASFzbpVSJHRuE+FstbQBWucRJ18opce75Eiv4zEppio
         G+nw==
X-Forwarded-Encrypted: i=1; AL+hErFQf9h5PnnumVgskvGdcxqfdGzKq2jJqKG1ZPu3YPuxIW3t8FBspwK5k1t0zGX4B4EDq7qLrOxAawLbFw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8k0YwP6SEh+Q6AfzDpvccp7xVs7HicRvMO0srw9Ko5hUWgOKqV
	QnfZC9jgKI/awj4hIIL5xcbXKYHIXuH9ozG/JoIhNNbXHjyIUqo7LIOR
X-Gm-Gg: AZFdTZdzQni3O7ubCCgCEAkjKWspwWAM8LZKFg7+zsG6bRH2ctXg8hFcz2iO1Nlbr2g
	ja/URO4L/A9gogGq1mVPFl5uM8hjOhdXlGiMTGk/r5pUHKf+bce5AA53mcLdsBfJmnJrEVJTznh
	ops8yO/XaetiXliwX2Vl72B53MDh0HG61Q1cmKoWQvws3iesuKM8OtVxjNfZSJ89sQNOoU0Mgrs
	jPYehBb16SvR1coVO3Sv/zdjeI0hVjcmVL5hMPzOjoivYOdZFGPkQtTHOr2b70M3rkieBM389b9
	YXTpUfmpJjwhM1AST9Cm+Ajv4Rp3BoSVeLjD+QQi4YCMzeK7hIs/rBQPXM3s5NIuDztbYrKpLnT
	E0K2VvmR+sW5J+AS5UJhkzBjznbysAjEuraYzrBe9gVnXh+zTDqJrosTCeVrpIDRXXKjbhJjC2p
	ZH+fc6mehXaiBrC6xuF5e3eBzGqTHzXhQHXB6lyZi04oGn48m1Nf4SJuCXZ0FxX2oCeGbHD+hBj
	e5OI97scSk3tDky73IJmNq5sOvIunPt3k7q8bPbs7DVg/rPU0mlP5mTRTPu9HqT79cs8rOAgTBI
	Lapx1hOnpBl7R06jvGW4OzufH2Mjk4pNVUQ=
X-Received: by 2002:a05:600c:4102:b0:4bb:b850:15ba with SMTP id 5b1f17b1804b1-4bbe19f2a26mr27520265e9.11.1796302057631;
        Thu, 03 Dec 2026 04:47:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:37 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 2/7] ASoC: nau8810: move nau8810_set_sysclk()
Date: Thu,  3 Dec 2026 13:47:28 +0100
Message-ID: <20261203124733.2101884-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The next change calls nau8810_set_pll() from nau8810_set_sysclk(). Move
nau8810_set_sysclk() below nau8810_set_pll() to avoid a forward
declaration.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index e18439c2b0e1..3ebef741f07a 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -512,20 +512,6 @@ static const struct snd_soc_dapm_route nau8810_dapm_routes[] = {
 	{"DAC", NULL, "Digital Loopback"},
 };
 
-static int nau8810_set_sysclk(struct snd_soc_dai *dai,
-				 int clk_id, unsigned int freq, int dir)
-{
-	struct snd_soc_component *component = dai->component;
-	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
-
-	nau8810->clk_id = clk_id;
-	nau8810->sysclk = freq;
-	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
-		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
-
-	return 0;
-}
-
 static int nau8810_calc_pll(unsigned int pll_in,
 	unsigned int fs, struct nau8810_pll *pll_param)
 {
@@ -605,6 +591,20 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	return 0;
 }
 
+static int nau8810_set_sysclk(struct snd_soc_dai *dai,
+				 int clk_id, unsigned int freq, int dir)
+{
+	struct snd_soc_component *component = dai->component;
+	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
+
+	nau8810->clk_id = clk_id;
+	nau8810->sysclk = freq;
+	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
+		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
+
+	return 0;
+}
+
 static int nau8810_set_dai_fmt(struct snd_soc_dai *codec_dai,
 		unsigned int fmt)
 {
-- 
2.56.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105025;
	b=mFBvp2DX+cZZDMA7WvmPZGXITd5RkECH4S74ncBWq5s777QELc7MOoRYDG3BXHiC4wdH
	 6hMvovME+0Au9/c1saVf622Xf9R62HTUsqaZZ+ygkrLUKm2YFWdTgb1MCsHoQj3VX+6YL
	 qu6+dTyRQXpT3aW6N5P8lZyQIpHHnU/XUj+jF3g+iwaDYHBKpIAC8H4yuX+6fgX9zWG6V
	 vEjd/ruagHFT3Pp06dp0Opc1CNLJMDXSSFk1U71iPRBNrsOUks5rQA5eeO9dZPdcCR7Gj
	 iacSKCU9nquRq/7R3/J0BmKx/eyBmSuc5QEoVURkZ/RRMpePPGQzTseygrX27ZV+pBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105025;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=jhvmxnQ8xl27SZ6iU1ou0hZhyIqHyRC8LqJSpL7KiX4=;
	b=taIe7fIBaaFt7m3R+1Bp9/iOGzI8Jdop6/hdIqXUOK+BRdv2oZMFhcVbHrR0gzBaJmbM
	 zTmCZtiiVUrAeSpgRCCefQkOHL6OL0R160iDappTjFYJyfINucAfvLeKZigEmoK56XQiG
	 RB6rcDVS26OyAhayl6DUhz3n3OjVMY8qsO9mpMAbLSn0+9D9uoST6RyMb0IGRVkAIRRQt
	 +ViwIg42a2ZKRb4Cnr+cyGuLajiTd//W+OEYW5Tpzr9BC1bZ/hEKr6PD97EsIdGMzenJB
	 LwtCqyuZsybzgMKBL8hkwi3j0F3lfh3sUQD4jjoju/GZ570avt7IX1AKfUSPcjZ7I1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=fuCoaHpK;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B330C606A320;
	Tue,  1 Dec 2026 06:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B330C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=fuCoaHpK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=jhvmxnQ8xl27SZ6iU1ou0hZhyIqHyRC8Lq
	JSpL7KiX4=; b=fuCoaHpKQmyVPRgeSNMVZXrc8XVCCvCt1Uqxe5QGxqnrbdPOAS
	BLpAP6Q+UKst+Fierqt8up9wYf8OV8MGcXhed1Tvvi/rYcDR3xVsTJuQj1FaqNqp
	btyiXCc9uh1Ar3N0qRsxiIRPEYvNg4bD5wQ3wJSTWUdSdu9twjixhFxoA=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn0yceYw5rl2gVAQ--.485S3;
	Tue, 01 Dec 2026 14:03:16 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wangweidong.a@awinic.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
Date: Tue,  1 Dec 2026 14:03:09 +0800
Message-ID: <20261201060310.2982169-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgBn0yceYw5rl2gVAQ--.485S3
X-Coremail-Antispam: 1UD129KBjvJXoW7CF4kAF1xCryrCF1UCrWruFg_yoW8XrWxpF
	s8Ga1xJFW0qr4xA393ta48Ca1xZFykGFy5CFy3C3W0qF95JasYvr1DKw1DZr47XFn7Ja4f
	GFWvgr95JF4rtF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPlb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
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
	pf9x07j7yCJUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwANsS

 variant

The AW88461 belongs to the same Awinic amplifier family as the AW88395 but
is always wired to a reset GPIO and always needs an ACF firmware image, so
those two properties are made mandatory for this compatible only.  The part
has no phase-sync input, so awinic,sync-flag is rejected for it.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 .../devicetree/bindings/sound/awinic,aw88395.yaml     | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
index b9abb10942ba..20a74e9d1b76 100644
--- a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
+++ b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
@@ -23,6 +23,7 @@ properties:
       - awinic,aw88261
       - awinic,aw88395
       - awinic,aw88399
+      - awinic,aw88461
 
   reg:
     maxItems: 1
@@ -60,6 +61,16 @@ required:
 
 allOf:
   - $ref: dai-common.yaml#
+  - if:
+      properties:
+        compatible:
+          const: awinic,aw88461
+    then:
+      required:
+        - reset-gpios
+        - firmware-name
+      properties:
+        awinic,sync-flag: false
   - if:
       properties:
         compatible:
-- 
2.53.0


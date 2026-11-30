Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082484;
	b=aodh4V/EwHL0pYbxyAgTmqetucEUAVOV3b51XxNQE2okbthSeFCbyHrJrKBzbAN8rTEM
	 17TztuG06VfyOGWBHjOXw38vbHKkVvhsnNrx1wR7838xwsN2tT+IH1KcDrt9U8YYKEmjo
	 WiKXoc8loyCw+FnZDAJF+vexDDCsu63FKkixJsL3yJ/5cJm5vf3c1+z1qbT3ooOK0uDP0
	 d1z2UeMvoO2FudhI6zrDC2ZLuLYECy8ka2GKG6lDOWwfLDn/1G/h3aCs9esmUbpvLbFKp
	 CrH5vcnq5UVNisYQd1fejwInjH5I0JUUblpJ+wOWl6AR/2eGqWzE5ArVLLopLjd055g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082484;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=5LzH5NsOGnSuAScwscvIkqgLyl3Xmq5b6xjHl4YnMH0=;
	b=pkewiK0ooO8AwtVDRF3TMYTs1k42sXGSx8cHM33/pCg3/jnqNmLQH2kPNTFD6Nn3c80E
	 jtotw1rO/RX6pTaE3yi7giLLJIq2V1vq8HnynXyAXrJfK1Br4OOXa7aAcy+k8nMWuyJay
	 JFfWrjoBAYaDsUDs/2tfTTtxHGGfRiVN92N/GfUERgWn3CPXnhBd9l4RNmayDLqdWK7D0
	 VG6D9AUU0JuyW0ls0zeqZTJ1gG1lDGKh0DuxoPPw34aBYsdtJcvlw7ovl0+swfPlZhaGH
	 /xylj5xp5Rq+jtYbXghxRpZ5BcixnNj81K4IGr02D8ZJyZKMnOtXjy5XWpmHuTea3Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=e7swjc4G;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B48F606A69F;
	Mon, 30 Nov 2026 23:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B48F606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=e7swjc4G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=5LzH5NsOGnSuAScwscvIkqgLyl3Xmq5b6x
	jHl4YnMH0=; b=e7swjc4GOAKxRAfj4Bn+9AILJWqDoCANYO/T2V9/FzOAooL8Om
	tOQnyeAF8wRG7VElqtfjrvw5F9Hc8n/xB7iubsxa5HGPhxQpmutdjUVAq8C5kJhc
	W43/LAEQmTz5gvDx8M34+po8einkfMOsO3gNlByATiK3FEOuuipXOeuas=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgD3azAhCw5r_qkTAQ--.3395S3;
	Tue, 01 Dec 2026 07:47:49 +0800 (CST)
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
Subject: [PATCH v2 1/2] ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
Date: Tue,  1 Dec 2026 07:47:44 +0800
Message-ID: <20261130234745.1063224-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130234745.1063224-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261130234745.1063224-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgD3azAhCw5r_qkTAQ--.3395S3
X-Coremail-Antispam: 1UD129KBjvJXoW7CF4kAF1xCryrCF1UCrWruFg_yoW8Xr4UpF
	s8Ga1xtFW0qF4xA39aqa48Ca1xZFykGFy5CFy7u3W0qr95JasYvr1DKw1UZr4UuFn7Xa4f
	GFWvgr95JF4rtF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIF
	yTuYvjxUx5EfUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sNCfk+7AATsH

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
index b9abb10..20a74e9 100644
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


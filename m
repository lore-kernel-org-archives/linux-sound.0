Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942756;
	b=b+j+71lds4ZBQIqtnmZNU56xIELID7dJwZoVvjPcEFSzJsQ9bSn+FWMqSd3skEIlyQxQ
	 w135+UfmDjeSwMAenrQv98YTZghV0FHb9J2NYs6x8yCQ+mZACt+t2X5vFlSkha3uao09v
	 ILIxhOO8KfV0TzvQcjk72go1RKn2w4u626ElupdE3Tl0UEpG67PYb40jp5Az0CYSPYRko
	 Iuy0agKs6GymveLvAPeU8PjMtZy0ToGaHXkjTJsWd5K92gQ4k/IcVc49Cb5oBUZGFWbEO
	 E1fICA/zSC59DbHKJwWOeTjuTL+E5S9xr8faSE7vuqeOvrSrrElTyVBNdEhJK8frSyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942756;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Ja0scx9n4LTczX/W9eoXqaNYpCqQaaWdr/xROsq0gD0=;
	b=oPBoL6eqZO6KBNnFvdCVwJyWIlOezm9ebFJuHIjMKBujjf2BguVgj0m6jHxsyygCneKH
	 AmKzHW1zrGZYnznCyDYjr/H3S4rGBdUI3h+NyM83VjmzpXmVw9IZlhobfO1mCn/P6k5XX
	 XOWkwhwmH7dYYaDG9a2c7RUeBCHx6fSezmWhofsi8xcZtTo/5GmVWbeRnV57Wf6M6RUHm
	 VPlybNZLWQH3IoAVF/hakJWcHRPSNh8LISyFxM8NXeNY6uz9DetzJPl5z+mW6OpA0YPlM
	 m6/wtftaNBcisyEemS33z5iDENz31QvsD1gKetF7kufou7gDgt2J0wQW8WoykElwdQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="KC7z/1VB";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FA95606A33B;
	Tue, 22 Dec 2026 12:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA95606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KC7z/1VB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=Ja0scx9n4LTczX/W9eoXqaNYpCqQaaWdr/
	xROsq0gD0=; b=KC7z/1VBEtMG5bvr1vPIve5J7Owo5shXpzENuh3Xz+cKMeI2Jd
	Wj+Kspd6gTSq5epwEp0c+34dG78MAsVVqlqs07g5WS+CtE072mLe6b6jTBFgCWe+
	yRygtH+kYqcnE5ructq1VLmusRe/qkcpNffAb9tqEY6r+wQiUkuSeQYIU=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S3;
	Tue, 22 Dec 2026 20:32:14 +0800 (CST)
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
Subject: [PATCH v3 01/11] ASoC: dt-bindings: awinic,aw88395: drop unneeded AW88461 constraints
Date: Tue, 22 Dec 2026 20:32:03 +0800
Message-ID: <20261222123213.1311302-2-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S3
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww4fWr1kGr47tr48tw4Dtwb_yoW8WrW8pr
	s5CFn3GFWktr43A39Fqa48Aw4xZFykAFy5ZF17Z3W0kFZYqasYvwn8Kw15Xr15CryxJa4f
	JFWkKrWrJFsYyw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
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
	yTuYvjxUx5EfUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQAmsX

The RSTN pin may be tied high on a board and the driver falls back to a
default firmware name, so neither reset-gpios nor firmware-name is
mandatory for the AW88461.  The AW88461 has no phase-sync input, so keep
rejecting awinic,sync-flag for it.

The part does have a DVDD pin, so do not forbid dvdd-supply for it.

Fixes: 2f1e8c7f7cd3 ("ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant")
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 .../devicetree/bindings/sound/awinic,aw88395.yaml   | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
index 20a74e9d1b76..9c5869b945f7 100644
--- a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
+++ b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
@@ -66,9 +66,6 @@ allOf:
         compatible:
           const: awinic,aw88461
     then:
-      required:
-        - reset-gpios
-        - firmware-name
       properties:
         awinic,sync-flag: false
   - if:
@@ -90,7 +87,15 @@ allOf:
     then:
       required:
         - dvdd-supply
-    else:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - awinic,aw88261
+                - awinic,aw88461
+    then:
       properties:
         dvdd-supply: false
 
-- 
2.53.0


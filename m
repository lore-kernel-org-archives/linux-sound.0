Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961553;
	b=rorjYt3ZQHSDBKamuXHBfbzDxyKVEnpN2brLhfIsQv/q5GC6NYHvWj16ku33+gM0tdkn
	 +pJkZEHUPX1L41ik98lYqo58XGnOM5IpoHS+2n2ad/Nr4k1TOs86CJe/ySJhreyj+Ex6E
	 rbudrCIcTwB2hXx6TjCOuxLhX2oOqm238EOOO176y+62L8bZIrbjd5r6uYE9ZgOAFFmQi
	 omtPg9pmAFsy5+wxxycxIBn3FVD3ab3rW4HB9ZftHdYqFdfuWLLi2obS+sz8SjjdxtJu2
	 pNdQCjABQdW1JFkh/AGz64k/62nH80mUouI69/XGr+KwSCRlM/GJadS288/w8xCegPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961553;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=jSAj7Q/aISk44mZ9P9IBIl9iD5po3SMGhl1eBKwykD4=;
	b=0OUJ5Cu/pyLW2F0004iKV4Uw2zUzTZ+Snq8R8nXdc98FgW88EEHtdqMoPCxqFD71Gqji
	 7w8tuGgWYlQMlXbAgvy5CvOP4Wnt/XnlMBzXhjRcAVa92KZqJ7k54dNhNXcqLIHZ7pjS/
	 AisGjvVh3pJ1l8B2KOcuiofq3qGtQ8SqJ6tW6LDLTbiC3UP5Yue+0PFpf+z8yalob7gTG
	 /hYep4w548G59DIDj904QiBRbhUW13TxNcQfPF2449UDEGYuIoEjXfTWe138D55fk2kDk
	 zBiE/afmSHWEOzrgi+Yg2EXP6ON9PKI2q4t5fHZVlnJvGdNNut89fyJVGipCtBSNM+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=g3ouimVw;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32118606A32E;
	Fri, 11 Dec 2026 03:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32118606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=g3ouimVw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=jSAj7Q/aISk44mZ9P9IBIl9iD5po3SMGhl
	1eBKwykD4=; b=g3ouimVw0IbE7HWyBkFS46hUz9AdIbH4551jfUeUq0X8lbMhm8
	yfZiHY33KB9ng2lcOQfPAVP5a5qs76XcIr/AGgebcBJ+EmsFlRSl5F2my/SNKcXz
	paleMgsLCPN+INu96w+ua8E44dXKvGkFlSqHN3iQLBwj/czUixnllnWwo=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_jLsdBtrN51PAQ--.272S3;
	Fri, 11 Dec 2026 11:58:37 +0800 (CST)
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
Subject: [PATCH 01/10] ASoC: dt-bindings: awinic,aw88395: drop unneeded AW88461 constraints
Date: Fri, 11 Dec 2026 11:58:27 +0800
Message-ID: <20261211035836.2233433-2-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_jLsdBtrN51PAQ--.272S3
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr1xWFyxKFW8Ww18KryDKFg_yoW8Ar1fpF
	s5Gan3KFWktr4fA39Fqa40y3W8uFWkAFy5Gr17C3W0gF9Yqa4kZ345Kwn8Zry5CryxJa4f
	GFWvgF95JF4FyF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPlb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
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
	pf9x07j5BMNUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBDs1

The RSTN pin may be tied high on a board and the driver falls back to a
default firmware name, so neither reset-gpios nor firmware-name is
mandatory for the AW88461.  awinic,sync-flag is a driver capability, not
a property of the hardware, so the binding must not reject it.

The part does have a DVDD pin, so do not forbid dvdd-supply for it.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 .../bindings/sound/awinic,aw88395.yaml        | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
index 20a74e9d1b76..a8484a835b67 100644
--- a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
+++ b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
@@ -61,16 +61,6 @@ required:
 
 allOf:
   - $ref: dai-common.yaml#
-  - if:
-      properties:
-        compatible:
-          const: awinic,aw88461
-    then:
-      required:
-        - reset-gpios
-        - firmware-name
-      properties:
-        awinic,sync-flag: false
   - if:
       properties:
         compatible:
@@ -90,7 +80,16 @@ allOf:
     then:
       required:
         - dvdd-supply
-    else:
+  # The AW88461 has a DVDD pin as well, so do not forbid the supply for it.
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735969;
	b=uN2fg85EH5aRieqb6M7npjeySwpss0E6rVOIy5DCd8eU87Xz4T4XzQxsPuiIDedvKsLu
	 dUDYHMtA3lZ8ZonLFKjMySpzwWh7iTWJ+JEQo/80w8rwxqWY/pkEaDmyIj1Nc+NYArP5d
	 8Gh744EVoVsG8Csr9ZZVjJq7zh67unU6Ha1NS7pABuOA+x4LYcLNblGQP6fot4RsM7Snv
	 SUr9FN4IvvSphGnsWdR/kAUhuXuKX3cl1RyYPNBTLy4h1v9rtq7Zt5MWsuHxkhP4koStn
	 jTRVtVsmwD3v24gXQle3jTON3ep6pGcCAcr/sD2NcY/e88c7h38uPUi8uWqdpWTSETQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735969;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=MqfRGBoto6/Mn9ZzUUlL2J/EKfLbyhZkqrSs2Mi1VxM=;
	b=Hir56K2T4Vk+Pt4ekW3fPtwX5brRAmTdaWIFU/994sTGkoW6tlRq6EQbTiUORm5kg0JA
	 d3uC4odS5LtOaaJcCWGbC82i84OwKDk21E+6LBpVIdeyVnrajjVoPjY6L3GqtcsNdrVL9
	 Sh6O8oPTaIFftkfu1hIOAlWCxwj+x74fhnpK2fbfHL7K3d8sJVUwRlgI0WMRXMv3lt/S+
	 5p6daJE5f+5y+XKQTGS9D0RKwcdw51oQLjU3pQA16TKpHJRvi7SSsecjy9G6F5x5M1WGn
	 9bajhf66Ph35uCx3mmPxaIYS5NCr4ffR0omuuuwvQN+vwYtvrz6L5WCauozEmdEN0dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="wmx/JVZV";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCAF2606A6A7;
	Sun, 20 Dec 2026 03:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCAF2606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=wmx/JVZV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=MqfRGBoto6/Mn9ZzUUlL2J/EKfLbyhZkqr
	Ss2Mi1VxM=; b=wmx/JVZVynS3y3pvhSCIoHJykTbs+wDthxiiqprZmna1fJCLSt
	DA8ApdCE6+8gjA56e92IJpLVl8aMl0f+4jBPveu2B5DsrjggXKqZNR5LB4g4E/eV
	XnQo57bObdQOdEBtOoilb1sOTgdFuTv+Etb4o0ALVgDbQRrX3f3L/ZX34=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S3;
	Sun, 20 Dec 2026 11:05:50 +0800 (CST)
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
Subject: [PATCH v2 01/11] ASoC: dt-bindings: awinic,aw88395: drop unneeded AW88461 constraints
Date: Sun, 20 Dec 2026 11:05:40 +0800
Message-ID: <20261220030550.1032198-2-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S3
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr1xZr1UCw4fCFWfuw17Wrg_yoW8AryxpF
	s5GFZ3GF4ktr43A39Fqa40y3W8ZFykAFy5Cr17C3W0qFWrXa40vryUKw15Zr15CryxJa4f
	JFWvgryrJF4FyF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv
	6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzV
	Aqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S
	6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7Mx
	kF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4U
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU0bzVUUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAADs+

The RSTN pin may be tied high on a board and the driver falls back to a
default firmware name, so neither reset-gpios nor firmware-name is
mandatory for the AW88461.  awinic,sync-flag is a driver capability, not
a property of the hardware, so the binding must not reject it.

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
 .../bindings/sound/awinic,aw88395.yaml        | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
index 20a74e9d1b76..944a65eaeebf 100644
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
@@ -90,7 +80,15 @@ allOf:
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


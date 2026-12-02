Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171522;
	b=BqNpsnsQ3nnMdHWwRO5HDFM55wpDd2zuMhPtz63qfc7qZ/7ZbqX+eFCJIUQHz2WMAzCl
	 YgdYy9Bg1xvTLeDKy+t4RAJMLk2b6Y+IfGya0dlI33TfshkSEJX3/iJMRPu049RzBV6tJ
	 rD+E5HV8fku3dFdbn835078gE5zO9R7kIQXgmU2aM35gDBBp/XmunYwD4tycNyEAwqhS1
	 /rYmZwJ0hLA7nhowKb//ODaNe1QDJCd5WhHyYkWf/1dvO3BB9SCFqjKXuEPcrUYu1K1ge
	 n3awN44DfWsoyF+QwNCERcMoTSjdEkc7CJDadbeddHXSxbEwYcbAjwwQnWZZ5tlhTfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171522;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AGFdsZgE09ReSA/+R9JKsT9bAbSax2vv33jjEU+K0Cg=;
	b=g2AlD7etOa084/SBWlKVYRnZUpwauLjmscCrDbIRKpONm7Dwdqxf62NnhoQGVgNqCfDo
	 d3u2Phf4Kuew74ijven1Gj8r9nnGZ0hElDqGArTm79uXf4S9wOIiY9BSnqb/nHpqghKdr
	 3Ao8MQTi+zCLcUVX8eQizW0vVK8lRkh4tEZv2CmTVZp1t3DJjkUuUOBP65pFEOlHlmDMp
	 2MfZWoqjPIefe6LIMnBs9SvFgKdhinsXijXbH/e/B4Wa28UejSlskZ27amX8b6Bzt3lBC
	 Yi69l1SjrdzpBqVF/Hftc+RzJ7n34CO0osyg4kKjI+f+AdAsGRS6dFxYIMtE+3ZuwYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="JvP/8zTn";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C11A606A31A;
	Wed,  2 Dec 2026 00:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C11A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JvP/8zTn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=AGFdsZgE09
	ReSA/+R9JKsT9bAbSax2vv33jjEU+K0Cg=; b=JvP/8zTnMm4ehwOE88JFVuHAL7
	XoRrD8Bg3l3uQYGC4fUAaHSdHG21Ghmy3BDKQZdIi+EbeSF5XU7bzUn133aeMdsk
	IsA3MuC5R3GWmB/uc471SxOrFAK9jbYSu7lVC1yaMkvY7Im+ratvYEi3y3K9m2w1
	sYznMQFLrfKoQfFbo=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn0yf6Zg9rXXwZAQ--.1995S2;
	Wed, 02 Dec 2026 08:31:54 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: srini@kernel.org,
	broonie@kernel.org,
	lgirdwood@gmail.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: sound: qcom,sm8250: document widgets
Date: Wed,  2 Dec 2026 08:31:54 +0800
Message-ID: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgBn0yf6Zg9rXXwZAQ--.1995S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tw1fuFWDWw1DJw4rKryDKFg_yoW8Aw1fpa
	93CrnrKF9rtr1fu3yIqr1xC3yfZFn7Aa15tF98X34UtFn0q3WSqr1akw15WF15ArykGas8
	WFW3WrZ5tr13CF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvCb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kI
	c2xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbV
	WUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF
	67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42
	IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF
	0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2Kf
	nxnUUI43ZEXa7IU8fpnPUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAACsh

The Qualcomm sound card common parser (sound/soc/qcom/common.c:198)
reads the "widgets" property via snd_soc_of_parse_audio_simple_widgets(),
and qcom,apq8016-sbc-sndcard.yaml already documents the same property
with the same wording.  The qcom,sm8250 binding (which also covers
sc7280/sm8450/sm8650/sm8750 sndcards) never gained it, so sound cards
that declare widgets fail dtbs_check with "'widgets' does not match any
of the regexes: '.*-dai-link$', '^pinctrl-[0-9]+$'".

Document the property with the non-unique string array type, mirroring
the qcom,apq8016-sbc-sndcard.yaml declaration.  No DT or driver change.
The patch has no dependency on any other change, so it is sent alone.

Found while auditing a qcom,sm8750-sndcard board.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates recorded in the send report; the design decisions and
any errors are the author's.

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index 1536fcd96..1745a8844 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -73,6 +73,10 @@ properties:
     $ref: /schemas/types.yaml#/definitions/string
     description: User visible long sound card name
 
+  widgets:
+    description: User specified audio sound widgets.
+    $ref: /schemas/types.yaml#/definitions/non-unique-string-array
+
 patternProperties:
   ".*-dai-link$":
     description:
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126651;
	b=lOIAAem98fk0iEm+YHUHDDefrycTNxiphAZfB/pIep4w5iMBn3QqMp+gWfuhqj5hZVlb
	 Vc6lNsNnwkCa/QMqggP5v6CWlE3h5NfxLHYWPJZT8v5m3N0qlUn1iWbYdkvDxcvuOlDd9
	 hwd5ntDDZQ+msSg5ZzuA954by/nJOKp7yHYTx6khpgbHOZoubmppo8OKb7CbxsdIbCEE+
	 jj/oJafrqO21LdSWDhox4R0R+LcCW2EYeI/VUdhonCHrE9uFD0sWX69SHxUsgJctW5DJx
	 7ApJGIYOcB+DQ6KwiMahKSjnLXel/OcsyLns0ut1xEwzq96r3PpH5hpIFnHiOj9P34g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126651;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rxqrUK+c8In5kxXxyORGL5SRq3cVNRJsiwAHUmN26vo=;
	b=dfhSqR8FQNr0VTtAD1xOFrpxJAQJyxS8F82r125Hg2lXQ9tDqCGF7OjMI57lUWzKDs5w
	 SNQBFRLrJRF2nP5hW2PAO3LdGy4wdbA6ALPmsZOrXNtNGnErTk4QXDtimj62SPOHc6UuX
	 vAlDeFFJPud/Dr5ByURIxupbjPgnIUj3qZu7DNAB0lDGixaxQCPZ3iW6DMKzWu4XZUPxz
	 g6vos9TQZP9V/+gwA7c24ORYPpUpWHNLRRzGxAiimR0grspyAYbeBN0soxFRezrnxar+d
	 Jluz2W2jD8U6y4ARuAYBIuYJ99124KxTi2ZAkrWcvk/l2hW3G0gBJLJyh91xt0xXasw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=DK3OL6HL;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 428C1606A680;
	Tue,  1 Dec 2026 12:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428C1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=DK3OL6HL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=rxqrUK+c8I
	n5kxXxyORGL5SRq3cVNRJsiwAHUmN26vo=; b=DK3OL6HL6iDeouMB9gdWxaRwwE
	b3o68nbFgyFNLLmev5JI+0R+BBH8h9Y+FzGm1MFmA9vf0QSZsJJtev2B2aRlAcX9
	oqNFn/pELhMRRf1HhWkGjw5RqWnx32c9SLbJ1sA7RBvhLwjpNBeNdL0Grgd6sxdJ
	/6JB27EZ8HTxdLprU=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgD3eD20tw5rSxcXAQ--.2752S2;
	Tue, 01 Dec 2026 20:04:04 +0800 (CST)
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
Subject: [PATCH 3/3] dt-bindings: sound: qcom,sm8250: document widgets
Date: Tue,  1 Dec 2026 20:04:04 +0800
Message-ID: <20261201120404.2467804-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgD3eD20tw5rSxcXAQ--.2752S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tw1fuFWDWw1DJw4rKryDKFg_yoW8ArW8pF
	ZxCrnrKFyDtr1fu392qry8C3yfZFn7Aa15tF98X34UKFn0q3WSvr1akw15WF15ArykGas8
	WFW3WrZYqr13CF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvKb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Gr0_Cr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY
	04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r
	1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CE
	b7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0x
	vE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAI
	cVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxh
	VjvjDU0xZFpf9x07joT5dUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwA+sh

The Qualcomm sound card common parser (sound/soc/qcom/common.c:198)
reads the "widgets" property via snd_soc_of_parse_audio_simple_widgets(),
and qcom,apq8016-sbc-sndcard.yaml already documents the same property
with the same wording.  The qcom,sm8250 binding (which also covers
sc7280/sm8450/sm8650/sm8750 sndcards) never gained it, so sound cards
that declare widgets fail dtbs_check with "'widgets' does not match any
of the regexes: '.*-dai-link$', '^pinctrl-[0-9]+$'".

Document the property with the non-unique string array type, mirroring
the qcom,apq8016-sbc-sndcard.yaml declaration.  No DT or driver change.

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


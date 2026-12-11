Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961561;
	b=rh2loHDCGa0MgXiDI+jEbhzH/JsLhbFQTis3/ZGfNaqC/zpPxMuXD+l19oMahCvrfPMJ
	 EmYcfBS8cgMBp8hmFsA+uGpe6M51ueyDgd/gLoBS7cxeRothPYD3h40j54242kNk1pMek
	 4BGkyA0/LokPjiKKgqOs1f7eAZUMh8DmickdbBn1eDHCXQ4p45CXiRCuioA0CqdJrrZyB
	 94YGt50PTztC47A7RQiJd3c0SLOILLfMuRCfmkd9taGyPhnVJwCAhwpJhFlo10VZ1d6I+
	 vFWrI4UCOVF4tzN/udWbtMr0l/hnKVJUsKiGQloVQIuduMU1k25xJtB6Jf2EjoMgTBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961561;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=gljYsCn1gXhfpbwGKzW72U32c6IS9Bd9X0+oaPoB7kU=;
	b=YLT/vOs0pqZl6LY5Be8irV/zno3iYrUDMSeZ8nmZffk2xMUM8XoT8JqfHBDg95NVMAlf
	 xDxIFkd7cGqV5bjt2Bk+75xJ2liWvByTTivyCEr93IIOnooByRmubYlWhBb4D8VfytBfl
	 5xMMZk9p81Brp/BkZidWlCiojR5ndIyOnAh1R8LjDdhgzANpYsMbr1jHoopI+Jnd0AkGp
	 1iT7L3wXqshfRY7Wa0H2iMEnA43EQZBl9hdveHlqvbhbKvlHqij4iWpjY+ID0Gsc6P2Bb
	 P0GgCelis37w5nbuAsI53hXRElnyCA89Z8u5Y4fHt1pX/P5GR/79s/54ohZ5+9N1kbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Tkdudto3;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24663606A31D;
	Fri, 11 Dec 2026 03:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24663606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Tkdudto3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=gljYsCn1gXhfpbwGKzW72U32c6IS9Bd9X0
	+oaPoB7kU=; b=Tkdudto3h/lE7BFlQKeSdcMSTIMZERDEEbJichnuVTEjLOE7Mn
	m5icIt8FrbDJESvOzY4//PUUrsrLVYoFRqtmeskTnAlwE0mEltPolUlr6W66yLwl
	fubXnzGwEVEOr+f5OZvy4vd9x0gFK+xTqNCux2v//J55QqBU1Xs2j14FA=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_jLsdBtrN51PAQ--.272S6;
	Fri, 11 Dec 2026 11:58:48 +0800 (CST)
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
Subject: [PATCH 04/10] ASoC: codecs: aw88461: drop the FW_LOADER select
Date: Fri, 11 Dec 2026 11:58:30 +0800
Message-ID: <20261211035836.2233433-5-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_jLsdBtrN51PAQ--.272S6
X-Coremail-Antispam: 1UD129KBjvdXoW7Wr18XF4ktFykXry3tFy5Jwb_yoWfKwb_C3
	yvgayrZa48ur97GFWDXr4Ivr47Xa18uFy5Ar9Iyw17X343AFZaq34Dtr1ruFyxXwn7Xa4r
	ZFZ5uryYkry8tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbyAYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4
	CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvj
	eVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxw
	CY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8
	JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1V
	AFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
	A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU
	0xZFpf9x07j84SrUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBGsw

request_firmware() has stubs when the firmware loader is disabled and no
other Awinic codec selects FW_LOADER, so the select is not needed.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 sound/soc/codecs/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index 6ec05c0cd62f..e867de83f8e1 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -673,7 +673,6 @@ config SND_SOC_AW88461
 	depends on I2C
 	select REGMAP_I2C
 	select GPIOLIB
-	select FW_LOADER
 	select SND_SOC_AW88395_LIB
 	help
 	  Enable playback through the Awinic AW88461 amplifier, using the
-- 
2.53.0


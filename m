Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735966;
	b=JrSbQqNXEDw1qMYFiBD7r2DSyj30gxp4xDiia/8ykaclY5meevKLPHzszf40rjgK/wbJ
	 aGMSLnN0NTcCUV+y1pdD6WE0n3nqsqzMYhG69yJwqLWjRjAIfhDIaUXbsIeqDShWqk/Bi
	 ldmqXatzxfMvY66F/jrC07PexhsMQJ0n/GMcxYUNoeA7eibVxwneRuVMEdznXp5l3cfdn
	 fVMZJawzTScwG3ywxygO0S9mCTqz7GznTEb4fEiJ1f7G1RQHlXufAMePhA6mR0EOlBgHZ
	 G4aTIaECJaOc7gNFAVHL1efPJp7iNFXuYxDZ8OONLyhfKoWpAkHCajUq7Z2LvB2OYig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735966;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XUyfI+7qve/sv4YGwOw27DrXPnZ6ez2PncbYd7CETUM=;
	b=p65Izlkc4UFyayVPrdEe1300CtV4i9faBPzhFheRNvDgte4U5ae0n6W/KXvBPcTLTX8x
	 uUhNLuKhVQBT328CCIug/0uzVTEIWH223Q1QRrmxH0MG/3nBLd2uXxaHsi1nouxn5ZK70
	 i6AFxpWOYTFDsy/KlipLDXqfHSBhjteOkDafub/koGnc1i875BjiKh/cZmowEqWD2jwIe
	 NJ5+quLITh0tso3N57MgN/GnbGY/NSWbhv0G0oiTLtzqF170LDE0em8VNXtrPBZmAt5Yp
	 b1NIfIqPsntToWpXKrg8izFAn4H/ICBNcElf6EXNZ+24Rw6qlCjppNSgmSVZBKGx2/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=sLVEjKmy;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8F26606A335;
	Sun, 20 Dec 2026 03:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F26606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=sLVEjKmy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=XUyfI+7qve/sv4YGwOw27DrXPnZ6ez2Pnc
	bYd7CETUM=; b=sLVEjKmyuUL2C//ZBfh8/Z/mqck0BRsfXE1cvdMUib5PbV7+NZ
	P4mMt0YPJNMfzcz2P3k7wXIe13dmILYpQ3oEcvczYONQeqAeqe4y/HouyLzM9j1M
	qXb9ZWTn0U3n3W3RtDssbxuhoTeHnEzGaP80VHwTbBhkju8pNjRoCnzxA=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S7;
	Sun, 20 Dec 2026 11:05:51 +0800 (CST)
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
Subject: [PATCH v2 05/11] ASoC: codecs: aw88461: enable the DVDD supply
Date: Sun, 20 Dec 2026 11:05:44 +0800
Message-ID: <20261220030550.1032198-6-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S7
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr4xKFW8Ar43Wry7Aw4fKrg_yoW8AF15pr
	s8CFs8Ka98Gry8A39Iy3W8A3Za9ay7XF1DZa4Ygw12v3WDtF92qanakw4YyFZ7ZrWv9Fn8
	KrW2gFZ5ZrW5ur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm0b7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E
	87Iv6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04
	v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVj
	vjDU0xZFpf9x07j84SrUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAAHs6

The part has a DVDD pin.  Turn the supply on in probe() so that a board
which describes the regulator gets it enabled, using the same call as
aw88261: the non-optional form hands out a dummy regulator when the DT
does not describe the rail, so boards written before this property
existed keep probing.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 381cf5d9b5cc..15ee684d1d1a 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -12,6 +12,7 @@
 #include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
 #include <linux/workqueue.h>
@@ -613,6 +614,9 @@ static int aw88461_probe(struct i2c_client *client)
 	amp->aw_dev.regmap = devm_regmap_init_i2c(client, &aw88461_regmap_config);
 	if (IS_ERR(amp->aw_dev.regmap))
 		return PTR_ERR(amp->aw_dev.regmap);
+	ret = devm_regulator_get_enable(&client->dev, "dvdd");
+	if (ret)
+		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD supply\n");
 	/* RSTN can be tied high on a board, so the line is optional. */
 	amp->reset = devm_gpiod_get_optional(&client->dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(amp->reset))
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050783;
	b=D1LIEKJAtdUA6C8Bng1HmdpUrtwP1YgPMVhwthZDqHkBUga08a+v0lNDQvQZ95okfkrO
	 YekROt7DtRNDba9PInNCSm5NTtXBfck3fW+ETsnYCkko0Z9YGm25gZZu2xL82KD05Qjp1
	 suBH5orONHGtkaAP6rG6V24NCXF6sDeETuLZ8cM/auPAJ3HtwRFF11OhgRs17olF/19GI
	 uaC1tRgMsbUVJYHf/0n1CLer0BVlbsRthYSp6kTI1mj+ABJvrFeb4K30T/gCSwFGZhAYB
	 7b/aBF0NcOX8ZvjvvvCLVeRJRNueNIJwgx5BzHg8c+aDe/7Km0s586yLTTLFwT6i4aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050783;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=CZZ2d7GFBzOyWUlMx4Eo3mG2PcljbkfkoFbBygG4QIw=;
	b=aL5rNBZ+O2oNH1rPkyuDkWBQ0I6jwekg5nmIrZ6xwaPIniVMfZP6n/it6wa+/CVLMgZE
	 bb6COM1z6qogorQ2SbNbaNuSlW2Mz6NlFmwKxtcJjqEArC7tX4CR7tWxtqajzk95GkKLU
	 ib+qo2lJ7RqNGIMchlRgN3mxx1oYajJTIViZPItLNyXfR14bbZjHibSbQAQNFQNOIpRnX
	 6WTZ+bPNmaaQOssdlIDuPvw5IdMszDA6uaSf2g3IsEiRodxnigQTvv20vWJYA5nZ1yW6E
	 XJBKqrpxK5J37DZQsle5HBgy48ZGgaHV1Ow2bVJ7IkiGkmGT1Kp8inWmveJgotaxeRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RXXdo0jL;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D610606A31A;
	Sat, 12 Dec 2026 04:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D610606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RXXdo0jL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:Date:Subject:MIME-Version:Content-Type:
	Message-Id:To; bh=CZZ2d7GFBzOyWUlMx4Eo3mG2PcljbkfkoFbBygG4QIw=;
	b=RXXdo0jLMYpDdrl7MeY03wcQsWM5TWR5bfZPGLZUVadFgYveyB+8Lh0iiSTSNp
	nMIXcHa8/WeeupPQELGfTlYdq0XTsvkKz8RrmDJXx8NLiW3Eb/jZ13PAISBpGRLs
	CX6FXLWejXhwXHKg30Dy3Sd0h2jNcfiPpT89d3Uvvd6Do=
Received: from arm-ubuntu2604-20260523.apptest.webapptest.oraclevcn.com (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD31iNk0RxrihjIOA--.58237S2;
	Sat, 12 Dec 2026 12:45:28 +0800 (CST)
From: Yan Junzhe <yan_kernel@163.com>
Date: Sat, 12 Dec 2026 12:44:59 +0800
Subject: [PATCH] ASoC: codecs: wcd-common: skip the IRQ status read without
 a regmap
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm1Ca/DvKsYFzHS0hjDYEZmEc
 HdGXX6L9xZIYioJLtUCJh9NGocC2lXgHu1wF1RfDFzzgZgYZ+fP+1NGy6j2whD7Ps7TiMTcNp6
 PFOoOSj2aBM2/8/X2d5q6p7j3dwfrugEYTLTOewAAAA==
X-Change-ID: 20261212-wcd938x-rx-irq-followup-122a5d271f0b
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, 
 Jizhou Tong <fqwqf@fqwqf.xyz>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-CM-TRANSID:_____wD31iNk0RxrihjIOA--.58237S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrykAFy5uFy7Jr4UJF1UWrg_yoW8uF17p3
	98GF90vayxKrWY9rsI9F10qFWSkr93uF15Aw1DKw13CF1qgr1fur1UK3W2gFZ8WrWrKFnr
	uF1Yv3ykuw4UJr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jM6wtUUUUU=
X-CM-SenderInfo: 51dqsyphuqvzi6rwjhhfrp/xtbC4Ahwkmsc0WhjNgAA3R

Only the TX instance of the WCD937x, WCD938x, WCD939x and PM4125
SoundWire codecs creates a regmap.  The RX instance shares the same
slave ops, so an interrupt on RX reaches the first regmap_read() with a
NULL map.

The nested handler already services and clears the codec interrupt.
Dispatch it once and return when the slave has no regmap; slaves with a
regmap keep the bounded retry loop.

Fixes: 59aebbbb0b47 ("ASoC: codecs: wcd-common: move status_update callback to common")
Signed-off-by: Yan Junzhe <yan_kernel@163.com>
---
This applies on top of eedf01508d86 ("ASoC: codecs: wcd-common: bound
interrupt status retries", for-7.5).  That change bounded the status
reads but still dereferences the slave's regmap before checking it.

The RX SoundWire instance never creates a regmap, so its first interrupt
still reaches regmap_read() with a NULL map.  Dispatch the nested handler
once and return when the slave has no regmap; the handler already
services and clears the codec interrupt.

No device tree or binding changes.
---
 sound/soc/codecs/wcd-common.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/soc/codecs/wcd-common.c b/sound/soc/codecs/wcd-common.c
index 7c2d96ace0..5f99ba6ae4 100644
--- a/sound/soc/codecs/wcd-common.c
+++ b/sound/soc/codecs/wcd-common.c
@@ -134,6 +134,15 @@ int wcd_interrupt_callback(struct sdw_slave *slave, struct irq_domain *slave_irq
 	/* A failed read or a stuck status must not hold sdw_dev_lock forever. */
 	for (i = 0; i < WCD_IRQ_MAX_RETRIES; i++) {
 		handle_nested_irq(irq_find_mapping(slave_irq, 0));
+
+		/*
+		 * The RX slave shares these ops but has no regmap; the status
+		 * registers live behind the TX instance and the nested handler
+		 * has already serviced and cleared the interrupt.
+		 */
+		if (!regmap)
+			return IRQ_HANDLED;
+
 		ret = regmap_read(regmap, wcd_intr_status0, &sts1);
 		if (ret)
 			return ret;

---
base-commit: eedf01508d860d41c19f4b658d7bb5ecff15286d
change-id: 20261212-wcd938x-rx-irq-followup-122a5d271f0b

Best regards,
--  
Yan Junzhe <yan_kernel@163.com>


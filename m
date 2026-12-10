Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920333;
	b=WWGlxaSYenNFpX4i0Kff4Yw8qijZPAJ5vcvFzQHz3HazckXfdgDI7fFounw98ZTgFiVn
	 8LEjluRK09LVRFlKixvMz7sm2EtoMqyrTSdFpH5xC+bRLwRoceW6z14HkO8L2ed8EWcqb
	 /wQrShqvhLG1/MQa4FB3OmJntaumMAcw94ibCOPva80hJbqQx3godJ3sJMl8gvTyzHemc
	 ZojMpVe+KGc3ohxQBqSJLy+95425n8IEH4iqNExmmVTx5D4hJYUfIB5zVDhPqjyMXl6Bo
	 jwDYHWXnmykwZjhtEqh9cC2pNaKpd5Oo2USxkjWgeLFAp/KhTCH1qtlJzt9F9CrbGPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920333;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iLa5SmLA78KOlDFQrUyKJ7/AsI7Sk/q9HPGN/SzU2n0=;
	b=MAIAmqY47HtbH4m4m46W1g3rTjh0vGS2sZA613MnYySArthd06/3BOuylTMRwnli2/Qx
	 CH0rrFBoMIp5DHALhQX01MypLZ+U7DzKrAX1Q+g7d2mXe6+7AmNdG1zSW+e8dhB3zg87D
	 cdzY0AvMMX/A/oaaURxAsCoKR0ygW6BpuAlsT+DcJK38pQpuCUcwTEMYf83AfpamdrxnI
	 IgWchl3U7/YDvfXoQOvVfxnlSb52MZoCCt3iom40dJ252yyaClDRJgogjycgY66c9ll8W
	 Ktst9e0j4e55uSnoLYplR1GMgA9NLr6t6KdZJavRAD6cJvbQDewLZGb5UiGBVz6JXoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSJ5kUFW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347FF606A68C;
	Thu, 10 Dec 2026 16:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSJ5kUFW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920333;
	b=hXTPAq4yWMsC5OHQos+X1KxDu4hVOKgmI0fyMYqsZk7xiBlHINKgpK7rp2GKWFkUnrmL
	 urBF4Y/piIqWg6ze/wrGoViLr0PFBCLKlUZm1J0aFJCex7H8LU1oWkkDIY8rqImvnD2JP
	 iAHqoE+uhUsZGkSDjPIG3/uDxa44nmzB0fnNLwZhhK3Xjik/ePGUx9O0mnKwaTPmTVvIc
	 ycZsAPNQuI8epDAnO/YIbKhv1maHHnyZe0qZ4MrnVTqNJ3JvPJPCm1zrDQvDFMjayobWG
	 BqdnG+Oh1q6tqeIdlyCN/BLu1DpJhjbiCCk65wU3l5nV2muwpBP9RCqOnCePBHtFH2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920333;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iLa5SmLA78KOlDFQrUyKJ7/AsI7Sk/q9HPGN/SzU2n0=;
	b=qFjRn091NV3xm62jnidlqxfVl5eJQCbewqI9IbY2qC5Ld1lmXk3jT+5+zYyPfjjghdP+
	 thJsXzGceSXRevyq3VMXNBG4ogyP+0Tvp3RYwIvlxStEnVky90UGTiayMui6x+m8jpz/6
	 PDolTWgBquQZJscBH6bCRiVWJjMHOHi+SLdbJY2CsPwRXSckSGJ/tR8heusPkgtQDT1Jz
	 cGtu+0bAHq47VAuVLYFUmaXYV7ou0bvrDUyg3/18Y3T3+R2QWzY3EbAENfkiGQ6WMH03Y
	 6mYpE3AQ1pT8heN8eNwEq8W5DLT5w9mAgw+hnIcynE8Z7FvJDNMLJN6RnsyAzrr+jJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 22A931F00A11;
	Thu, 10 Dec 2026 16:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920333;
	bh=iLa5SmLA78KOlDFQrUyKJ7/AsI7Sk/q9HPGN/SzU2n0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jSJ5kUFWuIBGksf8Vv2NunS3/tYvshtEqyO8ES3/2b9Tum5NX5HitSSfqmCI1WKwx
	 NkU9Q7ef081NTBJcnc7zYuNlybPNpzQNqESowQmpTddokNQBtYvp3i2uS/ZuxcQz/B
	 Jiu50+5Jwf8o5T6x6T8MeKur7tOtaM6UZoqArJ9R74LwLP2S0X5drAGGuqoLirh6Wa
	 rh8rXQ387qKwsmGmoFULJ6cPn38Qxuz//yz+w3SCJIBbkTQXe7AI3sfHh6V0BZLcl7
	 cvHUq2OTrpYupV0AhKVdoQvn8K2VSuCvV7bAJpcjHwtSIdOEfE1VH05jljO4Sr3Bfr
	 GMkwDmzQ9VSog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FA8C521D5;
	Thu, 10 Dec 2026 16:32:11 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 13:32:13 -0300
Subject: [PATCH v2 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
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
Message-Id: <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com>
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
In-Reply-To: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
 Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920329; l=3219;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=3b+vu83bqTFKP88g4FrCnhwU7QnSO0JGGH5lL6x+KaU=;
 b=M7sRPuxJXlY31DHwvq2PC9uz5qx3fkvQ59zUcUa2c51+b1z5sbS7L6Md2Cw2OuuQWCU9bC8wr
 vKP8/duf6tNBAPlBmB5rZC/fTvaXb9oTqxb1dvEC3BgVY15q9PtOinN
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

The CS47L35's two SLIMbus DAIs carry no channel numbers of their own.
Give them the numbers the DSP's SLIMbus ports are then given, the vendor
kernel's: receive 144 and 145 and transmit 128 to 131 for the first DAI,
receive 146 and 147 and transmit 132 and 133 for the second.

The codec's driver built without SLIMbus takes no channel map, which is
not an error for the card.

A link with the codec gets no headset jack from the card: the codec's
driver does not take one.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
v2: -ENOTSUPP from the codec's set_channel_map is ignored, so the card
registers with SLIMbus off. The message spells out the channel numbers
and says the link gets no headset jack.
---
 sound/soc/qcom/sm8250.c | 50 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index 796dc2e9e63d..5dc7d180ef21 100644
--- a/sound/soc/qcom/sm8250.c
+++ b/sound/soc/qcom/sm8250.c
@@ -4,6 +4,7 @@
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/string.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
 #include <sound/pcm.h>
@@ -29,10 +30,59 @@ struct sm8250_snd_data {
 	bool jack_setup;
 };
 
+/* The SLIMbus channels of the CS47L35's two SLIMbus DAIs */
+static const unsigned int sm8250_madera_slim1_rx[] = { 144, 145 };
+static const unsigned int sm8250_madera_slim1_tx[] = { 128, 129, 130, 131 };
+static const unsigned int sm8250_madera_slim2_rx[] = { 146, 147 };
+static const unsigned int sm8250_madera_slim2_tx[] = { 132, 133 };
+
+static int sm8250_madera_set_channel_map(struct snd_soc_dai *codec_dai)
+{
+	int ret;
+
+	if (!strcmp(codec_dai->name, "cs47l35-slim2"))
+		ret = snd_soc_dai_set_channel_map(codec_dai,
+						  ARRAY_SIZE(sm8250_madera_slim2_tx),
+						  sm8250_madera_slim2_tx,
+						  ARRAY_SIZE(sm8250_madera_slim2_rx),
+						  sm8250_madera_slim2_rx);
+	else
+		ret = snd_soc_dai_set_channel_map(codec_dai,
+						  ARRAY_SIZE(sm8250_madera_slim1_tx),
+						  sm8250_madera_slim1_tx,
+						  ARRAY_SIZE(sm8250_madera_slim1_rx),
+						  sm8250_madera_slim1_rx);
+
+	/* The codec's driver built without SLIMbus has no channel map */
+	return ret == -ENOTSUPP ? 0 : ret;
+}
+
+static struct snd_soc_dai *sm8250_madera_dai(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_dai *codec_dai;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai)
+		if (str_has_prefix(codec_dai->name, "cs47l35-slim"))
+			return codec_dai;
+
+	return NULL;
+}
+
+static int sm8250_madera_init(struct snd_soc_pcm_runtime *rtd,
+			      struct snd_soc_dai *codec_dai)
+{
+	return sm8250_madera_set_channel_map(codec_dai);
+}
+
 static int sm8250_snd_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct sm8250_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct snd_soc_dai *madera_dai = sm8250_madera_dai(rtd);
+
+	if (madera_dai)
+		return sm8250_madera_init(rtd, madera_dai);
 
 	switch (cpu_dai->id) {
 	case DISPLAY_PORT_RX:

-- 
2.56.1



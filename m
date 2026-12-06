Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588970;
	b=ZThQF1k7zx8Xonq4tgWCEPTj/4+FzT6TuXarMprUShCjUjXW9ZnILFZ2k0U0WIXaO7SK
	 JZhuMrxpbUf7FIEcfEfe8pCdKo8qZ7HTb4ZNDfQT4oW8ML9kQFam7M8hbQubz3nTsM4Mj
	 ZNqu3YngGD8Ik3pbE1t+krTMU9BZ6quwmFDKV8cHH5CRVFbPUNYUfy9tZu3n4WSbH9prA
	 EcjOrUZmRN6cBgKqWQ/CkpHj+L4yYvQHlNy8TWPqoWKAAfjTdwreBJus54KHqLeTY/jYw
	 x4sZOHTJvgmz+bjpIAkjnzJPX8n8UsNClRwauGtoV8xIk9cd9uEDdCQQuZHhrD9B/mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588970;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U9p0WRde85PEtV4B2PfDq1VlZWzhX3E/aA9BrQi6KDM=;
	b=xp3Qs05e6e84fxhi1K0KyRbNk1jXBJgZPkQIo6a6SjeLUOpZcI8YCnBUPbQZhvvO6ikj
	 pNerL/2UuZohDtzq0p7cjpCSRG6hgo1iVucuR2N6UoeDEGzCSR/oUZFIEXB6pBjFlHGuH
	 kjGdvH/QDCnsH+2fYMZwozyxh5fN8ZZwrNJ30BmCIxHe9y0oGxUTsuL1TFv/n0+Wd/MnM
	 WPshTv/N+obM6K5tCMGmBfP4Rn/bDIujt2chPVdxVMyvX4hoU50MXVe2ml2+YWZxrvZ/h
	 5+mdxh3wONCqxV+VThAKWVrt2kRi7HtEytFkHjtdmBLTIAdBhBsjiTBRSHp8lbzDqQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alb4ggdm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF70606A335;
	Sun,  6 Dec 2026 20:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alb4ggdm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588970;
	b=KRw7uMgs1IpY9nvHMoN4eyqMl40lt8Kyjs6LW0LR1PepHls/WIiG5QUd0xjGzIuZ29Fn
	 ruwxclQfkEjSBgJh2YQmwRPw5TwC5WtiQTR+kU/N5KQPHNXGX5K1mSNzKo8jIlfV4AjnJ
	 Ptc8DC3IzxC9Ebl0CcjCj6S8F5IPWSTzRXSGZw36xuye95LPLd1YVJ4ogdlVjDLUDHZ76
	 eQpwzCQCCPKNW1GTuV8l713ohwujyzbFpZPikkvNWUvPdAeB4H4XFE5btDbN+n+tUD3TR
	 yUIYSpepzV4ooUUW2TitR1i4azZmSYjrkrYMqtktSRhQpvC3aiDxgyfFJ4Uq8IBLNNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588970;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U9p0WRde85PEtV4B2PfDq1VlZWzhX3E/aA9BrQi6KDM=;
	b=yKciiJWcHPdV8rxxyhORgrDFMUaRVAaIPBv6ztKjWFON22EblY+d+rIzNjhuX3EwM/Rz
	 r5hc3B3F2BX1jOusVwr7eIs8jAeR5Ctz92fikrUYTvGup0EE6rm6WKJXrE6ES8tfniX/R
	 VaPvQxrK6+5V8EKYUbP8abJaRXmzOdXdHh9WVm+6bZ/mQeTDC/V4wtfni/zFLnLvBEoCm
	 pfSoe/KaObmAebWxFuKyAPv5igGAtZecKYQO75dpCRLkK3uE/Pe5QWtG9wdfsVAQGEnP8
	 jumEARYt/iL9w7Mkt07BD+eoGmjcmeeQofmeX8JoL9mOd1duhJYxy25gstJvRu5Z8Jg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 713201F00A1A;
	Sun,  6 Dec 2026 20:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588970;
	bh=U9p0WRde85PEtV4B2PfDq1VlZWzhX3E/aA9BrQi6KDM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=alb4ggdmHtDqsxY9w1j32vFbyplhQQKvhX2sNBRYEIdmqMhNFfYRVBGpfk6q06uNB
	 ALIitSGh/NSj6oMbX3Msl5u04lYH4qpg3PKQlbZOzsUZAlD42IFfXfy/BcyyzYKCuI
	 FmTo4O2mlVv+3RE3B8TZLwfRpRgsS4dPJgCwXcGJfq9RLUrIGHdH+U7ojIROs0OBHN
	 Z3KKP0JRE/FD568D8dTcx8jKyfRRorr6RvnAwJfla+DWIbsI5As90uZale+5ro6WM0
	 kcLWXBu6ZtPx6ZqoIjIsNfZcJGY98q4somPtEk/jCyyxiC38+NGa7KS6hGwi79jT7Q
	 WDVc5uZIGzDFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B23EC50940;
	Sun,  6 Dec 2026 20:29:27 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 17:29:29 -0300
Subject: [PATCH 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of a
 CS47L35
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
Message-Id: <20261206-madera-slimbus-v1-6-0ac48aaacaff@gmail.com>
References: <20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com>
In-Reply-To: <20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588965; l=2600;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=thfJj04XnaZ4RRFY1WIT9aiDnrFrDQOVTqMQRjX/Rc0=;
 b=I6J/JN9yR3aGejl6+Y+FKtoqCUCr+lzB0LVPxxsoz+p7PUSydtrvYk/DfoATUjnRK51+527mY
 ZwCwjbXd9ivC2B8CYBl9VQm/qIQVqrQLfDAqGGslofK8qnrjktLHQSB
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

The CS47L35's two SLIMbus DAIs carry no channel numbers of their own.
Give them the numbers the DSP's SLIMbus ports are then given: 144 and
128 up for the first DAI, 146 and 132 up for the second.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 sound/soc/qcom/sm8250.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index 4941166914f0..d01834766ab0 100644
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
@@ -30,10 +31,54 @@ struct sm8250_snd_data {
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
+	if (!strcmp(codec_dai->name, "cs47l35-slim2"))
+		return snd_soc_dai_set_channel_map(codec_dai,
+					ARRAY_SIZE(sm8250_madera_slim2_tx),
+					sm8250_madera_slim2_tx,
+					ARRAY_SIZE(sm8250_madera_slim2_rx),
+					sm8250_madera_slim2_rx);
+
+	return snd_soc_dai_set_channel_map(codec_dai,
+					   ARRAY_SIZE(sm8250_madera_slim1_tx),
+					   sm8250_madera_slim1_tx,
+					   ARRAY_SIZE(sm8250_madera_slim1_rx),
+					   sm8250_madera_slim1_rx);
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



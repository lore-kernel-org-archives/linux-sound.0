Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374961;
	b=MvrSw+9N/l5eaq8kHHd9JxULM/UaKH5wRYMJj82aBQsML/3Ex6LJQDguTdmdg2pTY7us
	 aW4TQFmdf2laYK1HEcH9R28PPSCObvByX4Bke93rFrfm7OzqBw1dUrmg21LNG6Bq1nrur
	 uGvmbNx+aT0g5oPb5fM2lCS4EoHmkgzYxBXFpSNyVu73oX7D9Na7IBpkEaxBRUI0r9vlA
	 LNrniGYQctrBgSmgAD61qROU0VXvaxZo0oDMwiQ9IZzNbQ2wVMRUUapcfZSqt6jdJE1Bc
	 KHdqtB/ex4Cpzqpr75RdwhM1vUS0OpDtZitvwA404NyafcKbCWRIH1xL9xdqlny/m5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v3x86IIc/eu8Ch3zavDUxVS9rPBG10ECEfYwCl4u2NY=;
	b=hM5JJ730JgGk7vNrvjyMCWLMuXUkUnDNG9vJq/5deq+duZmo3FNIMtviDQ7NzayLpQfj
	 hb4hlbuv+Iuh+nxlfpSCRnqLc8wqxgX8uZJlDlixLcdnIY0J5GYNV2yBtGWUW2Rx8omN/
	 V4D6XD9gAN9n9DceJuPK0/Agtf+lgqrFtrieGNpsVnOjlvQNLZWlepZBs5J1FpojakDgl
	 TeOFIocWdY9gVae/XQrnjz0TPCSUNduFIqSvBWPOdmVy94CEPT1nSgsRflJclzKhxsykq
	 n64F357GtEvNY/p/8uY55QcOpd+05kZYMPUj0mLg01ZRdQ8Tv+54TXrfCajTdyeSdSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIrZJT0H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FC9606A33A;
	Fri,  4 Dec 2026 09:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIrZJT0H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AD401F00936;
	Fri,  4 Dec 2026 09:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796374960;
	bh=v3x86IIc/eu8Ch3zavDUxVS9rPBG10ECEfYwCl4u2NY=;
	h=From:To:Cc:Subject:Date;
	b=iIrZJT0HRAf7jNaYYus0c6ZQO6gkcz/nDlkqftLLFa5rAVMO8gyhFrLU8L055JG7C
	 fzcISHLncqGAb/mEIX9Wa4oZpcJxtcylcx/SGXp8F3FGEayDPHDpxd0Zd2f0zBVk9Y
	 B7DYZBV63z1ggbuM71pdrbEx4JiNdSnUE+K3M4pr7cNFynss5EgZENxdTzC3EZ0ifl
	 FTkUWdohP1v9Ut25S3Ato+JE16+NH6FHP6vz4Z6r+Y/VlVQ95AjT2EjV9Y+7q2yq8N
	 l+GDRD1xsFw/Qu4TB6ogbcCToUKPOuZKdnWz8FJ9dV+PS6AzxgZ4C0X4D3hSk3c5Q2
	 PocuUcjz8+S/A==
From: Geert Uytterhoeven <geert@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH] ASoC: codecs: SND_SOC_LPASS_*_MACRO should depend on SND_SOC_QCOM
Date: Fri,  4 Dec 2026 10:02:35 +0100
Message-ID: <65d4068e5d8fe3d201083e6a51585599c9906776.1796374706.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

The Qualcomm LPASS (Low Power Audio SubSystem) macro codecs are only
present on Qualcomm SoCs.  Hence add dependencies on SND_SOC_QCOM, to
prevent asking the user about these drivers when configuring a kernel
without support for Qualcomm SoC audio support.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
Exposed by commit acff34eebdc26f81 ("ASoC: codecs: lpass-macro: drop
PM_CLK dependency").
---
 sound/soc/codecs/Kconfig | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index 6239de3afa5a4711..d3736e76d9eaf051 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -3026,24 +3026,28 @@ config SND_SOC_LPASS_MACRO_COMMON
 
 config SND_SOC_LPASS_WSA_MACRO
 	depends on COMMON_CLK
+	depends on SND_SOC_QCOM || COMPILE_TEST
 	select REGMAP_MMIO
 	select SND_SOC_LPASS_MACRO_COMMON
 	tristate "Qualcomm WSA Macro in LPASS(Low Power Audio SubSystem)"
 
 config SND_SOC_LPASS_VA_MACRO
 	depends on COMMON_CLK
+	depends on SND_SOC_QCOM || COMPILE_TEST
 	select REGMAP_MMIO
 	select SND_SOC_LPASS_MACRO_COMMON
 	tristate "Qualcomm VA Macro in LPASS(Low Power Audio SubSystem)"
 
 config SND_SOC_LPASS_RX_MACRO
 	depends on COMMON_CLK
+	depends on SND_SOC_QCOM || COMPILE_TEST
 	select REGMAP_MMIO
 	select SND_SOC_LPASS_MACRO_COMMON
 	tristate "Qualcomm RX Macro in LPASS(Low Power Audio SubSystem)"
 
 config SND_SOC_LPASS_TX_MACRO
 	depends on COMMON_CLK
+	depends on SND_SOC_QCOM || COMPILE_TEST
 	select REGMAP_MMIO
 	select SND_SOC_LPASS_MACRO_COMMON
 	tristate "Qualcomm TX Macro in LPASS(Low Power Audio SubSystem)"
-- 
2.43.0


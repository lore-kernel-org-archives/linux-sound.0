Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750692;
	b=BaG1QrhP7QqMMiZqt70eY4EiubLNbVFiKiuKGJEH2RoEbi9soYLH2fGFJfP/llOhvPkj
	 bS2Uyl/SxROgPXwf0TxmiTpf5gJGi1rVfiJMcsxFWDJ/CVxQmnA2odhG86BMYe8DZJdRT
	 Gbqh/cRjyVP/S6g6PRqS1F0ay1wmVY3D3muJzhn1SMrZtMKmb6Zbw2FoWKLHTH+i7Wxxx
	 4h6gbhvCIcjBAJFBJwHHkUNRPdWH9tz9cQbjR7gUjhS7TPOC3s/hatT0ogIJJKA5m/3vl
	 deppNKl7NHfA3sBI5Bgrlvrp02MUuMekEEXax5UvrsU1tsGOzLiSq4Vt0iehNfJ2U9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750692;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=dAR63Vbz/MvQQQnSpJNkItEzgjA3M1/IvB5FJnsBLA8=;
	b=3N28yW6DQq2zj44zOyuPN4LFNMf8rrTyr0f3l5l3b+ndRkQHLn+yv/4NSP4Mx3Sb2TRj
	 jIeqQnVIiiwp/eFI5MbA1fpohxS5T+pjwatu9myVTazFovRvQulD2/B1E7+JcWvrIW9+i
	 zDfe3GMliJ8rDqmCefI8Qanx02tn/q6H07bQWheJJoTRYd4VI+9Fr7OKtlfXOStSjrPE+
	 NE95Ai0keaaGTODvpWxtIdQoL0YsOJUEP3HHpVQY0SXlqrNtjIi2SaF13yCzyGwNIfvcX
	 tZgvEhuGSz4wffuePqkdcLI++CdTeN+WaTeAc7TkHL8kCKHBRHpR3Y5Upv8eaFasQXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=nwD7cfYQ;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B747B606A32D;
	Tue,  8 Dec 2026 17:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B747B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=nwD7cfYQ
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jkQnq5lcnzKpKS;
	Tue, 08 Dec 2026 18:24:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796750687;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=dAR63Vbz/MvQQQnSpJNkItEzgjA3M1/IvB5FJnsBLA8=;
	b=nwD7cfYQGvarrzoufV6WCGCXw1JoOPLyrh3SBUkmaGQ7ZmdyBtfDpMhC5Fhja7/j0pNihF
	ob39tyjcpE4XW/DUuINMN4BApQWtfzhUkFNPBx92jId44l9vuTGCqE3QG2l7qLfmT0Fr7X
	8kLgCtbvXMdWdCp5OCpVOu0g1aELPTdhaj/RwqZ4h2H+PyPX5UDg9ltFONY1uZbkb/dwgy
	PPjXNg90eiT7T2j7UOkjq+zSB4gKTUikV+41AVCbR4++vht3zc4wEdamfnZcWv3O0KqqWA
	6EoCGXB65AsoY0ejjs9GMAoBNNNl9lvLOixR3lcTxUjy51ml88agRj9mYBuEJQ==
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	Neo Chang <YLCHANG2@nuvoton.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: codecs: nau8310: remove unused variable
Date: Tue,  8 Dec 2026 18:23:50 +0100
Message-ID: <20261208172350.2308855-2-manuelebnerli@mailbox.org>
X-Mailer: git-send-email 2.56.0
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
X-MBO-RS-META: yt9ih7633g76r7ydimgh6wxqcmqtkbuc
X-MBO-RS-ID: d58a5fee945e882abad

Remove unused variable ret. Reported by coccicheck.

CC: Neo Chang <YLCHANG2@nuvoton.com>
Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
 sound/soc/codecs/nau8310.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/soc/codecs/nau8310.c b/sound/soc/codecs/nau8310.c
index 257b538f6b..3351522dcf 100644
--- a/sound/soc/codecs/nau8310.c
+++ b/sound/soc/codecs/nau8310.c
@@ -1311,7 +1311,6 @@ void nau8310_software_reset(struct regmap *regmap)
 
 static int nau8310_dsp_fw_load(struct nau8310 *nau8310)
 {
-	int ret = 0;
 	struct snd_soc_component *cp = snd_soc_dapm_to_component(nau8310->dapm);
 
 	snd_soc_component_set_sysclk(cp, NAU8310_CLK_ID_INT, 0, 0,
@@ -1323,7 +1322,7 @@ static int nau8310_dsp_fw_load(struct nau8310 *nau8310)
 	nau8310->load_fw_done = false;
 	schedule_work(&nau8310->load_fw_work);
 
-	return ret;
+	return;
 }
 
 static void nau8310_load_fw_work(struct work_struct *work)
-- 
2.56.0


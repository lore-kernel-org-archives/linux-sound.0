Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823860;
	b=qCUKjDMPRmAYNdUeoaMLGKlfLOtnXLcoEL7q2sD/snXl6NcHkQ7G0gevKbKoQyqMjw0J
	 FgylWr3L7FpsIYFUW7j5TQvzD517mjHXyAWYk1D4WgPPAcokaxhffR50FVsj07NEFQFm9
	 TbgXUI9OiyircezXaM9vF2Xl0XJUf0kHj3Ws+/JJlO7/ZLeZjMZFcJ/+tq45JYLCLZbw6
	 ms6PC8XDuvwoHPMfyCpupEY9e9w3A5FL6fUDYDPiosyeeQZOjeYSoi/aqb6mkAVVKop0z
	 vkAof6zHRA1sQM41k5gL/L5OleTxQWDlJITEIKueGsb3Rz8GT+jqRuhr9LNdjo3K83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823860;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=q9976kL1Nvwd0hEm26jpP4BOyl8cFIsE/Xa/3BRr4T0=;
	b=eG6TVmk1DSbj4ZdL/orQX4nM9H5kB8lh8haNxpE7W/vh9D2uLC9sadhHshYljCp5foee
	 v2GJQssqvuy6rCyQSV4d1hW5f6W23LwaNr+tgYij0gZr9CpPNn5l3Ff8wTZHKXHDNr3YE
	 1TmXpIDt/9OBbJ/zkPELgPkM22hicXKElOdv30vZVLPVQS6AuFz1vVOj7pUJdUWoP3Au/
	 FjBD+zsRJU61LxaBkXp3RVeqHVcgI22plwQvnJNlvkBWYgEr16e0ueQNJzGSa1bSjmEoH
	 a4dTqK0iopyxnPXs1+laiqQCretG0BwNL/57rAnunMSf0MAZE8icV88iune5BeUgfMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=j2suSjQu;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FDD606A31D;
	Wed,  9 Dec 2026 13:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=j2suSjQu
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jkxrn2T78zMlPL;
	Wed, 09 Dec 2026 14:44:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796823849;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=q9976kL1Nvwd0hEm26jpP4BOyl8cFIsE/Xa/3BRr4T0=;
	b=j2suSjQuksMzLZZlqorFOLGGCbrZZfRoHPANBj9L6IlEHt82FiiGEv0MKZL58+acVclGlX
	hE/tu5AR9Cqd15fZf76FrZQZJfKh8MYf/zzrBPHDnBCTg60ykomzWSshKGX0oo6lEPpiD6
	DVPTAYD4REzcyQM1xkjr8Z+3PIOgj1GX5hWpB8MqlNYqRdJJQD5zfXDSn8SxFTJpwP1RfM
	fJKXMeR+HXxvusDMu2QxOrv5isUWm+XE5oM2ocSgzsDipYo1NYPd28zQ3gkXPiFvajV8Bw
	i2JuvTwdD2Z1juB1X5ZIlcDOQoWbPYBI8Xzb2rbG+5OBpBXgJzoZvodB6mBY8Q==
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	Neo Chang <YLCHANG2@nuvoton.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] ASoC: codecs: nau8310: implement return value in nau8310_dsp_fw_load()
Date: Wed,  9 Dec 2026 14:41:09 +0100
Message-ID: <20261209134109.2381324-2-manuelebnerli@mailbox.org>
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
X-MBO-RS-ID: 9240d26c8218af6337c
X-MBO-RS-META: 8aftmbp853po57ycbx6ac15qizchkzgh

Relay return value of snd_soc_component_set_sysclk() and
regmap_update_bits(). Reported by coccicheck.

CC: Neo Chang <YLCHANG2@nuvoton.com>
Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
v2 has already been applied to /broonie/sound.git for-7.5 . @Mark choose
as you like.
Thanks
 Manuel

[v3]
 Inocorporate Sashikos feedback
  https://lore.kernel.org/all/sashiko-outbox-257240@kernel.org/

[v2]
 Fix own code.
 https://lore.kernel.org/all/20261208180631.2363980-2-manuelebnerli@mailbox.org/

[v1]
 https://lore.kernel.org/all/20261208172350.2308855-2-manuelebnerli@mailbox.org/
---
 sound/soc/codecs/nau8310.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/nau8310.c b/sound/soc/codecs/nau8310.c
index 257b538f6b..1d69a9b3da 100644
--- a/sound/soc/codecs/nau8310.c
+++ b/sound/soc/codecs/nau8310.c
@@ -1314,11 +1314,15 @@ static int nau8310_dsp_fw_load(struct nau8310 *nau8310)
 	int ret = 0;
 	struct snd_soc_component *cp = snd_soc_dapm_to_component(nau8310->dapm);
 
-	snd_soc_component_set_sysclk(cp, NAU8310_CLK_ID_INT, 0, 0,
+	ret = snd_soc_component_set_sysclk(cp, NAU8310_CLK_ID_INT, 0, 0,
 		SND_SOC_CLOCK_IN);
+	if (ret)
+		return ret;
 
-	regmap_update_bits(nau8310->regmap, NAU8310_R68_ANALOG_CONTROL_7,
+	ret = regmap_update_bits(nau8310->regmap, NAU8310_R68_ANALOG_CONTROL_7,
 		NAU8310_MU_HALF_RANGE_EN, NAU8310_MU_HALF_RANGE_EN);
+	if (ret)
+		return ret;
 
 	nau8310->load_fw_done = false;
 	schedule_work(&nau8310->load_fw_work);
-- 
2.56.0


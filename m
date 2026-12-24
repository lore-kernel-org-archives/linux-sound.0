Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.236.202.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096895;
	b=TEYFKUdFgLz9Pbpo1A11TrTdyJNcGU/tsy9lig6+R5yRR+A1OVLxKmNh9u04hUomH9dc
	 63FZYJCqgT/dPKmYXnZaew12LYOESAeTpuarCVCkLI+PAl7IhgDi/7iA9SjtQ2C667tUJ
	 XumUo7RlsCtG4Vt0ovc8IOsOA7VJSITbzD6zdxD1AQxZKfnbC+99IHV5iLT7hSp/+lJ1E
	 YoO9x05r9rq3j7KjtkyMOvcGSBau7ygk4xzcDBbjpahCA5Fey5gQ5wJgqZkqdqfBH5b31
	 HuAbS0DmQv7FphehhGn6gMikvhPODwtVWNYeTQEu3LIxoXBsdhy84lL2R6aFeGeQV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:X-Spam-ASN:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8S6uvv6sqrMpxL5J8X+QDxiKwTWYgnb9z/nmPBEUJ2A=;
	b=rGUOT1OiIS/f21XNoii2OBIz1xpaV8pcnyIaGhZKNAriu5cvgv9WrkTOBsEeKsb0MAno
	 XxuhmY8HKmEa3Cj06rnCCASu1kdYAzW1gSEKKM7Ar5Dc1Jwh2epp/iaI3/ZugwDA+L6Yd
	 qnHelBn1fe5FMJOvcEXoKW23qs9b9VernxqzBNMzK8FMYOV9rS8/pOT08DON6A86TI6Up
	 XRMDmQJn3Hy/7y+U/7hPpPUsFM8nxyYtPnTUQww8Dk/Ht5MhniClXU0SJuBCx2JBFV77l
	 h7CJ8RDJh8ZZLap/E51DHvTrvbBIxOYYGDzdtXnK5LOegvB89yL/f+HyELjpZP3Cc2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=terazid.com;
	spf=pass smtp.mailfrom=terazid.com;
	dkim=pass header.d=terazid.com header.i=@terazid.com header.a=rsa-sha256 header.s=default header.b=JHPfCwLj;
	arc=none smtp.remote-ip=94.236.202.155
Received: from mail.terazid.com (mail.terazid.com [94.236.202.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98F4606A698;
	Thu, 24 Dec 2026 07:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98F4606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=terazid.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=terazid.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=terazid.com header.i=@terazid.com header.a=rsa-sha256 header.s=default header.b=JHPfCwLj
Received: by mail.terazid.com (Postfix, from userid 501)
	id 4jw0f96nLMz2Nj3k; Thu, 24 Dec 2026 09:21:21 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=terazid.com;
	s=default; t=1798096881;
	bh=8S6uvv6sqrMpxL5J8X+QDxiKwTWYgnb9z/nmPBEUJ2A=;
	h=From:To:Subject:Date:Message-ID:From;
	b=JHPfCwLjWh19o/sVDGYVdRH3N2z1q95KpU1yzwwhjJ700Yu5C/kpRWTmFdhgp8j1C
	 fWI1s8RvGAcK0ZZuxaR0lqJHQl+XSSbQ64e7pAWEb4WHMv0OSCJ+Gu7QZ4OBFeRBLZ
	 Nzs3XKYzRih8i3Na+ETwdaew6tvUF3d//PStitImtXkr2N/69SXQKDbKQ8TpobFnPz
	 yazdm6AqNmlRSfRVGXPwArQ7ezJDaBHgrNc/RVoB4PrT4qFZlnnTUFmuw49QsJQsSM
	 6WAujOJ7qIT4/sygIX7j1KtrpEwxpkObH432HYjGQTi0JkKppQ0MoNH9sxN92rIA40
	 svuzAInlefdMw==
X-Spam-Level: 
X-Spam-ASN:  
Received: from bluefin.tail3b519d.ts.net (87-121-152-96.telecablenet.com [87.121.152.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: g.murdzheff@terazid.com)
	by mail.terazid.com (Postfix) with ESMTPSA id 4jw0f22yfmz2NcD8;
	Thu, 24 Dec 2026 09:21:14 +0200 (EET)
From: "G.Murdzheff" <g.murdzheff@terazid.com>
To: broonie@kernel.org,
	Vijendar.Mukunda@amd.com
Cc: venkataprasad.potturu@amd.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: amd: acp70: add rt721 + 2x tas2783 on link 0 for ASUS UX3480KA
Date: Thu, 24 Dec 2026 09:20:49 +0200
Message-ID: <20261224072049.82958-1-g.murdzheff@terazid.com>
X-Mailer: git-send-email 2.56.1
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

The ASUS Zenbook 14 UX3480KA (Ryzen AI 7 345, ACP PCI revision 0x72,
subsystem 1043:1ac4) has an RT721 codec for the jack and DMICs and two
TAS2783 speaker amplifiers at unique IDs 0x8 and 0xB, all on SoundWire
link 0.

The existing acp70_rt721_l1u0_tas2783x2_l1u8b entry describes the same
devices on link 1, so nothing matches, no sound card is registered for
the internal audio and userspace is left with a dummy output.

Add the equivalent entry for link 0.

An equivalent entry was tested on this laptop on top of 7.3.6 and 7.3.9.
The amd-soundwire card registers with components
"cfg-amp:2 hs:rt721 mic:rt721 spk:tas2783".

Link: https://github.com/omacom/omarchy/issues/22972
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: G.Murdzheff <g.murdzheff@terazid.com>
---
 sound/soc/amd/acp/amd-acp70-acpi-match.c | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/sound/soc/amd/acp/amd-acp70-acpi-match.c b/sound/soc/amd/acp/amd-acp70-acpi-match.c
index 951d582..fae24d9 100644
--- a/sound/soc/amd/acp/amd-acp70-acpi-match.c
+++ b/sound/soc/amd/acp/amd-acp70-acpi-match.c
@@ -761,6 +761,40 @@ static const struct snd_soc_acpi_link_adr acp70_rt721_l1u0_tas2783x2_l1u8b[] = {
 	{}
 };
 
+static const struct snd_soc_acpi_adr_device rt721_l0u0_tas2783x2_l0u8b_adr[] = {
+	{
+		.adr = 0x000030025D072101ull,
+		/*
+		 * On this platform speakers are provided by two TAS2783 amps.
+		 * Keep rt721 as UAJ + DMIC only.
+		 */
+		.num_endpoints = ARRAY_SIZE(jack_dmic_endpoints),
+		.endpoints = jack_dmic_endpoints,
+		.name_prefix = "rt721",
+	},
+	{
+		.adr = 0x0000380102000001ull,
+		.num_endpoints = 1,
+		.endpoints = &spk_l_endpoint,
+		.name_prefix = "tas2783-1",
+	},
+	{
+		.adr = 0x00003B0102000001ull,
+		.num_endpoints = 1,
+		.endpoints = &spk_r_endpoint,
+		.name_prefix = "tas2783-2",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr acp70_rt721_l0u0_tas2783x2_l0u8b[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt721_l0u0_tas2783x2_l0u8b_adr),
+		.adr_d = rt721_l0u0_tas2783x2_l0u8b_adr,
+	},
+	{}
+};
+
 static const struct snd_soc_acpi_adr_device rt712_vb_l1u0_adr[] = {
 	{
 		.adr = 0x000130025D071201ull,
@@ -1053,6 +1087,11 @@ struct snd_soc_acpi_mach snd_soc_acpi_amd_acp70_sdw_machines[] = {
 		.machine_check = snd_soc_acpi_amd_sdca_is_device_rt712_vb,
 		.drv_name = "amd_sdw",
 	},
+	{
+		.link_mask = BIT(0),
+		.links = acp70_rt721_l0u0_tas2783x2_l0u8b,
+		.drv_name = "amd_sdw",
+	},
 	{
 		.link_mask = BIT(1),
 		.links = acp70_rt721_l1u0_tas2783x2_l1u8b,
-- 
2.56.1


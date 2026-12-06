Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580111;
	b=DMviahrMHIKzyBCUUuGr0O1/ZYvBxPG6rP5fepLlwS+lPuV3iU3ZigDk7Gxu1Sdo4dRC
	 J+UfyytRt7NdOaxmh61Gk//K6UxV7QI8Vxvt3JdkTPtqZe5TDh+roymm1YscGmzmOdMWU
	 O7bBdy6UXovswEDFdxKTfisFb+4IhkS4fo3qkmJlbHh++0+K4Mrr2KYplCXD9AH3CS5/K
	 bIO9bwqilVd+BzoXwPIBvHG5nR2oVIBfZffa2+2EzpGB2/Vishz0yLhev9b85hLaNG56/
	 BK3L8pnNurNGv/TogL5+mjQ7WAdapjtFBj4Nk79OW/v2R6dtdWZmHfN6Nk8Vu3j9tyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:To:Cc:Message-ID:In-Reply-To:References:
	 X-Developer-Signature:X-Developer-Key;
	bh=DThJufGsa8C+4OjaQ3AglejhzpJyt9+4YbthLj3j9e8=;
	b=pK2hP72YnwhVTpsO1YphqslAVaW5AxWqWnlneeMhoQUgTdU+G6v/yLsliYQtcEzneJ2g
	 NPgbrUcZubeLRw+Bo+2aJ9HoYZ9Mw4ad9Gp2ENDB6zLp6TMFKXevQFc5g+gazuSIgUwjd
	 R/yUjAwFGditdgNPyRuorAP3M+bJpxH4YLg8h5vFx8PXZdDlndikdEitP7I1emjuHNq05
	 A4Z7DNDQ86eEcKrV+m+b84k1FiA6c9c6MlBucI80usQhxlRImeA3YF7SCZMkSSRCI3z7B
	 vaHrWay4oQseEQd9gdAC7p+OdZIOGSJLijfVIdN++++xTa8zeQ0BPJMQ77xPFf2jC1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rr3t2x8E;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD32606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 18:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rr3t2x8E
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce150734d53so64310a12.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 10:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580110; x=1797184910; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DThJufGsa8C+4OjaQ3AglejhzpJyt9+4YbthLj3j9e8=;
        b=rr3t2x8ETlR99V1P+F5e6epJ8a58+qZIPhKXeL64mNDwvu35xzAxZOuNTgmpjpb9QU
         /uY8gRkUV2B+yyR/aTuTNPt4B6dLZsxlJeoBVraK+SBEkHcpBvhYYLkDjAOZiSLCf3GD
         oH0Q30lNJVu62CCz6/TBStnTZaL8V4jGyQs8axcS/ayujPHi1Ut/b6FcN8qXI63Ib4BD
         wOi6jMlruqPdaoaptx1qiHya2kZ1KCWLFLiVe0xO86ablsnjSx0FHUcRtxE8wG6hDTwI
         zg0LxT6kj3oHB7gWgj4ljs6CCYELSFm8u7EBKcxsqAnF9f9OskvPm8EGTO0kSjqCSPht
         02uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580110; x=1797184910;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DThJufGsa8C+4OjaQ3AglejhzpJyt9+4YbthLj3j9e8=;
        b=l9MViYNjE03NjIwb50cRYF73aaLQX/cQqAPIjs3yI6pyWkUDUfIbASJtLfw5FIP8ge
         /f81ZOCOGhKXSQD0O77ksgGWfimd7U5NMQJ58U2abHnM0f8LL0F40fdKKVqyeP0PBv+H
         rCSRKZsFy8XkYI2ocXypPoXs3cIDYp51RjJrOP7EKhW6eFWbc8yb6IXQ4CejHSzyWcLa
         UtWc3Hg2n9SJ8PoMrx0/1RdFrP95JR3MTb8GHgCiCZUbJHYnwcIF8omGWi8Oj0oF1cLj
         TDq/bKSd2Mb7DZt3s3Eb3mcVor/OEn634/xAF7MKyaWkXTbnp0aC0BK3ittRElvCcclB
         xfwA==
X-Forwarded-Encrypted: i=1; AL+hErHG2b+Qn13UuFAGBBvc+fgn8mwWgBVGb+qUZGAABFj8Nwh3dEBePdMrv4Gu8Ec4HGh0Qzgfg4FiQMF/+A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/sKmKvJLZKviudiTR+V6wKfqKfQdBIHLToW5nB6xdfuAMI1GKb
	Bex+b/BVMhhSYfqPC+dMXhS/i6Qb2v4rxAwXKlAtCmYpZ0cBsdTEWwjC
X-Gm-Gg: AZFdTZeW0odBH+PuzPuZ10BVxOuOJQnMeLsG/vtTJaig6uwl1pl5awToem0uuVVXzXa
	NbgDBFaq5XB5yqk6fxq3L2bSqW2Ho7eY8tsOgTDz4gmRHBawZ2LrSVscX96JLa6SV3nM6Y+ptGw
	hPqKwxjAR5AWaIH9MAYEs3p32n37cbiI7JLKYJBL5OtgRPXK/crF0YFZ8VI/I0ARrhCB+ufvjvA
	LuNlY2TcS7yppgbBkGZ/rxsOIhBp+t6LlUjzBTHr+gxTTwjkUNPG70/O4QAUHSKG1ALmBHP2oDX
	H023I3BuUOA/RPDOUb0vIkqhGu6gwJsHcFuITvjpUh+v52OZhmXBgnMbN0bEEz4TZSLTk6DLVl3
	lOgFGZzP7VmwQjieSPYehDK+f/ys7X2pXY4zunTDSBquhFdoq4wiustD+23q034wayJ5j4eKHZr
	1o7f7PlPtGKp5oLiaXGZiNYpk+lsEgb+y4uqJhKT4BmMfl+ZtKkgc6N8rtVHVK5iMcHvlVMbTr7
	TXhYRmD9lwmwoaP8HL/LqSY+IIHWtg1bhoFYzdCg5nk1/fXPwqLcwKtsqbvCAsn65PKXfpJZ2Yo
	Sh71Ncz1X8IpkB7pMo9+at47Pmk+lAnsRK22Ql4Gqgp3MJIupBUDISg=
X-Received: by 2002:a05:6a21:6118:b0:3e2:a849:64bc with SMTP id adf61e73a8af0-4155f30e4f8mr8952088637.9.1796580110178;
        Sun, 06 Dec 2026 10:01:50 -0800 (PST)
Received: from 0002.eml (n058152058253.netvigator.com. [58.152.58.253])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1234649eesm4069899a12.4.2026.12.06.10.01.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:01:49 -0800 (PST)
From: "Binye Qi (weearc)" <qby19981121@gmail.com>
Date: Mon, 07 Dec 2026 02:00:45 +0800
Subject: [PATCH 2/3] ASoC: amd: Add ES9356 SoundWire support for ACP70
To: Mark Brown <broonie@kernel.org>, Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org
Message-ID: <179658004571.33712.18134050596124059104.mechrevo-wujie-audio-v1-2@gmail.com>
In-Reply-To: <179658004571.33712.7775028229985749120.mechrevo-wujie-audio-v1-0@gmail.com>
References: <179658004571.33712.7775028229985749120.mechrevo-wujie-audio-v1-0@gmail.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2377; i=qby19981121@gmail.com;
 h=from:subject:message-id; bh=/hJBS0tlnmt6va+4aSjY7VvyKUYs+ly0Ar/67w53I9w=;
 b=owEBiQJ2/ZANAwAIAYHYt9gnm0ZDAcsmYgBrFaLaRcMxYQrEqqkl4Zau8Me1wReIDg4r/wZFx
 vytqJcCfDOJAk8EAAEIADkWIQQXHgiXcGtpP/nT/t6B2LfYJ5tGQwUCaxWi2hsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQgdi32CebRkP91A//ahkN8683hMdoStUAjes29N7X85gsWuu
 NGPp2C0jSt114G6VUFn5s17K4X0N0OeGSWEadD/cwetCZkbCdWWQgIS4IrSXK/X0Ot02pEZkdqn
 6Rr9mlY53LSW79c1+h97aqylUflf/qkHg5hCZlYEzcVugEFQPDk5LaItNPGE/6vdacgGEJwF7qs
 4IXISRgS3H0wKGYytX2PtpGvLmgWxaU/metxb+QKbOBwXZe9/xxbvVdX7ApeskR+IirQ/jRhIoM
 cBVIF6EItgO6MlFIQ/c/3fazdxk/zzn30s60cyUow0kLRzE5isI30h5a4JblifpQI6B3TpxVvTE
 eU6CDDFZdiYytzaD+/2DSGjSm2U5pJy0Km8KM/HTc7ZxdW9B5oNVc9IWvGTrVC8I2OvY+CzRzfv
 +OExkskVatpaOyZEj3u2JfBQjlLpTXvmT27Bzbam3rv5UvvYEkNqFoMvr8jB0hWqKP1aGiuD9i7
 o99krJuu2fd/CKcbN67XHdwWWqoXlrQvziAb4lRObonXgvm1ud83XXlJemvt3vqbqCTSVl+GY8F
 9hj5b9s/XOS7jSm53wY+nc1TqpTGxU8CxMVcK28kwl5H0nkRGNFZKjnd4VEq5jzg+jxxyeQGv50
 3l4S/GG9X8kzfIODRBT2kwDOOchGv4x+/OwQ4ykFBe9EJ3UA4Kyo=
X-Developer-Key: i=qby19981121@gmail.com; a=openpgp;
 fpr=171E0897706B693FF9D3FEDE81D8B7D8279B4643
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

The MECHREVO WUJIE U4GPLNAV board uses a single ES9356
SoundWire codec on link 0 of the ACP 7.1 controller.

The existing ACP70 machine table does not describe this
configuration.

Add a machine configuration matching the ES9356 device,
with endpoints for jack playback, DMIC capture, jack
capture and speaker playback.

The device address and endpoint layout follow the existing
ES9356 configuration in the ACP63 machine table.

I investigated the detected audio devices and SoundWire
topology during debugging, and participated in evaluating
the missing machine configuration. I built and tested the
resulting configuration on the affected laptop, including
speaker playback and internal microphone recording.

ChatGPT (GPT-6.2) was used to assist with source comparison
and analysis, and to generate the machine configuration
change and commit message based on the existing ACP63
implementation and the collected hardware information.

Signed-off-by: Binye Qi (weearc) <qby19981121@gmail.com>
---
 sound/soc/amd/acp/amd-acp70-acpi-match.c | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/sound/soc/amd/acp/amd-acp70-acpi-match.c b/sound/soc/amd/acp/amd-acp70-acpi-match.c
index b1278dad8..951d582d8 100644
--- a/sound/soc/amd/acp/amd-acp70-acpi-match.c
+++ b/sound/soc/amd/acp/amd-acp70-acpi-match.c
@@ -903,7 +903,37 @@ static const struct snd_soc_acpi_link_adr acp70_tas2783a_l0_rt712_vb_l1[] = {
 	{}
 };
 
+static const struct snd_soc_acpi_endpoint es9356_endpoints[] = {
+	{ .num = 0 }, /* Jack playback */
+	{ .num = 1 }, /* DMIC capture */
+	{ .num = 2 }, /* Jack capture */
+	{ .num = 3 }, /* Speaker playback */
+};
+
+static const struct snd_soc_acpi_adr_device es9356_0_adr[] = {
+	{
+		.adr = 0x00003004b3935601ull,
+		.num_endpoints = ARRAY_SIZE(es9356_endpoints),
+		.endpoints = es9356_endpoints,
+		.name_prefix = "es9356",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr acp70_es9356_only[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(es9356_0_adr),
+		.adr_d = es9356_0_adr,
+	},
+	{}
+};
+
 struct snd_soc_acpi_mach snd_soc_acpi_amd_acp70_sdw_machines[] = {
+	{
+		.link_mask = BIT(0),
+		.links = acp70_es9356_only,
+		.drv_name = "amd_sdw",
+	},
 	{
 		.link_mask = BIT(0) | BIT(1),
 		.links = acp70_tas2783a_l0_rt712_vb_l1,
-- 
2.56.1


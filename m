Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364188;
	b=3dzh8EgP97Umgy+GfgKu8fRDD+h20WVvPKyVWh+gDige87e/eIzPL504e1U5RRGGTfg+
	 mW7boCFPIKICJTcF9zw4EMpjbLpXh+Jot54Vc4jEA7eb916w6NHOcI7cxA9SCnlDqbCqR
	 AG/H8h7fzn1UxJxMGpWh2aBHLS9DU1zFb1FymV/T5leMtrKe+QIzG6sjUefYT1iuHZrtk
	 to+tSFHILpk1p7qtlJeFkwnFTnqvgWgSI+0XOOnHqmR1eYTx6W5bpyHf8JisB4KbcV4GK
	 tlMq0tdYdw6lXyic7QK4RrkqRZCaHEz8ACPB43qYaXiblVck/s3WvC6cvcDGKNCTaAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364188;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=e6EsVX25cUeTA7SovSzufa6lRK/b2cIAHUBFCR8RpWI=;
	b=x2wihlYM27q0iCg2QufLcEQPGYkmgK2cuNW8iPX/1xbdJLQWZLphrwsJrWp//cVO+5xB
	 pLtF+lGPmU4CJpuLwubjzi9JWxuXvXnv3nwa9tSDnwS+uP5f/isVHAbOYAqgEIogxHM4c
	 iEESjCbLW1qZpfJGZ75e2Sdi7eTHsqUBqWSjZdVDafxofWjJAkaIH86oZefEvxmX6ARwq
	 MlMNXJgzMiyNLVITPeSq75nbfCH6FrL2l0LJPUlDkJHlFfobQEOAiYJGPcchYu6csw4H1
	 GhQhjgIJPe2x5n0DwEv5z3iRusOiueN+azTy41Ac1CrWMt9kMTvA7KtH8m6FWyHWPNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sbtech.one;
	spf=pass smtp.mailfrom=sbtech.one;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EC4606A322;
	Fri,  4 Dec 2026 06:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48EC4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sbtech.one
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sbtech.one
ARC-Seal: i=1; a=rsa-sha256; t=1796364180; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=NKPB53/Kf0mgY2NHhuI3vOh9EWFTf6ybPIsghZfzfEwyw2+PAmZCgbM6fKmYtXwxHPmU7r0z4cm2NiVEt1Qg9XoZgNiXs4H+bHwgdqUQITbroNGNio6f0hJATTzjhq0FKo8ghZdH/va56D+y7l6qJYOtB7Wbv/1qA4C4/Z1OGm4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796364180; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=e6EsVX25cUeTA7SovSzufa6lRK/b2cIAHUBFCR8RpWI=; 
	b=QaTOoZoMVTZ6WnEu36caRNLQe1f2Bdv41gYFz8LC+80PITZZAVWNu+vkY3msPhMzmjBdBKfgGX5MsWMqeS0Dj0tjoIrdR7O3613r4WyoTD0jCRE8DIX8O/3lZDCHx3fnMCAOgJSV2nqTJOJaBpvnwLO2FXzh98Q3OnO9mN79Z9I=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	spf=pass  smtp.mailfrom=luis.sanchez@sbtech.one;
	dmarc=pass header.from=<luis.sanchez@sbtech.one>
Received: by smtp.zohomail.com with SMTPS id 1796364178374202.3419996846901;
	Thu, 3 Dec 2026 22:02:58 -0800 (PST)
From: Luis Sanchez <luis.sanchez@sbtech.one>
To: vkoul@kernel.org,
	yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luis Sanchez <luis.sanchez@sbtech.one>
Subject: [PATCH] soundwire: dmi-quirks: Disable ghost Realtek on Acer Swift SFA14-I31
Date: Thu,  3 Dec 2026 22:02:46 -0800
Message-ID: <20261204060246.3155-1-luis.sanchez@sbtech.one>
X-Mailer: git-send-email 2.47.3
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
X-ZohoMailClient: External

The Acer Swift SFA14-I31 advertises an RT722 SoundWire codec
that remains unattached. This causes duplicate jack registration
and prevents the SOF SoundWire audio card from registering.

Apply the existing ghost_realtek quirk to ignore the codec.

Tested on an Acer Swift SFA14-I31 with BIOS V1.08 and Linux
7.3.4. The audio card registers successfully after applying
the quirk.

Signed-off-by: Luis Sanchez <luis.sanchez@sbtech.one>
---
 drivers/soundwire/dmi-quirks.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soundwire/dmi-quirks.c b/drivers/soundwire/dmi-quirks.c
index 7156261..72ec0c9 100644
--- a/drivers/soundwire/dmi-quirks.c
+++ b/drivers/soundwire/dmi-quirks.c
@@ -214,6 +214,13 @@ static const struct dmi_system_id adr_remap_quirk_table[] = {
 		.driver_data = (void *)hp_omen_16,
 	},
 	/* PTL devices */
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Swift SFA14-I31"),
+		},
+		.driver_data = (void *)ghost_realtek,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "ASUS"),
-- 
2.47.3


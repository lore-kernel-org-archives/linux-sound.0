Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390792;
	b=UAiFMnDKvtizOJl6hqy4KsFgxia7HFD3wmEwBCN8sORj36SMtbvT7uQ70car2YWVw6KB
	 VfFU2mVlGBwz6Uzqv9F+CLc5TABnkslvdLWung2XW95x4xWWAcHY03brd6Xfte6Sb02m+
	 1pvxZpI3zuY/qsJr4lKxioYFaaizfnLbFm6o02GwMrx8FnJDR8zZrrRr7rKkYh47b7oEf
	 MNORhDivFWWMV//6Mg1/fScvsQ8q+Ac/DohKoWCaHAFWInn07oDzFB6A8p3E2hUapwpGr
	 zmEJXEtdCZAcMvw2p0bXWcz5XPw/xuDUnEh02Irq1r5RGHx7wTTLFV/JlJ0uYV1iGAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iWqG/q94ydaoXttWXN9DgoM1Tg510nyhUoi2sgblPqQ=;
	b=E1tpUQ43GtEbUXLTgd/mOSb1eSsqxoD3yQgGNRVccsC8gM2kwioRkOiys9NjTb6Ma7qU
	 /TISyFVzK1YT36oRcJbga54/kT77EcOFj8Wxwb8lb8ztSIvw5HsZkxsDU5HXYy6zYXLi/
	 G8ZRZte9jKNAVeU2Gx7me4xUw2XPbpyLSCKSCqdSfgKv9M5Mj/7qNYEv2r09HOu4DLtZB
	 fKiveCKSvLzSEqFOiod6MxzWdxgzdKxTqMtTNllVhDsMs1mwQcZr9BYWlM+C84hRySNTM
	 c32OlLmoPQvk9zEbGvjC3/8NXkgtjnkCJCnPleG+ndRH/jzwE5/j88x0xSYYyf7/5PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTcOTz3W;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393E7606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 16:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTcOTz3W
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so2100651b3a.2
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 08:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390791; x=1798995591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iWqG/q94ydaoXttWXN9DgoM1Tg510nyhUoi2sgblPqQ=;
        b=QTcOTz3WDfrwmvUqvoGde038l6Axhq6tw+V1d6OWzETr/wbZcknFdTeUeXSzsvXo4u
         pD62KcA12MCjq/LDmP9wHcrBM2zNQ0YL5LJxIH1sYkTphvfmnGVwozAiTfFWVBFEBdPw
         TyOkWLVPzc5VXQ6xLGpoQPK/pR/CTE3fFCGnxOonT5cH6t8S/2yCkDFMV1HMrVcTORMd
         ZlOBhkgilgKQernWAkXinmXk/v/dUFduyHj+5clFFmTdk18LwpBmHrA8NP7XcVgyjoc8
         9tXTpNMxPG5VuKqsNa0Hc6xsRcf7Rbod9GbDHAX9jNlu7fm6VZp/JgcTors62RkHCnqJ
         4NKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390791; x=1798995591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iWqG/q94ydaoXttWXN9DgoM1Tg510nyhUoi2sgblPqQ=;
        b=DFCxK06qO6otl2jsM1AZcQ8Enj7/HZcaaIT+NhImY2ZatDvWFelMceZoejUjQaJmJj
         T0tcsFtCPkG7SGht7X2k/lctIUe+SgQ9HJEVYEQbSJuRsp41AVy5N3aKRk9voczq5OHv
         ejq4Igy6QC5sDGNVp7/vaJJ5EockH3UvjXMqjnXi5HjtxjWhB/Yk7LDEAJArclnd5l76
         m56qYbFTM/hSVAH3zlFOHi5V/GgKMPd0W//NY0eT82OehYrNicYF+E+3tSdSD4AZqbhS
         vMZrYlCy/jZdcn8FC2tSBT8Bbjkmjnn8E1vsXuvHR0fwI2WdCUVI6/kLdi8BYq+ACVXK
         x5pg==
X-Forwarded-Encrypted: i=1; AL+hErGx1yljgjzCZNC8aHRFDkNVY8/7fg8V1u9AYI/aG7zQugsVoZXlyF7uwpPSHryUN8LyTxAuihu6gtqYGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkzkNB0pC6Uw/p8GuP9OGbLF4Ihve1dYd8enyNkG/Udg7N/jOI
	nLeEOfi+Az+assgwu90uSfcGpYxB54RarOcsDL0bi2x3e+Vsm/FHfryw
X-Gm-Gg: AZFdTZcSS+38/KlHtOCUNbToVaTCJwXsq6CoTTqC/rkbS0OrUyufQPA36bssJibrbIN
	HpJOIUQmXnUnLbwEUzlECQJEElUE8x1TFHT8YP6+Pyu0+6+VDk0jUggNuub1B/mkHlsDVQIxkSC
	/zXDBRPn1l8/APVMyxdjomdgpwPHlKJAy19ebpscMqxMe7fv1GT6vdG48rr2thhpysMRW/Cmwl6
	o1g/zAkrRfaaInQiUbyQLrLzEPM15VmJSHg8G2EbnjcTab1jfFFuR40fv/EVGh/630+W/CI9I+w
	sg+80/4jYSnv8/mj622dmey4GBknYnpmKPq/4gZsPLqyuggEFHW6EuHM9I3RX7VD7qALjJjWzzQ
	3y+rQXfPiz29gmsgJPOAt3FGaV/Di/iOnV4v1Ku/rl1VhrmqXWHtHedS8o7tGUArGaDymPG6d0V
	VKMfyuvRJzsS9mPT2Gjdn2yHvi9CDqkVhVnHnGmw5OqkJ78CP6Z+c0d1W/0diADmX2+dz6pMey6
	H1zWXehDdmi6jENvDmjrzHsp/cMdWtv6qBUe+NEE6H3a3GS3YRTqIt37JDgCshD/hzo5o1ytoNb
	n0aFtKAk3PLbAsN6snvn/glvoL20/mM7YutWq6KphiAWrazUQGBzotTI9uY=
X-Received: by 2002:a17:90b:3852:b0:3b9:c166:5ca4 with SMTP id 98e67ed59e1d1-3bbbb7b7042mr15526081a91.44.1798390791505;
        Sun, 27 Dec 2026 08:59:51 -0800 (PST)
Received: from arch ([2401:4900:1f3d:dd39:ece9:338e:8217:b18b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm21026093a91.6.2026.12.27.08.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:59:51 -0800 (PST)
From: Raunak Singh <raunak1234singh827@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Raunak Singh <raunak1234singh827@gmail.com>
Subject: [PATCH v2] ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx
Date: Sun, 27 Dec 2026 22:29:41 +0530
Message-ID: <20261227165941.197050-1-raunak1234singh827@gmail.com>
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

Enable internal mic on HP Laptop 15-fc1xxx.

Signed-off-by: Raunak Singh <raunak1234singh827@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 13703f6fc..d8ca6bea0 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -80,6 +80,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc0xxx"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc1xxx"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.56.1


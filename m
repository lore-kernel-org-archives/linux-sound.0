Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876946;
	b=0BMODmqGNzz2uwBSgRaX9BclEtEj8UMtfZnMdl3ffgx0FgXvjisc505HhUY0jBAEinnb
	 7mC9LG/GrNTh4gGOUr/wTxmnNKV8W+nAi/AnGFMiGed2yp7cSfets41VbR+iSrzBS6j74
	 xUHVWPgYMoO8dGjxxQqg4EkFyXPNkTOUf6Zct2Gj5YI8RBqdFNzEqXOLyEXRkVk3XODsJ
	 U7VambxLHDwJQ+5bBL+cBkudjOgOa/uYQ6weq08lBGbyDFUPkpqn/nEEg42wLD7RDUNyy
	 lS+1KeVUWkblHzw+YD/ow+2R0Fi/KnZ9F2VO8+SC4lEchGFqzTIn276clqX6hVbkRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xtb4OXSDhKRU6G/RH3UImOWCCDgQ41SFYJHBIZjfHR0=;
	b=vkf3tUlhF4TjzoTlgBt9YDfPUFYlbLsMRHTn9ebCYMlnTv8lxhA1Ex+v5a8fYyXNX73L
	 eW00B213Xg4FY+ebHCadApKljQfhsPOHaO2e4eEXI+nBVV4fmRM++JTuTh1J1NmX4SBVi
	 bdLHD6bKucBGnUzp11CnO9hxs8cQ4jBNmhQrmP1sh8LuaVLeZoa9qOEXMdI3TnURv3xJG
	 Y7SJ7AL/bb2UWC4zyCyBLEojMW1BbCKUDnCAJk7oe8zyA5+yJzdJEZtWuAz8X7ke05Ibh
	 lrHBLl1WhE4vr6Fh12rAcS4CbwY8eZnhuY7l38slTHlrz/KYRm/H1QTmbFMfkXRq+Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D3/Oj8Lt";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252B7606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 04:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 252B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3/Oj8Lt
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso291688eec.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 20:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796876945; x=1797481745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xtb4OXSDhKRU6G/RH3UImOWCCDgQ41SFYJHBIZjfHR0=;
        b=D3/Oj8LtAgAzsSAXH5c6kflWWLeTQjsUWBviY+jJdD919ffYgiZHND9UsQphtCng9l
         xnvKyI8yzYq2O+RUXfrf3uIN5Ku5OJFfLm1IScGvzHhg1n7jRBVbNNiFNBmvSDLo0Os/
         BCxTqVDQwHcfkvhkHeEqLyfwXv0k+MOfY8MIgrfSSUTiOQS4xzhehtQUl1anRS+zIQM9
         ghUDfjpEgIZS5lvyUhy0Cv/KlozTJA6wSrKvRxq/7FLqG3DUGyHdl9GKo2sEOyztMoEO
         EvAr7bBfspGXv6PFR+C6NSLL7KTWUrIeYyAijUzc4tpdknvQtdNuzwjJhpINoGZwclLj
         E5Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876945; x=1797481745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtb4OXSDhKRU6G/RH3UImOWCCDgQ41SFYJHBIZjfHR0=;
        b=ci9AbeH9bcYw3QLBgvJ73JLV9ZfrvO3Em8G1rG8OXJLK9Y/niZoDDwGSzKYvBsicdN
         tPKD7ibL9s9mfpCNSOFNBH50SQQYbkv1Tj2HzPfSW03WUP36xh+2I8UQ98tAgwsqopYN
         uWrH3n2XWD+KwtMneHEO2EPKKIEEUJh8l3UpUrkGyW/ZFBSbObvXxPXWhQ1pRdjtfaP0
         kzEQtDPUFYinJSKWMuP0b2MyDAu4d4uZepoLmeUB2/99HewRQILvQM/bUpiDRuDHqaQt
         AXUYClrFeILKbu5+dfif3cZ+Wt0YTjstWKpLoFQLE1eQEX6IACSo18MDN9i4yOkNjK13
         f1HQ==
X-Gm-Message-State: AB4q+uEXzzL/WP5h/HwiPUqABhyXV3uphkF8u8h2MHlOKIJgZdZl6XWT
	WMXME/QOdXoFIXXqx2qNPLMTaXya8Pnvs93xA3PWOXapqz/tgbUl/3sWlCXPwA==
X-Gm-Gg: AZFdTZc+9MFEnGJckTkCEGENA1T0bukWHv+oJPVIau9Iu99xGRwLW/qeHKww7EUc6UP
	zJQi/YSePoKNZapk5g8bLOwheR+cxsv+Mqwjmoiqw+5yxRW6bzjIthQgqKc46zgh9nI3K0YpNUC
	kASImpca9QzJa76pnkOmC+0PsqZ9mBtNWcYoPzBmO7Zq0JNMlJiJNosE9Cx7z03oMmb/wV9up63
	gp2J2P452rXaFZZUojiH2sQGvWlNL6tUqP5cjDcsXjapjSvE4jlkAePBfC2Z0pxIelB0IjkEz1q
	KS6JUo4W7IxSlOJkm9SY+7RYARI6ApHaAj1j9eiaaHAobKGBfNXh4r2bQ6zSXbM2qFfHcUkIuzM
	Uy3zMWHL5HAMawv5/B97wcjOjZ4v8a+k6fpcecv1BLD2LKdfVNOmVOAyw+FkQZfTkeoyRy0ifIo
	p96pTJJmMYcwHnV2LoxYDI/w01a+fDGfRkbfmOdotbKxMtqONdCbNyzkFPlRo69QE8ai0GDPgpY
	Hs3Li3+ix5x6tLcYaPNGeElS0ZcDeGMxv7hEJ5HLNyiZFpVodpZf2DWqcqeoLBv1/DvmftxlkPE
	QQeB0Nsx+8RVRA4uXTOjRWxiCNpMTAoPOcS0ZATsWwr7n19POUGof41FItriO71GfsDikaYf+pb
	DefswUZw1W164lRg+HMdHy08TPWcJ4A==
X-Received: by 2002:a05:693c:69c5:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389bc40ca7fmr4153149eec.39.1796876944994;
        Wed, 09 Dec 2026 20:29:04 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm15505929eec.5.2026.12.09.20.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:29:04 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: linux-sound@vger.kernel.org
Cc: broonie@kernel.org,
	derekjohn.clark@gmail.com,
	kernel@lists.opengamingcollective.org,
	lgirdwood@gmail.com,
	perex@perex.cz,
	pgriffais@valvesoftware.com,
	superm1@kernel.org,
	tiwai@suse.com,
	venkataprasad.potturu@amd.com,
	Vijendar.Mukunda@amd.com
Subject: [PATCH] ASoC: amd: acp-config: Add DMI override for MSI Claw A8 BZ2EM
Date: Wed,  9 Dec 2026 20:28:59 -0800
Message-ID: <20261210042859.3745064-1-derekjohn.clark@gmail.com>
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

This SKU's BIOS provides no acp-audio-config-flag property, so the
config flag falls back to FLAG_AMD_LEGACY_ONLY_DMIC and no driver
claims the ACP PCI device. Add the override so it is forced to zero.

Signed-off-by: "Derek J. Clark" <derekjohn.clark@gmail.com>
---
 sound/soc/amd/acp-config.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
index d98b0c16a589..74606efa4cf0 100644
--- a/sound/soc/amd/acp-config.c
+++ b/sound/soc/amd/acp-config.c
@@ -188,6 +188,13 @@ static const struct dmi_system_id acp70_acpi_flag_override_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "16U55U"),
 		},
 	},
+	{
+		/* MSI Claw A8 BZ2EM (Strix Point, ACP 7.0) */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Claw A8 BZ2EM"),
+		},
+	},
 	{}
 };
 
-- 
2.56.1


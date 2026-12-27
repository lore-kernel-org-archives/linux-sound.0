Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385217;
	b=yIvzvEGqLuaXDnzEx+Reb1Gk+Mi5Tn+Csphm2BRlhri1SWamQ1gwpP0/F4HdDtAs5xka
	 j2BqF53XTxH3EEswarBeB8cGXN8v4S6EeDgqPU6AJoCt6lXHfAn38Hnzb/oHSNtTwv/WR
	 cecdNIo9+pTaes2h62FCn5guFEAO6sdSor/kGSj+ucLcZsEAYKf1AGkw5UFLNw99WBfx6
	 AXwfFHt4N5ZslJp9ytsNXUSD00A8IJqUDgv1rE+vEkvaRl+0E62vYoBIjW/qZdPMkjXvx
	 YlcuBgIThKMmskY/5bpXjpY0ngCnp9KvPe/a03kZlL4VVYSF+aQyO/ZDnpPCzy/exUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tpjsnmSo/Scwo0wDFdOzZ6A1Gj1lo5wJp344L8K5af0=;
	b=0quFoVUET5IaZ+91jT7XcDFpaQRikvupyT5UYGXljUPTnittot+uXiSkY1WWL6BARirj
	 PuygGDaLgb0NOLbMYjdopbONaRGA9IXW/NAeEqDKe2qIU9+jxX3A3bOhs3tzgk2ACFqEi
	 +cSemafoIAQNuiMFiyR5n9jLRdXGCXqKoNg4Tjl8FzaZjRCHmml+9a8Gbc+OfVoatXhQB
	 c1J4O+xL3Iz+W6QTrqfo2xTZVJtVaU9UvRnEjv5eewxIH2RAiEntl/BrNoZlJY7x+9Oe0
	 Rx/SQIN5WW6Q1KwWhuHOw90roo+pRALIfl87nBGbZ40/lmB2ACnRy2qCl8c6LmZYMJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHsz8++P;
	arc=none smtp.remote-ip=74.125.225.71
Received: from mail-wr2-f7.google.com (mail-wr2-f7.google.com [74.125.225.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96695606A337
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 15:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96695606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHsz8++P
Received: by mail-wr2-f7.google.com with SMTP id ffacd0b85a97d-4efa41fde77so879595f8f.0
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 07:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385215; x=1798990015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpjsnmSo/Scwo0wDFdOzZ6A1Gj1lo5wJp344L8K5af0=;
        b=tHsz8++P3wMMCCk5PqZbkNVQVddJK6FE25hzGs1bg3xmjLBU0QeN+V1eG074LPeZVG
         MgaLJVgJk1kj6jObMyDNqSyO/x0k2geCW/zc5GbED+2VcPpcC6S0IP102Z8Xsx5cVIoc
         PQ5bVvZa9C7zL1MZMZaG9L0UHk3EeSO1Xviij6++wGD5JxA2mIVRYAc3aBA+jVbdLIPa
         T40XocERTF5IUbX16AjRsBbYZUGm7j2MfS+ITTJYhxknFanuclKvbY1LyPgu5GZ3IM5z
         7gLNy+v406JuiuWsp1mcSe92ohM/eGgDvTu/i7RwLD660hmAP9bgGwIWC3fmy5l9UWKd
         H0vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385215; x=1798990015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tpjsnmSo/Scwo0wDFdOzZ6A1Gj1lo5wJp344L8K5af0=;
        b=Y0XFXR4bCav083qaltXBD6nDoJ8yQLy4aHO0ipCBUjaqm7YUERr/2MxeF0Xt9p2qZv
         dinGvVXgm9le/N1rtmF5bRdOKe+NDby5pK0/W2+JkQVp98987DUVQiNV27FRarYWuJ+w
         BV5XeuSS3zYi6252TA6IbcxJSjtrLNBheQ1icHan4FHtNYsGBanUYXbc93V/lEOJcvba
         bFGm19VjZWeq5rnuimvkHdDVBe9KCb9khszIeOYPL7y/1GhQ1gDgAnUzMPzsisYzxE90
         Xvbunc1iZ9lJTBGMAnQcVbPpPEYW+sqsIi1+QJyO5DGTO3QDA3McZF2ESK1jtG/dbLAH
         wTbQ==
X-Forwarded-Encrypted: i=1; AL+hErGGZKV+D72Q+8SJDIf7JwVjTG29vPTLsH8hGPiO9kVYCY0uiootsLLlSdNCtKF3BvvwzHQWQWSxaEt9sA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHGgHumne8z8zRNWjsxC4Huw5zFc6ogN46Z4vpP/JQMssUMaUvP
	BOaInw6tGhqt6s7x+jvXHTuTdXT0Jx8ROGy8D6DvYBNzf3X4h0IezGjQ
X-Gm-Gg: AZFdTZeYI9QrRST3VDuWyDZPP6m211g1BBRtTQwXV6pfr3KPnclROYvUnJqAcKXvKvi
	TCaDhHhatxHYZ+NOmlbqPTDavSp5Exdqdkq3TYY10hw9yphsyoxm4jqEJLFRQtLHfS+3MFQOG7t
	H/Hz6A7fqIiklAb/Jqv9AloGChOJBT/LZRux6a0uw0KWTXxXgnldPHhUs/3mWRAwCQbrTuMg0DT
	dVYk+LKrbaWR+885KTYjcHDYjI3QoLRo/xlJ2TME96/xMZqrZ9Cf/B/S1cBwbjOQJEquzgKXhUl
	NPd3d6qI2V40mNGNf6kVPBH+L8D6Df61t/aLMDwooePAx8Mp5PRpuzQEsaKIsLDGKJq4h2UxqnD
	DBtZMm7QXytvEFfKLTl/vtWEua4Y6LdgL6OBHe7bdJ1d2gnKgFo/RFhHnoRlsIJylxjUpEr5AGh
	TXxJi0BZcxPznrJRgly5H81fMccFE9YcP+xmAGFf+ihF1CahX8fMaBof5wXVTIkZwSLJPlLd0k/
	omRhwTGxBdxT7LLUqUm6Uiv20VAC9KHXfAUgU2FoP+znSx6x6uFMtWv6NSWSQ8IdmASmNKn4Pnr
	ETyaNGPrcNUk10BuhWRnlcA4TxTNZDz6OO1OuXEcr/P+m5loHkEfwUF9QuCGepqzBXdDEG/B+cs
	4ERCqxw2k8oOGpzm7muV8/y8PmMwNGdU1yw==
X-Received: by 2002:a05:6000:4283:b0:4ed:35eb:5722 with SMTP id ffacd0b85a97d-4effb796fdamr26093322f8f.2.1798385214946;
        Sun, 27 Dec 2026 07:26:54 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm34255060f8f.15.2026.12.27.07.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:26:54 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH 3/3] ASoC: codecs: ES8389: write one register at a time
Date: Sun, 27 Dec 2026 17:26:31 +0200
Message-ID: <20261227152631.2812750-4-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227152631.2812750-1-alex092lap@gmail.com>
References: <20261227152631.2812750-1-alex092lap@gmail.com>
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

The maple tree register cache combines adjacent registers into one bulk
write when it is synced. The ES8389 does not acknowledge a second data
byte, so the sync on resume stops at the first such group and the
component fails to resume:

  es8389 3-0010: ASoC error (-6): at snd_soc_component_resume()

An I2C trace shows the volume registers 0x26 to 0x29 sent in one message,
which ends with -ENXIO, while all the single writes before it succeed.

Tell regmap to split bulk writes.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, with suspend-to-idle: resume no longer reports an error.

Fixes: 0319c26889f7 ("ASoC: codecs: add support for ES8389")
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01GpFr6nreDQmHMzB3E6iQA4
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index d5ade43bcaad..2dfcae57c73b 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1135,6 +1135,9 @@ static const struct regmap_config es8389_regmap = {
 	.reg_bits = 8,
 	.val_bits = 8,
 
+	/* No address auto-increment: a second data byte is not acknowledged. */
+	.use_single_write = true,
+
 	.max_register = ES8389_MAX_REGISTER,
 
 	.volatile_reg = es8389_volatile_register,
-- 
2.56.1


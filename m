Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728348;
	b=zgRb4E7NiqWIsx8ltdR7E/WlSZXTNGwUqYeyRDYPXR5LtLiB1njUYiK2zu9ZEyUzj+4b
	 C4SDhj454lNxBLNzYzXkD7wTgZ5pwRn+eia5dVa75wqa1bfvTWqh0WjKxj0fUKwiqYjqU
	 BByNsyXMaMLLkfiBXMAXPMilwOogqvE+s7qeMcEnNQtd9G2yUVFdUHzI4+/octLJZspal
	 ttsnCd8M+vIzfnaqa5jLkjSG4Y3haurhS48BNk39aK4/1cgPTyxadlhGWCrfnnYoVLA1u
	 PrkAObny+6Ube5kE3bEFy5SXPVvQ2Ps+ZP7s5BRfxS/mM3DDX6hTbzn2CKnt39F/t5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
	b=uGn2istk48jvnVbwcrlC4+tUZw5dNROlbdEzgpKv9ZhdEuWekUTVfrsCmKR9lXrQdal6
	 o/yySbWpIKqJe03VWVygqOvd6xJO60qMmRrdnoUFqULFv1X/CoKBvVCE/Q7l9fifl++v+
	 z/+o1Pp/THk5XuTiE1K1iEPbQTOoj6snI1e8pH0oeg0lXY+hVpWiN2RlzkG9atl1BOwze
	 kanh0j4arUmVuNbgSTTch1bkPtWRHBd3GjE4Z/DNcMu930hOAV4im3AnXvUapTn/9pUDN
	 DP6mG0Vg4h/XRSsZpx7YItMD46sIycW8iClksTTG4RbY/XoSMRefn0uqbKX+NcL4KiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cIkhhjZc;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AF7606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13AF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cIkhhjZc
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0481b35c9so30269075ad.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728347; x=1797333147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=cIkhhjZc6XCC0rhXQ4Hi5eihB4AOfnEKIfON8E6xZfj4jdwW3AwvarEZaPFLSaaACb
         agyRl0thsgBfUivAIh1TZ2BzhTzL27jgQ0hWhX72AwnKB6E1L8KwzTX+8/V4rArIIBpd
         lvtRcDx6AQyKgvpQDDe0DG7Es6vCmOX0dThmAsPXzJXj8lSQqwDaR4fU/UuuDVWpLtId
         ZCke+Dn8H92N2iexMTtyVGrLNL0JPitqffh6oeXsQLp3j+ePTz6zUJfKt/koJgV8Bi+k
         J3Ia/ZknPdgyXy23wiSR1ryGftvWDhiRA8VB8cJiJoMcOFDw1gx9BKzNX8EmtiwBOtte
         6EOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728347; x=1797333147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=BMsyWUmo1/O/s/zzo2lBPPgh8TL9jw4LlHGWXaJbRY80WILr7yJtyzKKIHAwKQNSXa
         rbtgcX1ZTL6WGm++KBOHbyK3VFxSPhZCAqOPmO6m/xtq2J7GbiQOehMMufukMhTY0GJX
         4H51m75Dur7Cx0oJ6+Ns3IxgqMTlkl86YJpmrnyVAduJOYUIBEyJ718ksAGTaq6fGr5O
         sxdF5/KVoamXyie266wtNn0j7MnuktTIY1iy++jLFyRTF4TQsA+0wPbndLv+DqJl+Qsm
         N4oZhyhmn0wExGOxMkszPQwC8HNsJ91KvWkGXmMv4AlPIDOXqRzl+OcTtEhncawwN0ZA
         R6cQ==
X-Forwarded-Encrypted: i=1; AL+hErE/rRYIkG4xKS5dUzzVbr2/kdXE2oV+nNrBwim46gPVsjkNMOt1HhwL3SOgyLrkuMRT2PJ+mlsMuE6tNQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmUwCVrNTE2E2Phvpc7Sc+B6iW1fDTWCKUW2fH69+kWB+Lm/fo
	17Vh66JavEpQSuCd+7EMAs0bIu+qaICswK4HbnjJRRtLrMk2YtYUpoqP
X-Gm-Gg: AZFdTZdlXBMWWLFG4hVxOdBrXX0rzyGHj3Ni6C40VW8pXk624lQAgE6ckU6VN7jcUOf
	JSRYOrQOLQyJyJddZQdza2BEDn/3X4chhS+ZW6B0gppyNnhVxiHXqKk/dHAkgThaNZaoscEHSR6
	QG+ubZndV1fNTAJWU7GHSPHDKr+MOBS+0DlANzD7EfCcIToDxVqHV5y+Rl/2LP/H2eP+tW3R72n
	FXv7+49ARJXWcjjvz5HHy8D3jAyAb2sb5STwjbu4e0fq6VRSptKnNr5Phxbkm7a23eUHyd5yen5
	Rq5cmyVuzIG7XOMl0ntVFleNepLmX1dqksZokJdZhifSnaPNO8J5UCoyKAUeldwmUa/haNS2q6b
	a8OLaERws20ODr3l0KC6PDeUx3vXDeGkhVIfemAR6sHi+Rgm8y8HCHB6cZuXW0ZH14VHPfpm3pc
	tlfNzIo29pmFKdAH/EZ8LqS1fP9x3/6SNV359Yj3wgcmirUmw2liU8Z/Eslq8DWt6u2vku1oG5k
	/PKFOOCbRNTRlIE1k3oQ+aCHTv9EuzfXVTaE+fHM16oytDx4mzu1+HPmfESAPnmyLm6n+/2FiXg
	8/fLg9EmRZL5PJbUGgkoMOS1PMCfPzBpdd54R+enVKNYZOEHm53brsv6JNqHdwVqKXUDBlxbSCL
	Le4Crgc97j6yrY2tqvB+An9L8LUigtbFFebWo8PWLsHC7
X-Received: by 2002:a17:90b:4d8a:b0:3b5:cf2c:bec with SMTP id 98e67ed59e1d1-3b5e0639774mr7510569a91.44.1796728347303;
        Tue, 08 Dec 2026 03:12:27 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:27 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/6] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
Date: Tue,  8 Dec 2026 18:12:03 +0700
Message-ID: <20261208111208.58926-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111208.58926-1-phucduc.bui@gmail.com>
References: <20261208111208.58926-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

The probe function explicitly enables regmap cache-only mode after
pm_runtime_put_sync(), but cache-only mode is only disabled again in
fsl_micfil_runtime_resume().

With CONFIG_PM=n, fsl_micfil_runtime_resume() is called only once,
manually in probe, and never again afterwards. The regmap therefore
stays in cache-only mode and all register writes never reach the
hardware.

The explicit call is redundant when runtime PM is enabled, as
fsl_micfil_runtime_suspend() already enables cache-only mode. Remove
it so that the regmap stays writable with CONFIG_PM=n.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.

 sound/soc/fsl/fsl_micfil.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 588b3b8b68c5..00711900b2c1 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1658,8 +1658,6 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -ENOSYS)
 		goto err_pm_get_sync;
 
-	regcache_cache_only(micfil->regmap, true);
-
 	/*
 	 * Register platform component before registering cpu dai for there
 	 * is not defer probe for platform component in snd_soc_add_pcm_runtime().
-- 
2.43.0


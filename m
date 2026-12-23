Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005891;
	b=SV46+jEcWuaDPYPoVfagl2yy52xjmMT97Y6Pa2v0LhD5ktWgjsB1eH/6vUW419eYUFbA
	 a6cVx6KhknN/RwHc6WbkiK6XRQ35ofGrizuOjtmZCXTO5OUaVjtqtrepZvvwXq3ELHHmJ
	 FmnlG21ZZQCaPyld/x6bO9MsAVfedLyExvijehkM/D9gQlmEuQq7vXQClHFws9PYWWidi
	 TpsOqxhId9pV8dxv0+vYL25/7h+vS2whzXVWYWTM66rQlOQXLExbOpajh6jVH7oecj9/6
	 S6F38gUKf62VD2X6bAHo8i9uyEw7ii0szayRaMMOXasoavESwKBP8AjFSF4+OTS8YNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OU7Q1IkLvH0shzheLgaPrKe3jwHCqcF/7QeTyJtSl4E=;
	b=FwQAk7QcQxMRfA34aV7HN/CyVqJzxBRPTx5EHXSTPurfqnqrz5GxxlKq6s5+FHlGZ4Kc
	 g5I22pzqB+F3fcDieqQK8UGQkAlWAj8dJa2qNTsUaUFwvLXY/v6NFceOU3/gIUDGnhtZ0
	 BQjBmJfUP5AopTSXNdn90F6q3ru8ZVRP+8il9coBJRzMLpLx7zVT5E6HdehzMSS2wi7iA
	 +ce9DSuTXAJ8lBwSOwZ7B37cUVHEIqVQqt4EOAwe0HgnsERDJL2KQS1IaUgj/bYw0dh0C
	 y8095v0vLguxmKU4qHY9nd19FVNbj4hQDR8CbKs0bYkfR0NTTIvABlY6ijsRh6KJMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wCC9EpW/";
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0907A606A682
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 06:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0907A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCC9EpW/
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6e560e00a86so858543eaf.1
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 22:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005890; x=1798610690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OU7Q1IkLvH0shzheLgaPrKe3jwHCqcF/7QeTyJtSl4E=;
        b=wCC9EpW/ZB7TkycUBegNVZht6ksztnV6RKn/wwuTuewat0eJJTEEHw9IWvoljUrfJz
         tNExmO40kt0oxDLGA6Xg0VNxVsc0aTicZUU2FlhIOsf3I6gjWvpvM96o+n/O9z3nv9mT
         msV0cDEvlkq5szwsnkRiq9pf6N2ER9fGfZWremXSueeyunj10aM8jnUlWvdmci7zTVGL
         3s4iN7g6AlXr/H5kl6oIWd0TAvNbddfbHjlP1wSCkeThvikHu8sARJfqobeA3e+rrRvz
         Hnx1rJxQXK6p+7ql48E1IwNLYdcfBJEptu5tUb0tvxIHvMEJX9+70FiGQqwuYOYvBdl5
         PeeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005890; x=1798610690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OU7Q1IkLvH0shzheLgaPrKe3jwHCqcF/7QeTyJtSl4E=;
        b=BfPdjwuvfVSnj5JJVSIIcDeX667YiF+jLlKSo2JRS5Br71CoUgrPYdVphPSt2A1C2t
         H5vafFPqeoZLnY/waazRXEOxU3DCIGe9mp5cD2H0QDM5IuhztP2qd7Y6AGQ75GZNLGTW
         HFji7B4GKOz3YBwmoXiyEOHrsoNBeDS5Uecv5nQNsj1P4uZIp9nfXM3G7dYf5cNuYNEa
         Q3M3ibQEyB2mECkR/mzrGBbUMBivXBPw1zMqE2Ov7dI2aqlqkVwAAGowFjocxTKRPJY3
         jMJrQiz5lo2E9/3QtLSjxUxsqGBWhnB0lnc3Ph/3mXiFcILbn9SlT3N4ge77jl5+4kSI
         hRnQ==
X-Forwarded-Encrypted: i=1; AL+hErGR0+JfXnaS1//gWRY0wHLo4C/b48cm+nah3SvaBS8dY2i7Heq5ASBfcDM/tscxuguXsj/YGL3HRfTrog==@vger.kernel.org
X-Gm-Message-State: AB4q+uEWnI7qtqiVvGzbrbTTLwMx5pdyVi8Mr/SoojapJIMoTHWn06gD
	v3/oe4YCRasJ+8zJhw4iozqZiliQO7TQbCNUJTA4BjulGsNe5TmvWwHY
X-Gm-Gg: AZFdTZeV68uuBP6r5y4xLp8+tdLeuvbBktd9Ol6fxcymrApkyoTEcQdxrSZM/IcDvTS
	6Sm3gGTwqNLCRDvkDegob7TrJeSVbpUb6b8jonWx/ScXtEUW7VRlxM61B2C3gTpp60PeyoiNEA1
	yvcvmL556LdOzuAtdXHn6555gnxY+u7zZLct7e8opp2Wu8ge7pePBQodrdp/YkbuAuRgbz1aRdS
	2E+DrKGeK7MmR54et9XOJhBUQU59WKIFe3w5Dw7rtSb7lYf/VPwxr8dAFM20sDlZuMhDupGM5fK
	BWvcq9NYCTtvsnp9KrHzMsLDQFC/BJgXuEyArtIaqKhCo70Bx98t6zPFlBFYW/NukmCwdlvoFWW
	CvkPtTjzEydv3NpJtdZomDezJV2rd8yS5+ZLFZULbTQ5Etm2XQ0XkdJbddgu5EEaB2lW2CQOWiU
	FeDg03rRK1kpRr1yQGT1gbv7vE1zAYdHyzQIhkHHV29oXJBEHewfC5rxNZsq1VQCvH9xSNb8yW8
	bZHIX5wyky6Ot0lCsZZr1xjR+BCEFkaWMwAk8VIKe8OXJ0UsI/sd8+Bxgfn0qLl+AYS1V73NY3v
	VpjY9hxp+aD03adu+9ss7N+8HkxwahN9sadev/8b+R6sIwtQzxtouW097Nl4lhSgZiXPf30zmQW
	6rdHPo1yskfO13DArnHA5WOxifSbQX5fqeDXK7jQbkycEb+ZjukGGfzfBSzcaBk5uHlxzO1JZr3
	I/QVknpl/SYBeQ
X-Received: by 2002:a05:6808:bce:b0:587:a8d9:c7d4 with SMTP id 5614622812f47-589a3ea4799mr3274144b6e.10.1798005889939;
        Tue, 22 Dec 2026 22:04:49 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/3] ALSA: hda: cix-ipbloq: Free the codecs before the controller
Date: Wed, 23 Dec 2026 06:04:19 +0000
Message-ID: <20261223060443.2802765-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223060443.2802765-5-oss.patchbox@gmail.com>
References: <20261223060443.2802765-5-oss.patchbox@gmail.com>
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

The driver's remove and probe error paths free the controller before
snd_card_free() unregisters the codecs. Codec teardown can still send
verbs through the controller after its CORB/RIRB buffers are freed.

Let snd_card_free() release the controller along with the codecs. It
frees the low-level device after the codec devices.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..accab933f4b2 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -284,23 +284,21 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	err = pm_runtime_resume_and_get(hda->dev);
 	if (err < 0) {
 		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_device;
+		goto out_free_card;
 	}
 
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_device;
+		goto out_free_card;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_device;
+		goto out_free_card;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
-out_free_device:
-	snd_device_free(card, chip);
 out_free_card:
 	snd_card_free(card);
 
@@ -310,9 +308,7 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 static void cix_ipbloq_hda_remove(struct platform_device *pdev)
 {
 	struct snd_card *card = dev_get_drvdata(&pdev->dev);
-	struct azx *chip = card->private_data;
 
-	snd_device_free(card, chip);
 	snd_card_free(card);
 
 	pm_runtime_disable(&pdev->dev);
-- 
2.56.1


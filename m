Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651672;
	b=XVSjKL8SYx2Fb1rJp6kdsoxawQhTqKdvYGsnwmn++Ll/jmZf9IDxRXvHdKFnsy/iLafe
	 /RNFU14G+qm16Nw5ijXP4G5UH+XX1cHfLyg/usQ7uvDL2KQ5KIJXZJtV+9gQoyqDGMilV
	 uaCzqMdXjbKAMU72g5PlGSzg/XxxJR76SVQnAqcCnAr7SLnPmuSGjeK2hedFLIiIDWU6J
	 NTrr9CnB0IEuFtvc93MIuDzXrWbGxbr2S4Dsw/7mPqYkV8H7xgw5CD9wu0Glp4wxc2B+H
	 bGM5KK11KQfcRoPM42SxPBj20G4UWqA/HWMUkUtpL9CJvHsAIVw/FTYVSFxQWNoOI7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651672;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=L9PURNiuEEBUe6+sJUYWC6wRawRI3gRMVXvfOvFeqDY=;
	b=ccXHSQfQMiLdjHqFY22oG6GKHi4Op9ASBNdGnrQtlQUf6H8Ior6voWrW1ucJ+r+wUm5d
	 2xhC9AAw5+dmNtUE0ufgFfFPdA3mrj5YdD2dlToKUWoK493KS2Xt6+YcpF+SxeywlJTfP
	 UrRiCSyGdlP9gPhd76SWai6sK+e9Ze4R4tVQxg9QXMx5YH4euhFjeEBiMEhd+GtAJeMda
	 2wdDyxauFgMA+L4Q4w/JhQuvrZnTwIDNIsakFMA+oC7HJMJ/aj3Rriw2P2/sPfs6ql+uW
	 LYF92oGqEsDPrjZhiwKzRWbscqgimZYGKXXGe/nSfHR0/sixopgN7gkf4cEMcpHDhpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwTblwCF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5A0606A697;
	Mon,  7 Dec 2026 13:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwTblwCF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796651672;
	b=vz2bSH3p8JTmwjTAX3YjKR4XeRJHMv2oF8sWcga3o8DwlMRS5gX1Qvzhe5IZ7UmLWQgx
	 mT6dNQSCNqRvTo11+G4ZPyquVGPHpoSnckTMJwqgqleZ762TgI0IiGQYRwCSJFa46Cq06
	 /mwwVH3W/X3S/rBAuZpJtIfkF+N9o18uYZOUX5rVkRdF9Oovtg+Uiri5gKRA/8wj7hc55
	 33BQixUcpm25u0f6rFckgUIzwAW5X3895sL+X2GItxPo9JWJnLWN+98itPNUjzXqCZhKJ
	 rlQqyDdeH3OR5VyjYrpH+C37DkO8+j6x0g60iIon6NSofglezTdvuiY1d1NE3SslkUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796651672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=L9PURNiuEEBUe6+sJUYWC6wRawRI3gRMVXvfOvFeqDY=;
	b=XchajeIdvKv0Sstb9Ht/GR9/mpjgNzLHYQmD1XFfh24cDjCxvvyWeDKN3uXdPbnzWKZv
	 NuEm1suO1opuEGAoEMsDjH+yNIMr4HKDnxuouyuq6xTNoFwQCeTft7Axdj/mA4XUcBbzx
	 Mj6HRzG52yrMRujnbA9Jq5pwVJakRfe5C5ZEXnN1BN3RzmInuU/L+r8cbuqGkiQ1Fx0VA
	 ng//fgZKwbmQHvoK/5JtlhAHlvDB0F6E+1u0peO9w0h3fmaOluq6g8lZO4R3YDnxrgnK5
	 REQcaLjKXQS+Q1NaZLSiUxUcyfTvTbsZ3TpOfJEsLR/eoV0D5Xhn3Hhulf+gHhIhnRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A62831F00A12;
	Mon,  7 Dec 2026 13:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651672;
	bh=L9PURNiuEEBUe6+sJUYWC6wRawRI3gRMVXvfOvFeqDY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DwTblwCFqWJeWMOTAO6UYnPfthcHr4FZQ44ovMhjKaohzas65t3VQ921+zkhYhwrD
	 O83ebTpszq1YUApuwM5VuHE92h28kljot2kcZmAXPjHd1jiUcIXfwnGGdIHPmQpcwJ
	 rZvo4oinFk9VRA+smsKaLLI1jFXNWssdQBo4K41dxANju1fINx7JmJ5/VAGLxDcFtZ
	 Ymg2lad66mHtQ/Pbpzf9brMIuI2QThPLrtyPh7g3w5gOYpzOjoNLLewGGFi1kQz6ix
	 SDqmc1ba83nEPJyHQCq7Dgs7Xcq7kAMR/Y75aF3Qck4Khy0069CrWTE0tZDmU7cvMX
	 EgBRsYMb9mMvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31B8850D4B;
	Mon,  7 Dec 2026 13:54:30 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 13:54:28 +0000
Subject: [PATCH v2 1/2] ASoC: arizona-jack: Finish HPDET and reset state
 when disabling jack detection
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-arizona-jack-remove-v2-1-1b6e02205b07@gmail.com>
References: <20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com>
In-Reply-To: <20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com>
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: ckeepax@opensource.cirrus.com, perex@perex.cz, 
 patches@opensource.cirrus.com, linux-kernel@vger.kernel.org, 
 linux-sound@vger.kernel.org, hansg@kernel.org, tiwai@suse.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796651668; l=2926;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=TS+47Zb/AJsPIHPqi5Xco3R2kUPk4U6UxN40Ez4cmXU=;
 b=Ww0yNT4Rmw2p51FGMqI/10T/9t5Xi14HcU3/zgDiMDzg3ds0jm5BOc+gY20PVkt+kA0SO2byc
 6y43gPFzKwqC0vGy5YAA/qAIl7OyIAQ1HFdUZMqQt1hwN6QH9LenlU5
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

arizona_jack_disable_jack_detect() frees the jack interrupts and cancels
the detection works, but leaves two things behind.

If a headphone measurement is running, arizona_hpdet_irq() would end it:
it clears the HP clamp and drops the runtime PM reference taken by
arizona_identify_headphone(). With the HPDET interrupt freed, neither
happens, so the clamp stays set and the PM reference is leaked.

The detection state is also kept. If jack detection is enabled again,
for example when the card is bound again, last_jackdet still holds the
old jack state, so arizona_jackdet() suppresses the first event as a
duplicate and an inserted jack is not reported. hpdet_done is still set,
so headphone detection is skipped.

Wait for a running measurement and undo its setup, as the jack removal
path in arizona_jackdet() also waits for it, and reset the detection
state to what arizona_jack_codec_dev_probe() sets up.

Sashiko pointed these out while reviewing v1 of the next patch.

Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on x86_64 (W=1, no new warnings). I don't have hardware
with these codecs.
---
 sound/soc/codecs/arizona-jack.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
index 6f2286eb7cbe..b06202a413a5 100644
--- a/sound/soc/codecs/arizona-jack.c
+++ b/sound/soc/codecs/arizona-jack.c
@@ -1416,6 +1416,20 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 	cancel_delayed_work_sync(&info->micd_detect_work);
 	cancel_delayed_work_sync(&info->micd_timeout_work);
 
+	/*
+	 * A headphone measurement can't be aborted, and the HPDET IRQ that
+	 * would finish it is gone now. Wait for it and undo its setup here.
+	 */
+	if (info->hpdet_active) {
+		arizona_hpdet_wait(info);
+		regmap_update_bits(arizona->regmap, ARIZONA_HEADPHONE_DETECT_1,
+				   ARIZONA_HP_IMPEDANCE_RANGE_MASK |
+				   ARIZONA_HP_POLL, 0);
+		arizona_extcon_hp_clamp(info, false);
+		pm_runtime_put_autosuspend(arizona->dev);
+		info->hpdet_active = false;
+	}
+
 	ret = regmap_update_bits_check(arizona->regmap, ARIZONA_MIC_DETECT_1,
 				       ARIZONA_MICD_ENA, 0,
 				       &change);
@@ -1434,6 +1448,13 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 	arizona_clk32k_disable(arizona);
 	info->jack = NULL;
 
+	/* Start from scratch if jack detection is enabled again */
+	info->last_jackdet = ~(ARIZONA_MICD_CLAMP_STS | ARIZONA_JD1_STS);
+	info->detecting = false;
+	info->mic = false;
+	info->jack_flips = 0;
+	info->hpdet_done = false;
+
 	return 0;
 }
 

-- 
2.34.1



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390620;
	b=fSRiMMAgKr+nX21lLhoHx/RjtXbskcHudYCeNlZQ8InBFVSJFleK0WlFO/aa9n2lGoKS
	 8WW686y0BFXuc1214MeOaXM/KxsGlfiKk4fL5Vjkd5qZLjpvJ+d2uD/d5xJIHIcLKdthb
	 KYb0czDkYjw82KOfzqd2jnBtluAttxUfpkweVAc8Uo3SlOD0vlgsiO+0DKIpq34oZtRHt
	 z0seyCPS+fs7IE8ELs3eEjC8XGUwFySbXX/EQgKF4wN8tjrU++9/JxpIelsRjwpd0A1oE
	 yFeaeKH1sclClvTjCgAb57m4dql/uRq5QWCIjkyNWXwaTzldGeE/dFFYjpr1J5PYmFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390620;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=4xjsCJ2oePPGUnDdSllTbUqaGXDgrLqV6slzeM7lJ+o=;
	b=uoSVi2LdW+OU8d4bgMV3ZIPSj4H+MnFbgShJhSvlbsGq8CaCp/6eBpsuUdo9z2Zijy6b
	 2EHY7YGBKGJhwZGTOK7lKVE1FQhXE19EwJ75HvaHfK0E6nS29bqt7Li5Gn/l0gg0tiSun
	 GLfXJZPZ6JA+S6ZOsLYeHgGNsnLydO+oVJt3NSDS7hARp3/bdjFITEy6g9iBgD9HCIaof
	 VwDWCEpKtQ2yMMTueO/gzflLwedAOpx6rzEVe8y/vO/PC5UYspS1fEiEloblWEralgb9q
	 pi9A4hG1jML5nvDj3HHoZDqOCSuSEhLN4uPc8p9ToOZOhbcr13XE/7vCdNTU/TeRLRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=slensky.com;
	spf=pass smtp.mailfrom=slensky.com;
	dkim=pass header.d=slensky.com header.i=@slensky.com header.a=rsa-sha256 header.s=MBO0001 header.b=YE7i76QD;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B20606A337
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B20606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=slensky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=slensky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=slensky.com header.i=@slensky.com header.a=rsa-sha256 header.s=MBO0001 header.b=YE7i76QD
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jpzS928ypzKnP9;
	Wed, 16 Dec 2026 04:10:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=slensky.com; s=MBO0001;
	t=1797390617;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=4xjsCJ2oePPGUnDdSllTbUqaGXDgrLqV6slzeM7lJ+o=;
	b=YE7i76QDmp0Rb4mcJJ6YbWHxl3hvl/eFnnsysOHOhcJsxgPOvVbAamix+4DcCz9ZU9BxM+
	jp3vFIWerysu24Vu8Ok8jSKBAAppwFQwgFtJ5Rzeql7HpNTSjmIHGzZwQKpjfFQO5fsswf
	L89fYV+0K4vW/Ote69LQmLGbgPE/4+9Mm5Ydgpd/EblpbnUggVYY9E1gs+UGlsrnBmDHL4
	8MmGFWRodmtNCpymwrwfcWygyIlccl6A/FopJjk6SL9vjehZxMntTTZm83MD2t6xzt2npL
	uCosSXybBHswXTZsdIG1V975Ts7jL3jaOlXyApcpNUOtuZXSKukcRSye/7OuKg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of linux@slensky.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=linux@slensky.com
From: Stephan Lensky <linux@slensky.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Kevin Cuperus <cuperus.kevin@hotmail.com>,
	Stephan Lensky <linux@slensky.com>,
	sashiko-bot@kernel.org
Subject: [PATCH] ALSA: hda: max98390: Record the global disable time after the write
Date: Tue, 15 Dec 2026 22:10:09 -0500
Message-ID: <20261216031009.613875-1-linux@slensky.com>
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
X-Rspamd-Queue-Id: 4jpzS928ypzKnP9

max98390_hda_set_global_enable() records global_disable_time before it
clears GLOBAL_EN. The I2C write can take a while, and that time is
subtracted from the 50 ms that max98390_hda_set_speaker_enable() waits
before it clears AMP_EN, so AMP_EN can clear too early.

Record the time after the write. Keep recording it when the write fails,
since the amplifier may have turned off anyway, and waiting the full
delay is the safe choice.

Fixes: b5c234bbfa23 ("ALSA: hda: Add MAX98390 side codec driver")
Reported-by: sashiko-bot@kernel.org
Closes: https://lore.kernel.org/sashiko-outbox-259858@kernel.org
Signed-off-by: Stephan Lensky <linux@slensky.com>
---
 sound/hda/codecs/side-codecs/max98390_hda.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/max98390_hda.c b/sound/hda/codecs/side-codecs/max98390_hda.c
index 2cf370367e95..913f9358b174 100644
--- a/sound/hda/codecs/side-codecs/max98390_hda.c
+++ b/sound/hda/codecs/side-codecs/max98390_hda.c
@@ -81,11 +81,14 @@ static const u32 max98390_hda_unity[MAX98390_HDA_BIQUAD_COEFS] = {
 
 static int max98390_hda_set_global_enable(struct max98390_hda_priv *priv, bool enable)
 {
+	int ret;
+
+	ret = regmap_write(priv->regmap, MAX98390_R23FF_GLOBAL_EN,
+			   enable ? MAX98390_GLOBAL_EN_MASK : 0);
 	if (!enable)
 		priv->global_disable_time = ktime_get();
 
-	return regmap_write(priv->regmap, MAX98390_R23FF_GLOBAL_EN,
-			    enable ? MAX98390_GLOBAL_EN_MASK : 0);
+	return ret;
 }
 
 static int max98390_hda_set_speaker_enable(struct max98390_hda_priv *priv, bool enable)

base-commit: e1e553fc1fb67532fe38c48aae9d80851b041b8a
-- 
2.56.1


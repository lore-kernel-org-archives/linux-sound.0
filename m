Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057108;
	b=GVWFmJ8K8EhmwUNYW/11JBc5KTJHk/WyEieHnFCosmAQZgQmw6iWSx0D1U0qdpAY+AN/
	 BD/TSjhwqkbQ0+2zVsCpk4Tfy5wdsnp+BqflByM/ATtiKelKZJuj+5AZv3NHZVztqXccy
	 GL8os9KbGxJlLVy/60V7UVOeZFHwRFHjTg0aUlaMaoYdYOYfgqrpzy5WN6pGnhOfLl0Vg
	 9Fa4WkiDxYZHU262cbwEOYzx8m2MgPPD/ZQdT3zWgu801Zz2KNIVFbmCMjxd8LV/5QYGb
	 CGJHkXcQyU10Ago44EmDkuFAjsnYQP8zDo66uKw59JfnfmgN01jRineJUbYLibIgw9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HuKA4+MUg/iAkwAOBUhT7Wx2zM7T8Ap9pe4rx/P3ouE=;
	b=UnsrPgDPlFWG7DmLGn4r+I21zFsNTL87yYNrsxDuA8zIrwoxSY1YQCqyCIms5X4l6IMJ
	 spreTJensvTATxCru6JDVl9jz7YH3xiqpi5G7acjwXIRkoeDfZqay/9AiRDKQuALccTsz
	 m4GzGpp485OvSMsPnDwKnL63Ka3npy7ZshJWQT6yxMq9LY77/d9gD0Syg41l5sgFineb/
	 /NDMsy+1I923D8U2+oIR5dyI+M2Iqs0KXG4gelUSqy9edyHAsOicWXXjtps/5ejuH/Nqx
	 hgpntBcbMTiGViI0NLkaj1cxwyblaW32vxDITd0syscN/OSQkPjLlr5W0m13QnLnwyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mK/Vn3tw";
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA37606A686
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA37606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mK/Vn3tw
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-84a248254f4so6293991a34.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057107; x=1796661907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuKA4+MUg/iAkwAOBUhT7Wx2zM7T8Ap9pe4rx/P3ouE=;
        b=mK/Vn3twCZb2b6N1JOrXpVWBL9DbxNzdw5tJpXcqwg2ajLxEVDZZIrGmCPAEfyTH6p
         ZqxEIdATeF6lnp8k+R8nhZwAJoNOTk94KLFdapALK900BjwcMEo9Cq9pbaSYPn6JBLN7
         wBH547hh/d2p07Bj6Vr3wlaSXACdk6TmmmLGQKwkR79e00awS0b8qUjwRS88XumxhzvC
         0sVwTJcBTLWGimqu1uLPcWMbo3sjLhjcmRYZWuTgzeNFsNQUkYwB1CIY6VQTSoPTB09c
         mV+lSeez/jxMDMnZRsPyQt+p456Sn1MEuSlEIz2nc6DWG585ITSvAIQ25i+7jhKtYY5K
         SsBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057107; x=1796661907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HuKA4+MUg/iAkwAOBUhT7Wx2zM7T8Ap9pe4rx/P3ouE=;
        b=ONdsjVgNicb6uOyg0RFen3vB2pKozP5JCPT1g34rD0nsDgRf9RBhOzEjWt4HlQaj88
         cgWVK8b3XPewK8EG3QiUAVfxPb0eBnAfLlOAnta8GuxAfjP11Mngp9g1SFnl/baq6Cx2
         prTZ2CED5Q0fqHBFh+Yn3herogkFYtaSA6XndH3ONaa7hUColPYptVD2byVmdfuVLJAm
         WQdfU2eByPO6TtWqo+SuPQRayqQD5x1C8o8kdfdVTXZgWCngJ+r6NFaKD7LBnF4UQBhu
         JCdxo7iOoOcXF2tnkIHaKyeFfdMXNYeunW3PLB0XuXjRV5GBBhHeBkcpuw900tQdRcO4
         0EcQ==
X-Forwarded-Encrypted: i=1; AL+hErEx27SIzJyS4x6Oyt+quGnK5gSdT1VfHYCjFQUGTNCZHe+iwr81nTcbVdmy3OpRKhtGk7hZ4MU8xhQoPA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9YwVknFqPN70DDAwiSnzGlD0NTmK4HlMnVy4X7odXsWO9oEvjL
	esjUwff/9RPyEI9OyrXSqxDc6P1Hc47QZCjE2mi6+L9QZivdrlkhQ/4Y
X-Gm-Gg: AZFdTZdF9XyjVQMZ4d0yN/njCB9mjikqPVi93gXHs/a5U5KbtgS5DQjMoWX87oEDRMn
	HMkxxPX0yMyITvId3XXDA4dWk6W+nfWnH3jh+4Pv8ddObeWWRZjl1EGjE14c8tON5Y7aUEN+Eaq
	vG5J5cdm/2P2c/FClxlhsyy/wp9NaGBW6CNQYosGaq5DcKIveAyKarA7EWijXkKy9oVXY+KDkrU
	8t1kXB/U8NZh5gtTYTWLWhAtN4RGJ4lbGjneEbYLrhkUmZ/CE7IzQdzWY+NtJym/eI6kTtdBxgu
	pskSTwtLb2fdeotOi4YqBp+gmddKJ5Wd17prUPoXTHiJlWHTGiTwYtYzhlz24MCnoLukB2dyfzJ
	rZzQU+fxog1sGhUeVueUXZ223YLOumHLr9P3f1DGVeJiJghIB30/F030v75lticKfiBBvvkHKOa
	jNhu8w4juqILnkd/F5nVkkKNmjQpvHYr97L0/ShiGUh0mPFCZ/cHZbEOo0JRiQnUFPA1cafVLSc
	a3H19g0A/8NrnhJytGSBl/NECrCksCSGfP/kLDiR6TL2lOxvqCj27iCUv6fkOokpmZM4DIOMDSF
	OSqcpIzdewVNfeu/0WBnPyru33QMkERjQTM2yOfvTv/tPw==
X-Received: by 2002:a05:6820:f012:b0:71b:3f10:c4ce with SMTP id 006d021491bc7-71b3f10c7f4mr28100413eaf.41.1796057107011;
        Mon, 30 Nov 2026 08:45:07 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:06 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 04/21] ALSA: mixer_evo: Add missing snd_usb_lock calls
Date: Mon, 30 Nov 2026 10:44:11 -0600
Message-ID: <20261130164428.2930348-5-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Bugfix: Add missing snd_usb_lock_shutdown calls to mixer_evo.c.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 29b41c9ce1c4f..c1e0332232f2d 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -282,6 +282,10 @@ static int snd_ctl_evo_boolean_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 buf;
 		int ret;
@@ -319,6 +323,10 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 rbuf;
 		u32 buf = cpu_to_le32(ctl_val->value.integer.value[i] ? 1 : 0);
@@ -359,6 +367,10 @@ static int snd_ctl_evo_integer_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u16 buf;
 		s16 val;
@@ -393,6 +405,10 @@ static int snd_ctl_evo_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		s16 rbuf;
 		s16 buf = cpu_to_le16(ctl_val->value.integer.value[i]);
-- 
2.47.3

